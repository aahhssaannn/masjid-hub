import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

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
        title: const Text('Syarat & Ketentuan', style: AppTextStyles.headline3),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Terakhir Diperbarui: 24 Mei 2024', style: AppTextStyles.caption),
              const SizedBox(height: AppSpacing.xl),
              _buildSection('1. Penerimaan Syarat', 'Dengan mengunduh atau menggunakan aplikasi MasjidHub, Anda setuju untuk terikat oleh Syarat dan Ketentuan ini.'),
              _buildSection('2. Pendaftaran Akun', 'Anda bertanggung jawab untuk menjaga kerahasiaan akun dan kata sandi Anda. Anda harus memberikan informasi yang akurat dan lengkap saat mendaftar.'),
              _buildSection('3. Penggunaan yang Sah', 'Anda setuju untuk menggunakan aplikasi hanya untuk tujuan yang sah dan sesuai dengan hukum yang berlaku di Indonesia.'),
              _buildSection('4. Donasi dan Infaq', 'Semua transaksi donasi dan infaq yang dilakukan melalui aplikasi adalah sukarela. MasjidHub tidak bertanggung jawab atas kesalahan input jumlah donasi oleh pengguna.'),
              _buildSection('5. Konten Pengguna', 'Kami berhak menghapus konten apa pun yang dianggap melanggar hukum atau kebijakan kami tanpa pemberitahuan sebelumnya.'),
              _buildSection('6. Batasan Tanggung Jawab', 'MasjidHub tidak bertanggung jawab atas kerugian tidak langsung atau konsekuensial yang timbul dari penggunaan atau ketidakmampuan menggunakan aplikasi.'),
              const SizedBox(height: AppSpacing.xxxl),
              const Text(
                'MasjidHub berhak untuk mengubah syarat dan ketentuan ini sewaktu-waktu. Perubahan akan berlaku segera setelah diposting di aplikasi.',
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
