import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class TakmirSettingsScreen extends StatefulWidget {
  const TakmirSettingsScreen({super.key});

  @override
  State<TakmirSettingsScreen> createState() => _TakmirSettingsScreenState();
}

class _TakmirSettingsScreenState extends State<TakmirSettingsScreen> {
  String _masjidName = 'Masjid Raya Al-Ihsan';
  String _takmirEmail = 'takmir@masjidhub.id';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      setState(() {
        _takmirEmail = user.email ?? 'takmir@masjidhub.id';
        // In real app, load masjid name from database
      });
    }
  }

  Future<void> _handleLogout() async {
    try {
      await Supabase.instance.client.auth.signOut();
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Terjadi kesalahan saat keluar'), backgroundColor: AppColors.error),
        );
      }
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
              const Text('Pengaturan Masjid', style: AppTextStyles.headline3),
              const SizedBox(height: AppSpacing.xl),

              // Masjid Profile Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0D2B1A), Color(0xFF091810)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(color: const Color(0x2213EC5B)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Color(0xFF13EC5B),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(Icons.mosque_rounded, color: Colors.black, size: 28),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_masjidName, style: AppTextStyles.title),
                          const SizedBox(height: 2),
                          Text(_takmirEmail, style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // PROFIL MASJID
              _buildSectionTitle('PROFIL MASJID'),
              _buildSettingTile(
                icon: Icons.info_outline_rounded,
                title: 'Info Profil Masjid',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                onTap: () => Navigator.pushNamed(context, AppRoutes.takmirInfoProfil),
              ),
              _buildSettingTile(
                icon: Icons.edit_rounded,
                title: 'Edit Profil Masjid',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                onTap: () {}, // To be implemented
              ),
              _buildSettingTile(
                icon: Icons.account_balance_rounded,
                title: 'Edit Rekening Donasi',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                onTap: () {}, // To be implemented
              ),
              const SizedBox(height: AppSpacing.xxl),

              // AKUN & KEAMANAN
              _buildSectionTitle('AKUN & KEAMANAN'),
              _buildSettingTile(
                icon: Icons.lock_outline_rounded,
                title: 'Ubah Kata Sandi',
              ),
              _buildSettingTile(
                icon: Icons.info_outline_rounded,
                title: 'Kebijakan Layanan',
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Logout
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: _handleLogout,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      side: const BorderSide(color: Color(0x33FF4444)),
                    ),
                  ),
                  child: const Text(
                    'Keluar Akun Takmir',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFF4444),
                    ),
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildSettingTile({required IconData icon, required String title, Widget? trailing, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF0D2B1A),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(title, style: AppTextStyles.body)),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}
