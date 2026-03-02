import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/screens/detail_dana_masjid_screen.dart';

class _MasjidBadge {
  final String label;
  final Color bgColor;
  const _MasjidBadge(this.label, this.bgColor);
}

class _Masjid {
  final String name;
  final String area;
  final String city;
  final String saldo;
  final List<_MasjidBadge> badges;
  const _Masjid({required this.name, required this.area, required this.city, required this.saldo, this.badges = const []});
}

class PilihMasjidScreen extends StatefulWidget {
  const PilihMasjidScreen({super.key});
  @override
  State<PilihMasjidScreen> createState() => _PilihMasjidScreenState();
}

class _PilihMasjidScreenState extends State<PilihMasjidScreen> {
  String _query = '';
  final _masjids = const [
    _Masjid(name: 'Masjid Agung Al-Azhar', area: 'Kebayoran Baru', city: 'Jakarta Selatan', saldo: 'Rp 12.500.000',
        badges: [_MasjidBadge('Masjid Terbaik', Color(0xFF1A2A1A)), _MasjidBadge('Terverifikasi', Color(0xFF1A1F2E))]),
    _Masjid(name: 'Masjid Istiqlal', area: 'Sawah Besar', city: 'Jakarta Pusat', saldo: 'Rp 45.200.000',
        badges: [_MasjidBadge('Paling Aktif', Color(0xFF2A1A1A)), _MasjidBadge('Terverifikasi', Color(0xFF1A1F2E))]),
    _Masjid(name: 'Masjid Raya Pondok Indah', area: 'Pondok Indah', city: 'Jakarta Selatan', saldo: 'Rp 8.750.000',
        badges: [_MasjidBadge('Transparan', Color(0xFF1A2A2A))]),
    _Masjid(name: 'Masjid Sunda Kelapa', area: 'Menteng', city: 'Jakarta Pusat', saldo: 'Rp 15.300.000',
        badges: [_MasjidBadge('Terverifikasi', Color(0xFF1A1F2E))]),
    _Masjid(name: 'Masjid Al-Bina', area: 'Senayan', city: 'Jakarta Pusat', saldo: 'Rp 5.200.000'),
  ];

  List<_Masjid> get _filtered => _query.isEmpty ? _masjids
      : _masjids.where((m) => m.name.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.lg, AppSpacing.xxl, AppSpacing.lg),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20)),
                  const SizedBox(width: AppSpacing.md),
                  const Expanded(child: Text('Pilih Masjid', style: AppTextStyles.headline3)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.inputBackground,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: Row(
                  children: [
                    const Padding(padding: EdgeInsets.only(left: AppSpacing.md),
                        child: Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20)),
                    Expanded(
                      child: TextField(
                        style: AppTextStyles.body,
                        decoration: const InputDecoration(
                          hintText: 'Cari masjid…', hintStyle: AppTextStyles.subtitle,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                        ),
                        onChanged: (v) => setState(() => _query = v),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Expanded(
              child: _filtered.isEmpty
                  ? const Center(child: Text('Tidak ditemukan', style: AppTextStyles.subtitle))
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: AppSpacing.sm),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                      itemBuilder: (ctx, i) => _MasjidCard(
                        masjid: _filtered[i],
                        onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => const DetailDanaMasjidScreen())),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MasjidCard extends StatelessWidget {
  final _Masjid masjid;
  final VoidCallback onTap;
  const _MasjidCard({required this.masjid, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF13EC5B), Color(0xFF0A1F14)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: const Color(0x3313EC5B)),
                  ),
                  child: const Icon(Icons.mosque_rounded, color: Colors.black, size: 22),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(masjid.name, style: AppTextStyles.title),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.location_on_rounded, color: AppColors.textMuted, size: 12),
                        const SizedBox(width: 4),
                        Flexible(child: Text('${masjid.area}, ${masjid.city}', style: AppTextStyles.caption)),
                      ]),
                      if (masjid.badges.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 4,
                          children: masjid.badges.map((b) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: b.bgColor, borderRadius: BorderRadius.circular(AppSpacing.radiusFull), border: Border.all(color: const Color(0x2213EC5B))),
                            child: Text(b.label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.primary)),
                          )).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(height: 1, color: AppColors.divider),
            const SizedBox(height: AppSpacing.md),
            Row(children: [
              const Icon(Icons.account_balance_wallet_outlined, color: AppColors.textMuted, size: 14),
              const SizedBox(width: 6),
              const Text('Saldo: ', style: AppTextStyles.caption),
              Text(masjid.saldo, style: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
            ]),
          ],
        ),
      ),
    );
  }
}
