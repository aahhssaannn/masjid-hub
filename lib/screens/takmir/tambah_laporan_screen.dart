
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/main.dart';
import 'package:masjid_hub/widgets/app_button.dart';
import 'package:masjid_hub/widgets/app_text_field.dart';
import 'package:masjid_hub/services/takmir_service.dart';
import 'package:masjid_hub/models/takmir_model.dart';
import 'package:masjid_hub/core/utils/currency_formatter.dart';
import 'package:intl/intl.dart';

class TambahLaporanScreen extends StatefulWidget {
  const TambahLaporanScreen({super.key});

  @override
  State<TambahLaporanScreen> createState() => _TambahLaporanScreenState();
}

class _TambahLaporanScreenState extends State<TambahLaporanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _danaController = TextEditingController();
  final _rincianController = TextEditingController();
  
  TakmirProgram? _selectedProgram;
  DateTime _tanggalLaporan = DateTime.now();
  File? _buktiImage;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();
  
  final TakmirService _takmirService = TakmirService();
  late Future<List<TakmirProgram>> _programsFuture;

  @override
  void initState() {
    super.initState();
    _programsFuture = _takmirService.getPrograms();
  }

  @override
  void dispose() {
    _danaController.dispose();
    _rincianController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _tanggalLaporan,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: AppColors.textOnPrimary,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _tanggalLaporan = picked);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      setState(() => _buktiImage = File(image.path));
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_rounded, color: AppColors.primary),
              title: const Text('Kamera', style: AppTextStyles.body),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded, color: AppColors.primary),
              title: const Text('Galeri', style: AppTextStyles.body),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate() || _selectedProgram == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap lengkapi semua field')),
      );
      return;
    }

    setState(() => _isLoading = true);
    
    // Parse dana from currency format
    String danaText = _danaController.text.replaceAll(RegExp(r'[^0-9]'), '');
    
    final success = await _takmirService.createLaporan(
      programId: _selectedProgram!.id,
      danaTerpakai: double.parse(danaText),
      rincian: _rincianController.text,
      tanggal: _tanggalLaporan,
    );

    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        Navigator.pushReplacementNamed(context, AppRoutes.takmirLaporanSukses);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Tambah Laporan', style: AppTextStyles.headline3),
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<List<TakmirProgram>>(
          future: _programsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primary));
            }
            final programs = snapshot.data ?? [];

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildProgramDropdown(programs),
                    const SizedBox(height: 16),
                    _buildDatePicker(),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: 'Dana Terpakai',
                      hint: 'Contoh: 500.000',
                      controller: _danaController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [CurrencyInputFormatter()],
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: 'Rincian Pengeluaran',
                      hint: 'Contoh: Pembelian semen 50 sak...',
                      controller: _rincianController,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 16),
                    _buildBuktiPhoto(),
                    const SizedBox(height: 32),
                    AppButton(
                      label: _isLoading ? 'Memproses...' : 'Simpan Laporan',
                      onTap: _isLoading ? null : _handleSubmit,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProgramDropdown(List<TakmirProgram> programs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Pilih Program', style: AppTextStyles.label),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: AppColors.surface,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              builder: (context) => Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: programs.length,
                  itemBuilder: (context, index) {
                    final p = programs[index];
                    return ListTile(
                      title: Text(p.title, style: AppTextStyles.body),
                      trailing: _selectedProgram?.id == p.id ? const Icon(Icons.check_circle_rounded, color: AppColors.primary) : null,
                      onTap: () {
                        setState(() => _selectedProgram = p);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.inputBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedProgram == null ? 'Pilih Program Masjid' : _selectedProgram!.title,
                  style: AppTextStyles.body.copyWith(
                    color: _selectedProgram == null ? AppColors.textMuted : AppColors.textPrimary,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Tanggal Laporan', style: AppTextStyles.label),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _selectDate,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.inputBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd MMMM yyyy').format(_tanggalLaporan),
                  style: AppTextStyles.body,
                ),
                const Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.primary),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBuktiPhoto() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Bukti Foto / Struk', style: AppTextStyles.label),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _showImagePickerOptions,
          child: Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: _buktiImage != null
                ? Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          _buktiImage!,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => setState(() => _buktiImage = null),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                            child: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_enhance_rounded, size: 24, color: AppColors.primary),
                      ),
                      const SizedBox(height: 10),
                      const Text('Lampirkan Bukti', style: AppTextStyles.label),
                      const SizedBox(height: 4),
                      const Text('Jpg, Png atau Heic', style: AppTextStyles.caption),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
