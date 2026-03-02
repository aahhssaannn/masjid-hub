import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Kebijakan Privasi', style: AppTextStyles.headline3),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Terakhir Diperbarui: 24 Mei 2024', style: AppTextStyles.caption),
              const SizedBox(height: AppSpacing.xl),
              _buildSection('1. Pengumpulan Informasi', 'Kami mengumpulkan informasi yang Anda berikan secara langsung kepada kami saat mendaftar akun, seperti nama lengkap, alamat email, dan informasi profil lainnya.'),
              _buildSection('2. Penggunaan Informasi', 'Informasi yang kami kumpulkan digunakan untuk memproses donasi, mengelola laporan kegiatan masjid, dan memberikan notifikasi yang relevan dengan jadwal sholat atau program masjid.'),
              _buildSection('3. Keamanan Data', 'Kami mengambil langkah-langkah keamanan yang wajar untuk melindungi informasi pribadi Anda dari kehilangan, pencurian, atau penyalahgunaan.'),
              _buildSection('4. Berbagi Informasi', 'Kami tidak akan membagikan informasi pribadi Anda kepada pihak ketiga kecuali untuk memproses pembayaran atau jika diwajibkan oleh hukum.'),
              _buildSection('5. Cookie', 'Aplikasi kami dapat menggunakan teknologi pelacakan seperti cookie untuk meningkatkan pengalaman pengguna.'),
              const SizedBox(height: AppSpacing.xxxl),
              const Text(
                'Jika Anda memiliki pertanyaan tentang kebijakan privasi ini, silakan hubungi kami di support@masjidhub.com',
                style: AppTextStyles.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.title.copyWith(color: AppColors.primary)),
          const SizedBox(height: AppSpacing.md),
          Text(content, style: AppTextStyles.bodySmall.copyWith(height: 1.6)),
        ],
      ),
    );
  }
}
