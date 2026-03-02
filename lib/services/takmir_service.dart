
import 'package:masjid_hub/models/takmir_model.dart';

class TakmirService {
  // Mock Stats
  Future<TakmirStats> getTakmirStats() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return TakmirStats(
      namaMasjid: 'Masjid Agung Al-Falah',
      isVerified: true,
      totalDanaTerkumpul: 125000000,
      totalProgramAktif: 8,
      totalLaporan: 12,
    );
  }

  // Mock Programs
  Future<List<TakmirProgram>> getPrograms() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      TakmirProgram(
        id: '1',
        title: 'Renovasi Atap Masjid',
        description: 'Perbaikan atap bocor di area utama sholat.',
        targetDana: 50000000,
        danaTerkumpul: 35000000,
        deadline: DateTime.now().add(const Duration(days: 30)),
        imageUrl: 'assets/images/programs/renovasi.jpg',
        status: 'Aktif',
      ),
      TakmirProgram(
        id: '2',
        title: 'Santunan Anak Yatim',
        description: 'Berbagi kebahagiaan bersama 100 anak yatim.',
        targetDana: 15000000,
        danaTerkumpul: 15000000,
        deadline: DateTime.now().subtract(const Duration(days: 5)),
        imageUrl: 'assets/images/programs/yatim.jpg',
        status: 'Selesai',
      ),
      TakmirProgram(
        id: '3',
        title: 'Pembangunan Menara',
        description: 'Pembangunan menara masjid tahap kedua.',
        targetDana: 200000000,
        danaTerkumpul: 85000000,
        deadline: DateTime.now().add(const Duration(days: 120)),
        imageUrl: 'assets/images/programs/menara.jpg',
        status: 'Aktif',
      ),
    ];
  }

  // Mock Laporan
  Future<List<TakmirLaporan>> getLaporan() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      TakmirLaporan(
        id: '101',
        programId: '2',
        programTitle: 'Santunan Anak Yatim',
        danaTerpakai: 15000000,
        rincian: 'Sewa gedung, catering, dan uang tunai santunan.',
        tanggal: DateTime.now().subtract(const Duration(days: 2)),
        buktiUrl: 'assets/images/laporan/bukti1.jpg',
      ),
    ];
  }

  // Action Methods
  Future<bool> createProgram({
    required String title,
    required String description,
    required double targetDana,
    required DateTime deadline,
    String? imagePath,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> createLaporan({
    required String programId,
    required double danaTerpakai,
    required String rincian,
    required DateTime tanggal,
    String? buktiPath,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
