
import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/models/hadits_model.dart';
import 'package:masjid_hub/services/api_service.dart';

class HaditsListScreen extends StatefulWidget {
  const HaditsListScreen({super.key});

  @override
  State<HaditsListScreen> createState() => _HaditsListScreenState();
}

class _HaditsListScreenState extends State<HaditsListScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Hadits>> _haditsFuture;
  List<Hadits> _allHadits = [];
  List<Hadits> _filteredHadits = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    _haditsFuture = _apiService.getHaditsList();
    _haditsFuture.then((value) {
      if (mounted) {
        setState(() {
          _allHadits = value;
          _filteredHadits = value;
        });
      }
    });
  }

  void _filterHadits(String query) {
    setState(() {
      _filteredHadits = _allHadits
          .where((h) =>
              (h.judul?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
              h.id.toLowerCase().contains(query.toLowerCase()) ||
              h.nomor.toString().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearch(),
            Expanded(
              child: FutureBuilder<List<Hadits>>(
                future: _haditsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting && _allHadits.isEmpty) {
                    return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                  }
                  if (snapshot.hasError && _allHadits.isEmpty) {
                    return Center(child: Text('Gagal memuat hadits', style: AppTextStyles.subtitle));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: AppSpacing.lg),
                    itemCount: _filteredHadits.length,
                    separatorBuilder: (context, index) => Divider(color: AppColors.divider.withValues(alpha: 0.1), height: 1),
                    itemBuilder: (context, index) {
                      final hadits = _filteredHadits[index];
                      return _buildHaditsTile(hadits);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 16),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          const Text('Kumpulan Hadits', style: AppTextStyles.headline3),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      child: TextField(
        controller: _searchController,
        onChanged: _filterHadits,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Cari Hadits...',
          hintStyle: AppTextStyles.subtitle.copyWith(color: AppColors.textMuted),
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted),
          filled: true,
          fillColor: AppColors.inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            borderSide: const BorderSide(color: AppColors.inputBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            borderSide: const BorderSide(color: AppColors.inputBorder),
          ),
        ),
      ),
    );
  }

  Widget _buildHaditsTile(Hadits hadits) {
    return ListTile(
      onTap: () => Navigator.pushNamed(context, AppRoutes.haditsDetail, arguments: hadits),
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            hadits.nomor.toString(),
            style: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      title: Text(
        hadits.judul ?? 'Hadits ${hadits.nomor}',
        style: AppTextStyles.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          hadits.id,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.textMuted, size: 14),
    );
  }
}
