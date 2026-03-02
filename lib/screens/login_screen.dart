import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/widgets/app_button.dart';
import 'package:masjid_hub/widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan password tidak boleh kosong')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final user = response.user;
      if (user != null) {
        // Fetch verification status from profiles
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
              Navigator.pushReplacementNamed(context, AppRoutes.waitingVerification);
            }
          } else {
            Navigator.pushReplacementNamed(context, AppRoutes.main);
          }
        }
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message), backgroundColor: AppColors.error),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Terjadi kesalahan tidak terduga'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              // Logo / App Name
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.mosque_rounded,
                      color: Colors.black, // Matching user's preferred black icon on green
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'MasjidHub',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Section label
              Text(
                'Masuk',
                style: AppTextStyles.label.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Masuk ke MasjidHub',
                style: AppTextStyles.headline1,
              ),
              const SizedBox(height: 8),
              const Text(
                'Kelola manajemen masjid dan donasi dengan mudah dan aman.',
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(height: 32),
              // Email field
              AppTextField(
                label: 'Email',
                hint: 'Masukkan email Anda',
                controller: _emailController,
              ),
              const SizedBox(height: 16),
              // Password field
              AppTextField(
                label: 'Password',
                hint: 'Masukkan password Anda',
                obscureText: true,
                controller: _passwordController,
                suffixIcon: const Icon(
                  Icons.visibility_off_outlined,
                  color: AppColors.textMuted,
                  size: 20,
                ),
              ),
              const SizedBox(height: 12),
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Lupa Password?',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              // Login button
              AppButton(
                label: _isLoading ? 'Memproses...' : 'Masuk',
                onTap: _isLoading ? null : _handleLogin,
              ),
              const SizedBox(height: 24),
              // Register link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Belum punya akun? ',
                    style: AppTextStyles.bodySmall,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                    child: Text(
                      'Daftar',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Dev Bypass (Temporary)
              Center(
                child: TextButton(
                  onPressed: () {
                    // Direct navigation for testing purposes
                    Navigator.pushReplacementNamed(context, AppRoutes.adminMain);
                  },
                  child: Text(
                    'Login sebagai Admin (Dev Bypass)',
                    style: TextStyle(color: AppColors.textMuted.withOpacity(0.5), fontSize: 10),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
