
class TakmirStats {
  final String namaMasjid;
  final bool isVerified;
  final double totalDanaTerkumpul;
  final int totalProgramAktif;
  final int totalLaporan;

  TakmirStats({
    required this.namaMasjid,
    required this.isVerified,
    required this.totalDanaTerkumpul,
    required this.totalProgramAktif,
    required this.totalLaporan,
  });
}

class TakmirProgram {
  final String id;
  final String title;
  final String description;
  final double targetDana;
  final double danaTerkumpul;
  final DateTime deadline;
  final String imageUrl;
  final String status; // 'Aktif' or 'Selesai'

  TakmirProgram({
    required this.id,
    required this.title,
    required this.description,
    required this.targetDana,
    required this.danaTerkumpul,
    required this.deadline,
    required this.imageUrl,
    required this.status,
  });
}

class TakmirLaporan {
  final String id;
  final String programId;
  final String programTitle;
  final double danaTerpakai;
  final String rincian;
  final DateTime tanggal;
  final String buktiUrl;

  TakmirLaporan({
    required this.id,
    required this.programId,
    required this.programTitle,
    required this.danaTerpakai,
    required this.rincian,
    required this.tanggal,
    required this.buktiUrl,
  });
}
