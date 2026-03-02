import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/widgets/app_button.dart';
import 'package:masjid_hub/widgets/app_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
} 

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  int _selectedRole = 0; // 0 = Jamaah, 1 = Takmir
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final roleStr = _selectedRole == 0 ? 'jamaah' : 'takmir';
      
      await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        data: {
          'full_name': _nameController.text.trim(),
          'role': roleStr,
        },
      );

      if (mounted) {
        if (_selectedRole == 0) {
          // Jamaah is auto-verified, go to main dashboard
          Navigator.pushReplacementNamed(context, AppRoutes.main);
        } else {
          // Takmir needs verification
          Navigator.pushReplacementNamed(context, AppRoutes.waitingVerification);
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
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxxl),
              // Logo
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.mosque_rounded, color: Colors.black, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Text('MasjidHub', style: AppTextStyles.headline3),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              const Text('Kelola masjid dan donasi dengan mudah.', style: AppTextStyles.subtitle),
              const SizedBox(height: AppSpacing.xxxl),
              
              const Text('Daftar Akun', style: TextStyle(fontFamily: 'Manrope', fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.5)),
              const SizedBox(height: 4),
              const Text('Lengkapi data diri Anda untuk mulai menggunakan aplikasi.', style: AppTextStyles.subtitle),
              const SizedBox(height: AppSpacing.xxl),

              AppTextField(
                label: 'Nama Lengkap', 
                hint: 'Masukkan nama lengkap',
                controller: _nameController,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Email', 
                hint: 'Masukkan email',
                controller: _emailController,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Password', 
                hint: 'Buat password', 
                obscureText: true,
                controller: _passwordController,
              ),
              const SizedBox(height: AppSpacing.xxl),

              Text('Pilih Peran', style: AppTextStyles.label.copyWith(color: AppColors.textPrimary)),
              const SizedBox(height: AppSpacing.md),
              _RoleCard(
                title: 'Jamaah (User)',
                description: 'Untuk jamaah yang ingin berdonasi dan melihat laporan kegiatan.',
                isSelected: _selectedRole == 0,
                onTap: () => setState(() => _selectedRole = 0),
              ),
              const SizedBox(height: AppSpacing.md),
              _RoleCard(
                title: 'Takmir Masjid',
                description: 'Untuk pengurus masjid yang ingin mengelola laporan kegiatan.',
                isSelected: _selectedRole == 1,
                onTap: () => setState(() => _selectedRole = 1),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              AppButton(
                label: _isLoading ? 'Memproses...' : 'Daftar Sekarang',
                onTap: _isLoading ? null : _handleRegister,
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sudah punya akun? ', style: AppTextStyles.caption),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                    child: Text('Masuk', style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({required this.title, required this.description, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0D2B1A) : AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.textMuted, width: 2),
              ),
              child: isSelected ? Center(child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle))) : null,
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700, color: isSelected ? AppColors.primary : AppColors.textPrimary)),
                  Text(description, style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
