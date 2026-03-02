import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/screens/detail_aktivitas_dana_screen.dart';

class DetailDanaMasjidScreen extends StatelessWidget {
  const DetailDanaMasjidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header image / hero area
              Container(
                height: 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D2B1A), Color(0xFF0A0A0A)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.mosque_rounded,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 24,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: AppColors.textPrimary,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                    const Positioned(
                      bottom: 16,
                      left: 24,
                      child: Text(
                        'Masjid Al-Ikhlas',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Mosque name
                    const Text(
                      'Masjid Al-Ikhlas',
                      style: AppTextStyles.headline2,
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: AppColors.textMuted,
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Jl. Merdeka No. 123, Kel. Gambir, Jakarta Pusat',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Saldo card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0D2B1A), Color(0xFF102014)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Saldo Saat Ini',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Rp 145.250.000',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Update terakhir: 24 Mei 2024, 10:00',
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Program Aktif section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Program Aktif',
                          style: AppTextStyles.headline3,
                        ),
                        Text(
                          'Lihat Semua',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.warning.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.construction_rounded,
                              color: AppColors.warning,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Text(
                              'Renovasi Tempat Wudhu',
                              style: AppTextStyles.title,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: AppColors.textMuted,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Aktivitas Dana section
                    const Text(
                      'Aktivitas Dana',
                      style: AppTextStyles.headline3,
                    ),
                    const SizedBox(height: 12),
                    _TransactionItem(
                      icon: Icons.shopping_cart_rounded,
                      title: 'Pembelian Kurma',
                      date: '24 Mei 2024 • 09:30',
                      amount: '- Rp 1.500.000',
                      isExpense: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DetailAktivitasDanaScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(color: AppColors.divider, height: 1),
                    _TransactionItem(
                      icon: Icons.volunteer_activism_rounded,
                      title: 'Infaq Jumat',
                      date: '24 Mei 2024 • 13:15',
                      amount: '+ Rp 4.250.000',
                      isExpense: false,
                      onTap: () {},
                    ),
                    const Divider(color: AppColors.divider, height: 1),
                    _TransactionItem(
                      icon: Icons.water_drop_rounded,
                      title: 'Tagihan Air PDAM',
                      date: '23 Mei 2024 • 10:00',
                      amount: '- Rp 450.000',
                      isExpense: true,
                      onTap: () {},
                    ),
                    const Divider(color: AppColors.divider, height: 1),
                    _TransactionItem(
                      icon: Icons.qr_code_rounded,
                      title: 'QRIS Masjid',
                      date: '22 Mei 2024 • 18:45',
                      amount: '+ Rp 850.000',
                      isExpense: false,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;
  final String amount;
  final bool isExpense;
  final VoidCallback? onTap;

  const _TransactionItem({
    required this.icon,
    required this.title,
    required this.date,
    required this.amount,
    required this.isExpense,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isExpense
                    ? AppColors.error.withValues(alpha: 0.08)
                    : AppColors.income.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isExpense ? AppColors.error : AppColors.income,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.title),
                  const SizedBox(height: 2),
                  Text(date, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            Text(
              amount,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isExpense ? AppColors.error : AppColors.income,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
