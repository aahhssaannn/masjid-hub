import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:intl/intl.dart';

class TakmirDetailDonasiProgramScreen extends StatefulWidget {
  final Map<String, dynamic> program;

  const TakmirDetailDonasiProgramScreen({super.key, required this.program});

  @override
  State<TakmirDetailDonasiProgramScreen> createState() => _TakmirDetailDonasiProgramScreenState();
}

class _TakmirDetailDonasiProgramScreenState extends State<TakmirDetailDonasiProgramScreen> {
  final _currencyFormat = NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0);
  final _dateFormat = DateFormat('dd MMM yyyy, HH:mm');
  
  String _searchQuery = '';
  String _statusFilter = 'Semua';

  // Dummy data donatur
  final List<Map<String, dynamic>> _dummyDonors = [
    {'full_name': 'Ahmad Fauzi', 'amount': 500000, 'created_at': '2026-02-28T09:00:00Z', 'payment_status': 'success', 'is_anonymous': false},
    {'full_name': 'Siti Maryam', 'amount': 1000000, 'created_at': '2026-02-28T08:30:00Z', 'payment_status': 'success', 'is_anonymous': false},
    {'full_name': null, 'amount': 250000, 'created_at': '2026-02-27T15:00:00Z', 'payment_status': 'success', 'is_anonymous': true},
    {'full_name': 'Budi Santoso', 'amount': 150000, 'created_at': '2026-02-27T10:00:00Z', 'payment_status': 'pending', 'is_anonymous': false},
    {'full_name': 'Hamba Allah', 'amount': 50000, 'created_at': '2026-02-26T14:20:00Z', 'payment_status': 'success', 'is_anonymous': true},
  ];

  @override
  Widget build(BuildContext context) {
    final collected = widget.program['collected_amount'] ?? 25600000.0;
    final target = widget.program['target_amount'] ?? 50000000.0;
    final progress = collected / target;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detail Donasi Program'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),
            
            // Bagian 1 — Ringkasan Program
            _buildProgramSummary(collected, target, progress),
            const SizedBox(height: AppSpacing.xxxl),

            // Bagian 4 — Statistik Mini
            _buildMiniStats(),
            const SizedBox(height: AppSpacing.xxxl),

            // Bagian 3 — Filter & Search
            const Text('Daftar Donatur', style: AppTextStyles.headline3),
            const SizedBox(height: AppSpacing.lg),
            _buildFilters(),
            const SizedBox(height: AppSpacing.lg),

            // Bagian 2 — Daftar Donatur
            _buildDonorsList(),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramSummary(double collected, double target, double progress) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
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
              Expanded(
                child: Text(
                  widget.program['title'] ?? 'Renovasi Atap Masjid',
                  style: AppTextStyles.headline2.copyWith(fontSize: 18),
                ),
              ),
              _buildBadge(
                (widget.program['status'] ?? 'aktif') == 'aktif' ? 'AKTIF' : 'SELESAI',
                (widget.program['status'] ?? 'aktif') == 'aktif' ? AppColors.primary : AppColors.textMuted,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Terkumpul', style: AppTextStyles.caption),
                  Text(_currencyFormat.format(collected), style: AppTextStyles.title.copyWith(color: AppColors.primary, fontSize: 18)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Target', style: AppTextStyles.caption),
                  Text(_currencyFormat.format(target), style: AppTextStyles.title.copyWith(fontSize: 14)),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            backgroundColor: AppColors.surfaceVariant,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            borderRadius: BorderRadius.circular(4),
            minHeight: 8,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sisa: ${_currencyFormat.format((target - collected).clamp(0, double.infinity))}',
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStats() {
    double largest = 1000000;
    double today = 1500000;
    int totalTx = 42;

    return Row(
      children: [
        Expanded(child: _buildSmallStatCard('Terbesar', _currencyFormat.format(largest), Icons.workspace_premium_rounded, Colors.orangeAccent)),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: _buildSmallStatCard('Hari Ini', _currencyFormat.format(today), Icons.today_rounded, Colors.blueAccent)),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: _buildSmallStatCard('Transaksi', totalTx.toString(), Icons.swap_horiz_rounded, AppColors.primary)),
      ],
    );
  }

  Widget _buildSmallStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 9)),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Column(
      children: [
        TextField(
          onChanged: (val) => setState(() => _searchQuery = val),
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Cari nama donatur...',
            hintStyle: const TextStyle(color: AppColors.textMuted),
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
            filled: true,
            fillColor: AppColors.surfaceVariant,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: ['Semua', 'Success', 'Pending'].map((status) {
            final isSelected = _statusFilter == status;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(status, style: TextStyle(fontSize: 12, color: isSelected ? Colors.black : Colors.white)),
                selected: isSelected,
                onSelected: (val) => setState(() => _statusFilter = status),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.card,
                checkmarkColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: isSelected ? AppColors.primary : AppColors.cardBorder)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDonorsList() {
    var donations = _dummyDonors;

    // Apply filters
    if (_statusFilter != 'Semua') {
      donations = donations.where((d) => d['payment_status'].toString().toLowerCase() == _statusFilter.toLowerCase()).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      donations = donations.where((d) {
        final name = d['is_anonymous'] == true ? 'Hamba Allah' : (d['full_name'] ?? 'Donatur');
        return name.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    if (donations.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.cardBorder, style: BorderStyle.none),
        ),
        child: const Center(
          child: Text('Belum ada donasi terdaftar', style: TextStyle(color: AppColors.textMuted)),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: donations.length,
      itemBuilder: (context, index) {
        final donation = donations[index];
        final bool isAnon = donation['is_anonymous'] ?? false;
        final String name = isAnon ? 'Hamba Allah' : (donation['full_name'] ?? 'Donatur');
        final double amount = (donation['amount'] as num).toDouble();
        final DateTime date = DateTime.parse(donation['created_at']);
        final String status = donation['payment_status'] ?? 'pending';

        return Container(
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    isAnon ? Icons.person_off_rounded : Icons.person_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.title.copyWith(fontSize: 14)),
                    const SizedBox(height: 2),
                    Text(_dateFormat.format(date), style: AppTextStyles.caption),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _currencyFormat.format(amount),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Manrope'),
                  ),
                  const SizedBox(height: 4),
                  _buildBadge(
                    status.toUpperCase(),
                    status == 'success' ? AppColors.primary : (status == 'pending' ? Colors.orange : Colors.red),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        text, 
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700),
      ),
    );
  }
}
