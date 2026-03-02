import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/models/donation_program.dart';

class DaftarProgramDonasiScreen extends StatefulWidget {
  const DaftarProgramDonasiScreen({super.key});

  @override
  State<DaftarProgramDonasiScreen> createState() => _DaftarProgramDonasiScreenState();
}

class _DaftarProgramDonasiScreenState extends State<DaftarProgramDonasiScreen> {
  final List<DonationProgram> _programs = [
    const DonationProgram(
      id: '1',
      title: 'Wakaf Al-Quran Pelosok',
      description: 'Program penyaluran mushaf Al-Quran ke daerah terpencil dan pelosok nusantara untuk meningkatkan literasi Al-Quran.',
      masjid: 'Masjid Istiqlal',
      targetDana: 10000000,
      danaTerkumpul: 6500000,
      progress: 0.65,
      imageUrl: 'assets/images/dummy.jpg',
      badges: ['Populer'],
      bgColor: AppColors.programCardGreen,
    ),
    const DonationProgram(
      id: '2',
      title: 'Renovasi MCK & Tempat Wudhu',
      description: 'Pembangunan kembali sarana kebersihan dan tempat wudhu agar lebih nyaman dan bersih bagi para jamaah.',
      masjid: 'Masjid Agung Al-Azhar',
      targetDana: 50000000,
      danaTerkumpul: 15000000,
      progress: 0.30,
      imageUrl: 'assets/images/dummy1.jpg',
      badges: ['Mendesak', 'Terverifikasi'],
      bgColor: AppColors.programCardRed,
    ),
    const DonationProgram(
      id: '3',
      title: 'Sedekah Sarapan Santri',
      description: 'Pemberian sarapan bergizi untuk para santri penghafal Quran setiap pagi agar mereka semangat menghafal.',
      masjid: 'Masjid Al-Bina',
      targetDana: 5000000,
      danaTerkumpul: 4200000,
      progress: 0.84,
      imageUrl: 'assets/images/dummy.jpg',
      badges: ['Hampir Selesai'],
      bgColor: AppColors.programCardBlue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                itemCount: _programs.length,
                separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.lg),
                itemBuilder: (context, index) {
                  return _ProgramCard(
                    program: _programs[index],
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.detailProgramDonasi,
                        arguments: _programs[index],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.lg, AppSpacing.xxl, AppSpacing.lg),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 16),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          const Expanded(
            child: Text(
              'Program Donasi',
              style: AppTextStyles.headline3,
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: const Icon(Icons.search_rounded, color: AppColors.textPrimary, size: 20),
          ),
        ],
      ),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  final DonationProgram program;
  final VoidCallback onTap;

  const _ProgramCard({required this.program, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  program.imageUrl,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: AppSpacing.md,
                  left: AppSpacing.md,
                  child: Wrap(
                    spacing: 6,
                    children: program.badges.map((badge) => _buildBadge(badge)).toList(),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.mosque_rounded, color: AppColors.primary, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        program.masjid,
                        style: AppTextStyles.caption.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(program.title, style: AppTextStyles.title),
                  const SizedBox(height: 6),
                  Text(
                    program.description,
                    style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Terkumpul', style: AppTextStyles.caption),
                      Text(
                        '${(program.progress * 100).toInt()}%',
                        style: AppTextStyles.caption.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _ProgressBar(value: program.progress),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Dana Terkumpul', style: AppTextStyles.caption),
                          const SizedBox(height: 2),
                          Text(
                            _formatCurrency(program.danaTerkumpul),
                            style: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('Target', style: AppTextStyles.caption),
                          const SizedBox(height: 2),
                          Text(
                            _formatCurrency(program.targetDana),
                            style: AppTextStyles.label.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String label) {
    Color color = AppColors.primary;
    if (label == 'Mendesak') color = AppColors.error;
    if (label == 'Hampir Selesai') color = AppColors.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          fontFamily: AppTextStyles.fontFamily,
        ),
      ),
    );
  }

  String _formatCurrency(double amount) {
    return 'Rp ${amount.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }
}

class _ProgressBar extends StatelessWidget {
  final double value;
  const _ProgressBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(3),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryDark, AppColors.primary],
            ),
            borderRadius: BorderRadius.circular(3),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 4,
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
