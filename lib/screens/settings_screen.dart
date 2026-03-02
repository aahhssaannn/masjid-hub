import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = true;
  bool _notifDonasi = true;
  bool _notifJadwal = true;
  bool _notifProgram = false;
  String _userName = 'User';
  String _userEmail = 'user@email.com';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      setState(() {
        _userEmail = user.email ?? 'Email tidak tersedia';
        _userName = user.userMetadata?['full_name'] ?? 'Pengguna MasjidHub';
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

  Future<void> _showEditProfileDialog() async {
    final nameController = TextEditingController(text: _userName);
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusLg)),
        title: const Text('Edit Profil', style: AppTextStyles.headline3),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                labelStyle: TextStyle(color: AppColors.primary),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.divider)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
              ),
              style: const TextStyle(color: Colors.white, fontFamily: 'Manrope'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal', style: TextStyle(color: AppColors.textMuted, fontFamily: 'Manrope')),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
            ),
            child: const Text('Simpan', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontFamily: 'Manrope')),
          ),
        ],
      ),
    );

    if (result == true) {
      final newName = nameController.text.trim();
      if (newName.isEmpty || newName == _userName) return;

      try {
        await Supabase.instance.client.auth.updateUser(
          UserAttributes(
            data: {'full_name': newName},
          ),
        );
        setState(() => _userName = newName);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profil berhasil diperbarui')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Gagal memperbarui profil'), backgroundColor: AppColors.error),
          );
        }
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
              const Text('Pengaturan', style: AppTextStyles.headline3),
              const SizedBox(height: AppSpacing.xl),

              // Profile Card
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
                      child: Center(
                        child: Text(
                          _userName.isNotEmpty ? _userName[0].toUpperCase() : 'M',
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF000000),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_userName, style: AppTextStyles.title),
                          const SizedBox(height: 2),
                          Text(_userEmail, style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _showEditProfileDialog,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: const Text(
                          'Edit',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // UMUM
              _buildSectionTitle('UMUM'),
              _buildSettingTile(
                icon: Icons.language_rounded,
                title: 'Ubah Bahasa',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ),
              _buildSettingTile(
                icon: Icons.dark_mode_rounded,
                title: 'Mode Gelap',
                trailing: Switch(
                  value: _isDarkMode,
                  onChanged: (v) => setState(() => _isDarkMode = v),
                  activeThumbColor: AppColors.primary,
                  activeTrackColor: AppColors.primary.withValues(alpha: 0.12),
                ),
              ),
              _buildSettingTile(
                icon: Icons.location_on_rounded,
                title: 'Lokasi',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ),
              _buildSettingTile(
                icon: Icons.security_rounded,
                title: 'Privasi',
                trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ),
              const SizedBox(height: AppSpacing.xxl),

              // NOTIFIKASI
              _buildSectionTitle('NOTIFIKASI'),
              _buildSettingTile(
                icon: Icons.volunteer_activism_rounded,
                title: 'Donasi',
                trailing: Switch(
                  value: _notifDonasi,
                  onChanged: (v) => setState(() => _notifDonasi = v),
                  activeThumbColor: AppColors.primary,
                ),
              ),
              _buildSettingTile(
                icon: Icons.access_time_filled_rounded,
                title: 'Jadwal Sholat',
                trailing: Switch(
                  value: _notifJadwal,
                  onChanged: (v) => setState(() => _notifJadwal = v),
                  activeThumbColor: AppColors.primary,
                ),
              ),
              _buildSettingTile(
                icon: Icons.campaign_rounded,
                title: 'Update Program',
                trailing: Switch(
                  value: _notifProgram,
                  onChanged: (v) => setState(() => _notifProgram = v),
                  activeThumbColor: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),

              // TENTANG
              _buildSectionTitle('TENTANG'),
              _buildSettingTile(
                icon: Icons.description_rounded,
                title: 'Syarat & Ketentuan',
                onTap: () => Navigator.pushNamed(context, AppRoutes.termsConditions),
              ),
              _buildSettingTile(
                icon: Icons.privacy_tip_rounded,
                title: 'Kebijakan Privasi',
                onTap: () => Navigator.pushNamed(context, AppRoutes.privacyPolicy),
              ),
              _buildSettingTile(
                icon: Icons.info_rounded,
                title: 'Versi Aplikasi',
                onTap: () => Navigator.pushNamed(context, AppRoutes.appVersion),
                trailing: const Text('1.0.0', style: AppTextStyles.caption),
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
                    'Keluar Akun',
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
