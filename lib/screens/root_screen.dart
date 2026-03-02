import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  @override
  void initState() {
    super.initState();
    _handleInitialRoute();
  }

  Future<void> _handleInitialRoute() async {
    // Small delay to ensure everything is ready
    await Future.delayed(const Duration(milliseconds: 500));

    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
      return;
    }

    try {
      final user = session.user;
      final profile = await Supabase.instance.client
          .from('profiles')
          .select('is_verified, role')
          .eq('id', user.id)
          .single();

      final isVerified = profile['is_verified'] as bool? ?? false;
      final role = profile['role'] as String? ?? 'jamaah';

      if (mounted) {
        if (role == 'super_admin') {
          Navigator.pushReplacementNamed(context, AppRoutes.adminMain);
        } else if (role == 'takmir') {
          if (isVerified) {
            Navigator.pushReplacementNamed(context, AppRoutes.takmirMain);
          } else {
            Navigator.pushReplacementNamed(
                context, AppRoutes.waitingVerification);
          }
        } else {
          // Jamaah flow
          Navigator.pushReplacementNamed(context, AppRoutes.main);
        }
      }
    } catch (e) {
      // If error (e.g. no profile found), fallback to login for safety
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }
}
