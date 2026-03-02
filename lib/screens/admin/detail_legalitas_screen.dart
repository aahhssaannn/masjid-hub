import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class DetailLegalitasScreen extends StatelessWidget {
  const DetailLegalitasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // AppBar with Background Image
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                'assets/images/dummy.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Masjid Raya Al-Ihsan', style: AppTextStyles.headline1),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Icon(Icons.location_on_rounded, color: AppColors.primary, size: 16),
                      SizedBox(width: 4),
                      Text('Jl. Soekarno Hatta No. 45, Bandung', style: AppTextStyles.subtitle),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxxl),

                  // Map Section (Dummy Embed)
                  const Text('Lokasi Masjid', style: AppTextStyles.headline3),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Stack(
                      children: [
                        // Dummy Map Image or Vector
                        Center(
                          child: Icon(Icons.map_rounded, color: AppColors.primary.withValues(alpha: 0.2), size: 100),
                        ),
                        const Center(
                          child: Icon(Icons.location_pin, color: Colors.redAccent, size: 40),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('Buka di Google Maps', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxxl),

                  // Legality Data Section
                  const Text('Informasi Legalitas', style: AppTextStyles.headline3),
                  const SizedBox(height: AppSpacing.lg),
                  _buildLegalityCard(
                    'Nomor Izin Masjid', 
                    'SK-KM-123/2024', 
                    Icons.assignment_ind_rounded,
                  ),
                  _buildLegalityCard(
                    'Luas Tanah', 
                    '1.200 m²', 
                    Icons.square_foot_rounded,
                  ),
                  _buildLegalityCard(
                    'Kapasitas Jamaah', 
                    '500 Orang', 
                    Icons.people_rounded,
                  ),
                  _buildLegalityCard(
                    'Status Tanah', 
                    'Wakaf Abadi', 
                    Icons.verified_rounded,
                  ),
                  const SizedBox(height: AppSpacing.xxxl),

                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black, // Background Hijau + Text Hitam
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        elevation: 0,
                      ),
                      child: const Text('Verifikasi Sekarang', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                      child: const Text('Tolak Pendaftaran', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegalityCard(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.subtitle),
                const SizedBox(height: 4),
                Text(value, style: AppTextStyles.title),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
