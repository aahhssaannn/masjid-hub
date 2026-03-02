
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:masjid_hub/models/quran_model.dart';
import 'package:masjid_hub/models/hadits_model.dart';

class ApiService {
  static const String baseUrl = 'https://cdn.idnbogor.id';

  // QURAN
  Future<List<Surah>> getAllSurah() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/v1/surat'));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body)['data'];
        return data.map((json) => Surah.fromJson(json)).toList();
      }
      throw Exception('Failed to load surah');
    } catch (e) {
      // Try loading local if exists
      return _loadLocalSurahs();
    }
  }

  Future<SurahDetail> getSurahDetail(int nomor) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/v1/surat/$nomor'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data'];
        return SurahDetail.fromJson(data);
      }
      throw Exception('Failed to load surah detail');
    } catch (e) {
      return _loadLocalSurahDetail(nomor);
    }
  }

  Future<Map<String, dynamic>> getTafsir(int nomor) async {
    final response = await http.get(Uri.parse('$baseUrl/api/v1/tafsir/$nomor'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data'];
    }
    throw Exception('Failed to load tafsir');
  }

  // HADITS
  Future<List<Hadits>> getHaditsList() async {
    final response = await http.get(Uri.parse('$baseUrl/api/hadits'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Hadits.fromJson(json)).toList();
    }
    throw Exception('Failed to load hadits list');
  }

  Future<Hadits> getHaditsDetail(int nomor) async {
    final response = await http.get(Uri.parse('$baseUrl/api/hadits/$nomor'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Sometimes it returns a list with 1 item or just the item
      if (data is List) return Hadits.fromJson(data.first);
      return Hadits.fromJson(data);
    }
    throw Exception('Failed to load hadits');
  }

  // OFFLINE HELPERS
  Future<List<Surah>> _loadLocalSurahs() async {
    final file = await _getLocalFile('surahs.json');
    if (await file.exists()) {
      final content = await file.readAsString();
      final List data = json.decode(content);
      return data.map((json) => Surah.fromJson(json)).toList();
    }
    throw Exception('Offline: Surah belum diunduh.');
  }

  Future<SurahDetail> _loadLocalSurahDetail(int nomor) async {
    final file = await _getLocalFile('surah_$nomor.json');
    if (await file.exists()) {
      final content = await file.readAsString();
      final data = json.decode(content);
      return SurahDetail.fromJson(data);
    }
    throw Exception('Offline: Surah belum diunduh.');
  }

  Future<File> _getLocalFile(String filename) async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$filename');
  }

  Future<void> saveSurahLocally(SurahDetail surah) async {
    final file = await _getLocalFile('surah_${surah.nomor}.json');
    await file.writeAsString(json.encode(surah));
  }
}
