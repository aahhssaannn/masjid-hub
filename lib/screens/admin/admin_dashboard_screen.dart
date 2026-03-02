import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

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
              _buildHeader(),
              const SizedBox(height: AppSpacing.xxxl),

              // Summary Cards (Vertical List or Grid)
              const Text('Ringkasan Sistem', style: AppTextStyles.headline3),
              const SizedBox(height: AppSpacing.lg),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.md,
                crossAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.5,
                children: [
                  _buildSummaryCard('Masjid Verifikasi', '12', Icons.verified_user_rounded, AppColors.primary),
                  _buildSummaryCard('Program Pending', '8', Icons.campaign_rounded, Colors.orangeAccent),
                  _buildSummaryCard('Laporan Pending', '15', Icons.description_rounded, Colors.blueAccent),
                  _buildSummaryCard('Total User', '1.2k', Icons.people_alt_rounded, Colors.purpleAccent),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Management Section (Quick Actions style)
              const Text('Manajemen Versi', style: AppTextStyles.headline3),
              const SizedBox(height: AppSpacing.lg),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: AppSpacing.lg,
                crossAxisSpacing: AppSpacing.md,
                children: [
                  _QuickAction(
                    icon: Icons.account_balance_rounded, 
                    label: 'Verifikasi', 
                    onTap: () => Navigator.pushNamed(context, AppRoutes.adminVerifikasiMasjid),
                  ),
                  _QuickAction(
                    icon: Icons.campaign_rounded, 
                    label: 'Program', 
                    onTap: () => Navigator.pushNamed(context, AppRoutes.adminApprovalProgram),
                  ),
                  _QuickAction(
                    icon: Icons.assignment_rounded, 
                    label: 'Laporan', 
                    onTap: () => Navigator.pushNamed(context, AppRoutes.adminApprovalLaporan),
                  ),
                  _QuickAction(
                    icon: Icons.people_rounded, 
                    label: 'User', 
                    onTap: () => Navigator.pushNamed(context, AppRoutes.adminKelolaPengguna),
                  ),
                  _QuickAction(
                    icon: Icons.history_rounded, 
                    label: 'Audit Log', 
                    onTap: () => Navigator.pushNamed(context, AppRoutes.adminAuditLog),
                  ),
                  _QuickAction(
                    icon: Icons.security_rounded, 
                    label: 'Security', 
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Assalamualaikum,', style: AppTextStyles.subtitle),
            const SizedBox(height: 2),
            Text('Super Admin 👋', style: AppTextStyles.headline1),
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
          child: const Icon(Icons.shield_rounded, color: AppColors.primary, size: 20),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Manrope')),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, fontFamily: 'Manrope', fontWeight: FontWeight.w600)),
        ],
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
