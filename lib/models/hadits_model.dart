
class Hadits {
  final int nomor;
  final String? judul;
  final String ar;
  final String id;

  Hadits({
    required this.nomor,
    this.judul,
    required this.ar,
    required this.id,
  });

  factory Hadits.fromJson(Map<String, dynamic> json) {
    return Hadits(
      nomor: json['nomor'] ?? 0,
      judul: json['judul'],
      ar: json['ar'] ?? '',
      id: json['id'] ?? '',
    );
  }
}
