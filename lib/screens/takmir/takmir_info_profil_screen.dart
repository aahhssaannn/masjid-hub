import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class TakmirInfoProfilScreen extends StatelessWidget {
  const TakmirInfoProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Info Profil Masjid'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Masjid Banner Image Placeholder
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Image.asset(
                  'assets/images/dummy.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.mosque_rounded, color: AppColors.primary, size: 48),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),

            // Masjid Details
            _buildSectionTitle('INFORMASI DASAR'),
            _buildDetailCard([
              _buildDetailRow('Nama Masjid', 'Masjid Raya Al-Ihsan'),
              _buildDetailRow('Alamat', 'Jl. Merdeka No. 123, Bandung'),
              _buildDetailRow('Email Takmir', 'takmir@masjidhub.id'),
              _buildDetailRow('Telepon', '+62 812 3456 7890'),
            ]),
            const SizedBox(height: AppSpacing.xxxl),

            _buildSectionTitle('LEGALITAS'),
            _buildDetailCard([
              _buildDetailRow('Nomor ID Masjid', '01.2.34.56.78.901234'),
              _buildDetailRow('Status Tanah', 'Wakaf'),
              _buildDetailRow('Luas Bangunan', '450 m²'),
            ]),
            const SizedBox(height: AppSpacing.xxxl),

            _buildSectionTitle('REKENING DONASI'),
            _buildDetailCard([
              _buildDetailRow('Bank', 'BSI (Bank Syariah Indonesia)'),
              _buildDetailRow('Nomor Rekening', '7123456789'),
              _buildDetailRow('Atas Nama', 'Masjid Al-Ihsan Operasional'),
            ]),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: AppSpacing.md),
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

  Widget _buildDetailCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: children.asMap().entries.map((entry) {
          int idx = entry.key;
          Widget child = entry.value;
          return Column(
            children: [
              child,
              if (idx < children.length - 1)
                const Divider(color: AppColors.divider, height: 24),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600, fontSize: 13),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
