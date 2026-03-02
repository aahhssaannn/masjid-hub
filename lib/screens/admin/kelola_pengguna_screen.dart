import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';

class KelolaPenggunaScreen extends StatefulWidget {
  const KelolaPenggunaScreen({super.key});

  @override
  State<KelolaPenggunaScreen> createState() => _KelolaPenggunaScreenState();
}

class _KelolaPenggunaScreenState extends State<KelolaPenggunaScreen> {
  final _supabase = Supabase.instance.client;

  Future<void> _updateUserStatus(String userId, bool active) async {
    try {
      await _supabase.from('profiles').update({'is_active': active}).eq('id', userId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(active ? 'Pengguna diaktifkan' : 'Pengguna dinonaktifkan'),
            backgroundColor: active ? AppColors.primary : AppColors.error,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memperbarui status'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _updateUserRole(String userId, String role) async {
    try {
      await _supabase.from('profiles').update({'role': role}).eq('id', userId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Role diperbarui menjadi $role'), backgroundColor: AppColors.primary),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memperbarui role'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  void _showEditRoleDialog(String userId, String currentRole) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusLg)),
        title: const Text('Edit Role Pengguna', style: AppTextStyles.headline3),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Jamaah', style: AppTextStyles.body),
              trailing: currentRole == 'jamaah' ? const Icon(Icons.check, color: AppColors.primary) : null,
              onTap: () {
                _updateUserRole(userId, 'jamaah');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Takmir', style: AppTextStyles.body),
              trailing: currentRole == 'takmir' ? const Icon(Icons.check, color: AppColors.primary) : null,
              onTap: () {
                _updateUserRole(userId, 'takmir');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Kelola Pengguna Sistem'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: _supabase.from('profiles').stream(primaryKey: ['id']).order('full_name'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)));
          }

          final users = snapshot.data ?? [];

          if (users.isEmpty) {
            return const Center(child: Text('Tidak ada pengguna ditemukan', style: TextStyle(color: AppColors.textMuted)));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final String userId = user['id'] ?? '';
              final String name = user['full_name'] ?? 'No Name';
              final String email = user['email'] ?? 'No Email';
              final String role = user['role'] ?? 'jamaah';
              final bool isActive = user['is_active'] ?? true;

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
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceVariant,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          name.isNotEmpty ? name[0].toUpperCase() : '?', 
                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: AppTextStyles.title),
                          Text(email, style: AppTextStyles.bodySmall),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildBadge(role.toUpperCase(), role == 'takmir' ? Colors.orange : Colors.blue),
                              const SizedBox(width: 8),
                              if (!isActive) _buildBadge('NON-AKTIF', Colors.red),
                            ],
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      color: AppColors.card,
                      icon: const Icon(Icons.more_vert_rounded, color: AppColors.textMuted),
                      onSelected: (value) {
                        if (value == 'role') _showEditRoleDialog(userId, role);
                        if (value == 'status') {
                          _updateUserStatus(userId, !isActive);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'role',
                          child: Text('Edit Role', style: AppTextStyles.body),
                        ),
                        PopupMenuItem(
                          value: 'status',
                          child: Text(
                            isActive ? 'Nonaktifkan' : 'Aktifkan', 
                            style: AppTextStyles.body,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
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
