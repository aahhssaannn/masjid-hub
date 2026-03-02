import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/models/donation_program.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  String _userName = 'Pengguna';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      setState(() {
        _userName = user.userMetadata?['full_name'] ?? 'Pengguna';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Assalammualaikum,', style: AppTextStyles.subtitle),
                      const SizedBox(height: 2),
                      Text('$_userName 👋', style: AppTextStyles.headline1),
                    ],
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Search Bar
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.inputBackground,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: AppColors.inputBorder),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search_rounded, color: AppColors.textMuted),
                      SizedBox(width: AppSpacing.md),
                      Text('Cari masjid atau program…', style: AppTextStyles.subtitle),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Quick Actions Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: AppSpacing.lg,
                crossAxisSpacing: AppSpacing.md,
                children: [
                  _QuickAction(icon: Icons.mosque_rounded, label: 'Masjid', onTap: () => Navigator.pushNamed(context, AppRoutes.pilihMasjid)),
                  _QuickAction(icon: Icons.access_time_filled_rounded, label: 'Jadwal', onTap: () => Navigator.pushNamed(context, AppRoutes.jadwalSholat)),
                  _QuickAction(icon: Icons.explore_rounded, label: 'Kiblat', onTap: () => Navigator.pushNamed(context, AppRoutes.qiblaFullscreen)),
                  _QuickAction(icon: Icons.volunteer_activism_rounded, label: 'Zakat', onTap: () => Navigator.pushNamed(context, AppRoutes.daftarProgramDonasi)),
                  _QuickAction(icon: Icons.menu_book_rounded, label: 'Quran', onTap: () => Navigator.pushNamed(context, AppRoutes.quranList)),
                  _QuickAction(icon: Icons.auto_stories_rounded, label: 'Hadits', onTap: () => Navigator.pushNamed(context, AppRoutes.haditsList)),
                  _QuickAction(icon: Icons.payment_rounded, label: 'Infaq', onTap: () => Navigator.pushNamed(context, AppRoutes.daftarProgramDonasi)),
                  _QuickAction(icon: Icons.more_horiz_rounded, label: 'Lainnya', onTap: () {}),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Program Terbaru', style: AppTextStyles.headline3),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.daftarProgramDonasi),
                    child: Text(
                      'Lihat Semua',
                      style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              _ProgramCard(
                title: 'Wakaf Al-Quran Pelosok',
                masjid: 'Masjid Istiqlal',
                progress: 0.65,
                collected: 'Rp 6.500.000',
                target: 'Rp 10.000.000',
                bgColor: AppColors.programCardGreen,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.detailProgramDonasi,
                  arguments: const DonationProgram(
                    id: '1',
                    title: 'Wakaf Al-Quran Pelosok',
                    description: 'Program penyaluran mushaf Al-Quran ke daerah terpencil dan pelosok nusantara.',
                    masjid: 'Masjid Istiqlal',
                    targetDana: 10000000,
                    danaTerkumpul: 6500000,
                    progress: 0.65,
                    imageUrl: 'assets/images/dummy.jpg',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _ProgramCard(
                title: 'Renovasi MCK & Tempat Wudhu',
                masjid: 'Masjid Agung Al-Azhar',
                progress: 0.30,
                collected: 'Rp 15.000.000',
                target: 'Rp 50.000.000',
                bgColor: AppColors.programCardRed,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.detailProgramDonasi,
                  arguments: const DonationProgram(
                    id: '2',
                    title: 'Renovasi MCK & Tempat Wudhu',
                    description: 'Pembangunan kembali sarana kebersihan dan tempat wudhu agar lebih nyaman.',
                    masjid: 'Masjid Agung Al-Azhar',
                    targetDana: 50000000,
                    danaTerkumpul: 15000000,
                    progress: 0.30,
                    imageUrl: 'assets/images/dummy1.jpg',
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  final String title;
  final String masjid;
  final double progress;
  final String collected;
  final String target;
  final Color bgColor;
  final VoidCallback onTap;

  const _ProgramCard({
    required this.title,
    required this.masjid,
    required this.progress,
    required this.collected,
    required this.target,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.mosque_rounded, color: AppColors.primary, size: 14),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(masjid, style: AppTextStyles.caption.copyWith(color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Terkumpul', style: AppTextStyles.caption),
                Text('${(progress * 100).toInt()}%', style: AppTextStyles.caption.copyWith(color: Colors.white)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              borderRadius: BorderRadius.circular(2),
              minHeight: 4,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Dana', style: AppTextStyles.caption),
                    Text(collected, style: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Target', style: AppTextStyles.caption),
                    Text(target, style: AppTextStyles.label.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
