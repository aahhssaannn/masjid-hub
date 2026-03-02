
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/models/hadits_model.dart';
import 'package:masjid_hub/services/api_service.dart';

class HaditsDetailScreen extends StatefulWidget {
  const HaditsDetailScreen({super.key});

  @override
  State<HaditsDetailScreen> createState() => _HaditsDetailScreenState();
}

class _HaditsDetailScreenState extends State<HaditsDetailScreen> {
  final ApiService _apiService = ApiService();
  late int _currentNumber;
  late Future<Hadits> _haditsFuture;
  bool _isBookmarked = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final hadits = ModalRoute.of(context)!.settings.arguments as Hadits;
    _currentNumber = hadits.nomor;
    _refreshHadits();
  }

  void _refreshHadits() {
    setState(() {
      _haditsFuture = _apiService.getHaditsDetail(_currentNumber);
      _checkBookmark();
    });
  }

  Future<void> _checkBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = prefs.getStringList('hadits_bookmarks') ?? [];
    setState(() {
      _isBookmarked = bookmarks.contains(_currentNumber.toString());
    });
  }

  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = prefs.getStringList('hadits_bookmarks') ?? [];
    final key = _currentNumber.toString();
    
    if (_isBookmarked) {
      bookmarks.remove(key);
    } else {
      bookmarks.add(key);
    }
    
    await prefs.setStringList('hadits_bookmarks', bookmarks);
    _checkBookmark();
  }

  void _goToNext() {
    setState(() {
      _currentNumber++;
      _refreshHadits();
    });
  }

  void _goToPrev() {
    if (_currentNumber > 1) {
      setState(() {
        _currentNumber--;
        _refreshHadits();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text('Detail Hadits', style: AppTextStyles.headline3),
        actions: [
          IconButton(
            icon: Icon(_isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: AppColors.primary),
            onPressed: _toggleBookmark,
          ),
        ],
      ),
      body: FutureBuilder<Hadits>(
        future: _haditsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }
          if (snapshot.hasError) return Center(child: Text('Gagal memuat hadits: ${snapshot.error}'));

          final hadits = snapshot.data!;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xxl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.cardBorder),
                        ),
                        child: Column(
                          children: [
                            Text(
                              hadits.judul ?? 'Hadits Nomor ${hadits.nomor}',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.title.copyWith(color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        hadits.ar,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.arabic.copyWith(fontSize: 24, height: 1.8),
                      ),
                      const SizedBox(height: 32),
                      const Divider(color: AppColors.divider),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Container(
                            width: 3,
                            height: 20,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Terjemahan',
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.textPrimary, 
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        hadits.id,
                        style: AppTextStyles.body.copyWith(height: 1.7, fontSize: 15),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              _buildNavigation(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildNavigation() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.navBar,
        border: const Border(top: BorderSide(color: AppColors.cardBorder)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavButton(
              icon: Icons.chevron_left_rounded,
              label: 'Prev',
              onTap: _currentNumber > 1 ? _goToPrev : null,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Nomor $_currentNumber',
              style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
          ),
          Expanded(
            child: _NavButton(
              icon: Icons.chevron_right_rounded,
              label: 'Next',
              onTap: _goToNext,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _NavButton({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    bool isEnabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Opacity(
          opacity: isEnabled ? 1.0 : 0.3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon == Icons.chevron_left_rounded) Icon(icon, color: AppColors.primary),
              const SizedBox(width: 4),
              Text(label, style: AppTextStyles.buttonSmall.copyWith(color: AppColors.primary)),
              const SizedBox(width: 4),
              if (icon == Icons.chevron_right_rounded) Icon(icon, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
