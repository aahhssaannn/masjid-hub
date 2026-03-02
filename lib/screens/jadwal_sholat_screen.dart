import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

class JadwalSholatScreen extends StatefulWidget {
  const JadwalSholatScreen({super.key});

  @override
  State<JadwalSholatScreen> createState() => _JadwalSholatScreenState();
}

class _JadwalSholatScreenState extends State<JadwalSholatScreen> {
  Future<Map<String, dynamic>?>? _prayerFuture;
  Timer? _countdownTimer;
  Duration _timeToNext = Duration.zero;
  String _nextPrayer = '';
  String _currentPrayer = '';
  String _cityName = 'Sedang mencari lokasi...';
  bool _gpsEnabled = true;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _prayerFuture = _checkLocationAndFetch();
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<Map<String, dynamic>?> _checkLocationAndFetch() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _gpsEnabled = false);
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    
    if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
      setState(() => _gpsEnabled = false);
      return null;
    }

    // Using modern LocationSettings to avoid deprecation warnings
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.low,
      distanceFilter: 100,
    );
    
    Position position = await Geolocator.getCurrentPosition(locationSettings: locationSettings);
    return _fetchPrayerTimesAladhan(position.latitude, position.longitude);
  }

  Future<Map<String, dynamic>?> _fetchPrayerTimesAladhan(double lat, double lng) async {
    try {
      final now = DateTime.now();
      final timestamp = now.millisecondsSinceEpoch ~/ 1000;
      // Using Aladhan API with GPS coordinates for accurate synchronization
      // Method 20 is Kemenag (Indonesian Ministry of Religious Affairs)
      final url = 'https://api.aladhan.com/v1/timings/$timestamp?latitude=$lat&longitude=$lng&method=20';
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data'];
        
        setState(() {
          _cityName = data['meta']['timezone'] ?? 'Lokasi Saat Ini';
          if (_cityName.contains('/')) {
            _cityName = _cityName.split('/').last.replaceAll('_', ' ');
          }
        });

        _startCountdown(data['timings']);
        return data['timings'];
      }
    } catch (e) {
      debugPrint('Error fetching prayer times: $e');
    }
    return null;
  }

  void _startCountdown(Map<String, dynamic> timings) {
    _countdownTimer?.cancel();
    
    final List<MapEntry<String, String>> prayers = [
      MapEntry('Imsak', timings['Imsak']),
      MapEntry('Subuh', timings['Fajr']),
      MapEntry('Dzuhur', timings['Dhuhr']),
      MapEntry('Ashar', timings['Asr']),
      MapEntry('Maghrib', timings['Maghrib']),
      MapEntry('Isya', timings['Isha']),
    ];

    final now = DateTime.now();
    DateTime? nextTime;
    String nextName = '';
    String currentName = 'Isya';

    for (var i = 0; i < prayers.length; i++) {
      final timeParts = prayers[i].value.split(':');
      final prayerTime = DateTime(now.year, now.month, now.day, int.parse(timeParts[0]), int.parse(timeParts[1]));
      
      if (prayerTime.isAfter(now)) {
        nextName = prayers[i].key;
        nextTime = prayerTime;
        currentName = i > 0 ? prayers[i-1].key : 'Isya';
        break;
      }
    }

    if (nextTime == null) {
      nextName = 'Imsak';
      currentName = 'Isya';
      final timeParts = prayers[0].value.split(':');
      nextTime = DateTime(now.year, now.month, now.day + 1, int.parse(timeParts[0]), int.parse(timeParts[1]));
    }

    if (mounted) {
      setState(() {
        _nextPrayer = nextName;
        _currentPrayer = currentName;
        _timeToNext = nextTime!.difference(now);
      });

      _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {
          if (_timeToNext.inSeconds > 0) {
            _timeToNext -= const Duration(seconds: 1);
          } else {
            _refreshData();
          }
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_gpsEnabled) return _buildGpsDisabled();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>?>(
          future: _prayerFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primary));
            }
            if (snapshot.hasError || snapshot.data == null) {
              return _buildError();
            }
            return _buildContent(snapshot.data!);
          },
        ),
      ),
    );
  }

  Widget _buildGpsDisabled() {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.xxl,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 18),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xxxl),
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: const Icon(Icons.location_off_rounded, color: AppColors.textMuted, size: 48),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              const Text('Lokasi Tidak Aktif', style: AppTextStyles.headline2, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Aktifkan layanan lokasi untuk mendapatkan jadwal sholat yang akurat sesuai posisi Anda.',
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await Geolocator.openLocationSettings();
                    setState(() {
                      _gpsEnabled = true;
                    });
                    _refreshData();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radiusMd)),
                  ),
                  child: const Text('Aktifkan Lokasi', style: AppTextStyles.button),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
);
  }

  Widget _buildError() {
    return Stack(
      children: [
        Positioned(
          top: AppSpacing.md,
          left: AppSpacing.xxl,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 18),
            ),
          ),
        ),
        Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off_rounded, color: AppColors.textMuted, size: 48),
          const SizedBox(height: AppSpacing.lg),
          const Text('Gagal Memuat Data', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.xxl),
          TextButton(
            onPressed: () => _refreshData(),
            child: const Text('Coba Lagi', style: TextStyle(color: AppColors.primary)),
          ),
        ],
          ),
        ),
      ],
    );
  }

  Widget _buildContent(Map<String, dynamic> timings) {
    final List<Map<String, String>> list = [
      {'name': 'Imsak', 'time': timings['Imsak']},
      {'name': 'Subuh', 'time': timings['Fajr']},
      {'name': 'Terbit', 'time': timings['Sunrise']},
      {'name': 'Dzuhur', 'time': timings['Dhuhr']},
      {'name': 'Ashar', 'time': timings['Asr']},
      {'name': 'Maghrib', 'time': timings['Maghrib']},
      {'name': 'Isya', 'time': timings['Isha']},
    ];

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.xxl),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D2B1A), Color(0xFF091810)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(25),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withAlpha(51)),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                  const Text('Jadwal Sholat', style: AppTextStyles.headline3),
                  const SizedBox(width: 44), // Spacer to balance the back button
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(_cityName, style: AppTextStyles.subtitle),
              const SizedBox(height: AppSpacing.sm),
              Text(
                _getPrayerTimeByName(timings, _currentPrayer),
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  // Using fixed values to avoid version-specific deprecation issues if needed, 
                  // but keeping it compatible with current theme.
                  color: AppColors.primary.withAlpha(25), 
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withAlpha(51)),
                ),
                child: Text(
                  '${_formatCountdown()} menuju $_nextPrayer',
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              final isCurrent = item['name'] == _currentPrayer;
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: isCurrent ? const Color(0xFF0D2B1A) : AppColors.card,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color: isCurrent ? AppColors.primary : AppColors.cardBorder,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['name']!,
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                        color: isCurrent ? AppColors.primary : AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      item['time']!,
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w600,
                        color: isCurrent ? AppColors.primary : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _getPrayerTimeByName(Map<String, dynamic> timings, String name) {
    switch (name) {
      case 'Subuh': return timings['Fajr'] ?? '--:--';
      case 'Dzuhur': return timings['Dhuhr'] ?? '--:--';
      case 'Ashar': return timings['Asr'] ?? '--:--';
      case 'Maghrib': return timings['Maghrib'] ?? '--:--';
      case 'Isya': return timings['Isha'] ?? '--:--';
      case 'Imsak': return timings['Imsak'] ?? '--:--';
      default: return '--:--';
    }
  }

  String _formatCountdown() {
    final hours = _timeToNext.inHours.toString().padLeft(2, '0');
    final minutes = (_timeToNext.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (_timeToNext.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}
