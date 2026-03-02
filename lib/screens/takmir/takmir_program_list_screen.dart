import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:intl/intl.dart';

class TakmirProgramListScreen extends StatelessWidget {
  const TakmirProgramListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Program Donasi'),
        automaticallyImplyLeading: false, // In bottom nav
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              itemCount: 3, // Dummy count
              itemBuilder: (context, index) {
                final dummyPrograms = [
                  {
                    'id': '1',
                    'title': 'Renovasi Atap Masjid',
                    'status': 'aktif',
                    'target_amount': 50000000.0,
                    'collected_amount': 25600000.0,
                    'created_at': '2026-02-28T00:00:00Z',
                  },
                  {
                    'id': '2',
                    'title': 'Buka Puasa Bersama',
                    'status': 'aktif',
                    'target_amount': 15000000.0,
                    'collected_amount': 5000000.0,
                    'created_at': '2026-02-27T00:00:00Z',
                  },
                  {
                    'id': '3',
                    'title': 'Santunan Anak Yatim',
                    'status': 'selesai',
                    'target_amount': 10000000.0,
                    'collected_amount': 10500000.0,
                    'created_at': '2026-02-20T00:00:00Z',
                  },
                ];

                final program = dummyPrograms[index];
                final String status = program['status'] as String;
                
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context, 
                    AppRoutes.takmirDetailDonasi,
                    arguments: program,
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildBadge(status.toUpperCase(), status == 'aktif' ? AppColors.primary : AppColors.textMuted),
                            Text(
                              DateFormat('dd MMM yyyy').format(DateTime.parse(program['created_at'] as String)), 
                              style: AppTextStyles.caption
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(program['title'] as String, style: AppTextStyles.title),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Target: Rp ${NumberFormat('#,###', 'id').format(program['target_amount'] ?? 0)}', 
                              style: AppTextStyles.bodySmall
                            ),
                            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.takmirTambahProgram),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.black),
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text, 
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700),
      ),
    );
  }
}
