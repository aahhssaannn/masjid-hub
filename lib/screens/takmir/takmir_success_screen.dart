
import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/widgets/app_button.dart';

class TakmirSuccessScreen extends StatelessWidget {
  final String title;
  final String message;

  const TakmirSuccessScreen({super.key, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 64),
              ),
              const SizedBox(height: 32),
              Text(title, textAlign: TextAlign.center, style: AppTextStyles.headline2),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitle.copyWith(height: 1.6),
              ),
              const SizedBox(height: 48),
              AppButton(
                label: 'Kembali ke Dashboard',
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.takmirDashboard, (route) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

