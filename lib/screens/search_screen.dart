import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  bool _isLoading = false;
  String _query = '';

  final _recent = ['Masjid Istiqlal', 'Program Wakaf Al-Quran', 'Kajian Subuh Jakarta Selatan'];
  final _categories = [
    (Icons.mosque_rounded, 'Masjid'),
    (Icons.volunteer_activism_rounded, 'Program'),
    (Icons.menu_book_rounded, 'Kajian'),
    (Icons.payments_rounded, 'Donasi'),
  ];
  final _popular = [
    ('Masjid Agung Al-Azhar', 'Masjid · Kebayoran Baru', Icons.mosque_rounded),
    ("Kajian Rutin Ba'da Maghrib", 'Kajian · Setiap hari', Icons.menu_book_rounded),
    ('Donasi Wakaf Al-Quran', 'Program · Aktif', Icons.volunteer_activism_rounded),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearch(String v) {
    setState(() { _query = v; _isLoading = v.isNotEmpty; });
    if (v.isNotEmpty) {
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted && _query == v) setState(() => _isLoading = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.lg, AppSpacing.xxl, AppSpacing.lg),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20)),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.inputBackground,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const Padding(padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                              child: Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20)),
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              autofocus: true,
                              style: AppTextStyles.body,
                              decoration: const InputDecoration(
                                hintText: 'Cari masjid, program, kajian…',
                                hintStyle: AppTextStyles.subtitle,
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onChanged: _onSearch,
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () { _controller.clear(); _onSearch(''); },
                              child: const Padding(padding: EdgeInsets.only(right: AppSpacing.md),
                                  child: Icon(Icons.close_rounded, color: AppColors.textMuted, size: 18)),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _isLoading
                  ? _buildLoading()
                  : _query.isNotEmpty
                      ? _buildEmpty()
                      : _buildDefault(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(child: CircularProgressIndicator(color: AppColors.primary));
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 72, height: 72,
              decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(AppSpacing.radiusXl)),
              child: const Icon(Icons.search_off_rounded, color: AppColors.textMuted, size: 36)),
          const SizedBox(height: AppSpacing.lg),
          Text('Tidak ada hasil untuk "$_query"', style: AppTextStyles.title, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.sm),
          const Text('Coba kata kunci lain', style: AppTextStyles.subtitle),
        ],
      ),
    );
  }

  Widget _buildDefault() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pencarian Terakhir', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          ..._recent.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: GestureDetector(
              onTap: () { _controller.text = r; _onSearch(r); },
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  const Icon(Icons.history_rounded, color: AppColors.textMuted, size: 18),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Text(r, style: AppTextStyles.body)),
                  const Icon(Icons.north_west_rounded, color: AppColors.textMuted, size: 16),
                ],
              ),
            ),
          )),
          const SizedBox(height: AppSpacing.xxl),
          const Text('Kategori', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4, mainAxisSpacing: AppSpacing.md, crossAxisSpacing: AppSpacing.md,
            children: _categories.map((c) => _CategoryChip(icon: c.$1, label: c.$2)).toList(),
          ),
          const SizedBox(height: AppSpacing.xxl),
          const Text('Populer Minggu Ini', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          ..._popular.map((p) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppSpacing.radiusMd), border: Border.all(color: AppColors.cardBorder)),
              child: Row(
                children: [
                  Container(width: 44, height: 44,
                    decoration: BoxDecoration(color: const Color(0xFF0D2B1A), borderRadius: BorderRadius.circular(AppSpacing.radiusMd), border: Border.all(color: const Color(0x2213EC5B))),
                    child: Icon(p.$3, color: AppColors.primary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.$1, style: AppTextStyles.body, maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(p.$2, style: AppTextStyles.caption),
                  ])),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
                ],
              ),
            ),
          )),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _CategoryChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 52, height: 52,
          decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.cardBorder)),
          child: Icon(icon, color: AppColors.primary, size: 24),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
      ],
    );
  }
}
