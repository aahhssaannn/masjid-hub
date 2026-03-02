import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Qibla entry point — routes to correct sub-screen based on sensor/GPS state
// ─────────────────────────────────────────────────────────────────────────────
class QiblaFullscreenScreen extends StatefulWidget {
  const QiblaFullscreenScreen({super.key});

  @override
  State<QiblaFullscreenScreen> createState() => _QiblaFullscreenScreenState();
}

enum _QiblaState { loading, locationDisabled, sensorUnavailable, active }

class _QiblaFullscreenScreenState extends State<QiblaFullscreenScreen> {
  _QiblaState _state = _QiblaState.loading;
  Position? _position;
  bool _permanently = false;

  @override
  void initState() {
    super.initState();
    _checkAndInit();
  }

  Future<void> _checkAndInit() async {
    // Check compass
    final events = FlutterCompass.events;
    if (events == null) {
      setState(() => _state = _QiblaState.sensorUnavailable);
      return;
    }

    // Check GPS
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _state = _QiblaState.locationDisabled);
      return;
    }

    LocationPermission perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.deniedForever) {
      setState(() {
        _state = _QiblaState.locationDisabled;
        _permanently = true;
      });
      return;
    }
    if (perm == LocationPermission.denied) {
      setState(() => _state = _QiblaState.locationDisabled);
      return;
    }

    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      setState(() {
        _position = pos;
        _state = _QiblaState.active;
      });
    } catch (_) {
      setState(() => _state = _QiblaState.locationDisabled);
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_state) {
      case _QiblaState.loading:
        return const _QiblaLoading();
      case _QiblaState.sensorUnavailable:
        return const QiblaSensorUnavailableScreen();
      case _QiblaState.locationDisabled:
        return QiblaLocationDisabledScreen(isPermanent: _permanently);
      case _QiblaState.active:
        return _QiblaActiveScreen(position: _position!);
    }
  }
}

// ─── Loading placeholder ──────────────────────────────────────────────────────
class _QiblaLoading extends StatelessWidget {
  const _QiblaLoading();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Active Qibla compass screen
// ─────────────────────────────────────────────────────────────────────────────
class _QiblaActiveScreen extends StatefulWidget {
  final Position position;
  const _QiblaActiveScreen({required this.position});

  @override
  State<_QiblaActiveScreen> createState() => _QiblaActiveScreenState();
}

class _QiblaActiveScreenState extends State<_QiblaActiveScreen>
    with SingleTickerProviderStateMixin {
  double _smoothedHeading = 0;
  double _qiblaBearing = 0;
  double _distance = 0;
  late AnimationController _animController;
  late Animation<double> _needleAnim;
  double _prevAngle = 0;

  StreamSubscription<CompassEvent>? _compassSub;

  @override
  void initState() {
    super.initState();
    _qiblaBearing = _calculateQibla(widget.position.latitude, widget.position.longitude);
    _distance = _calculateDistance(widget.position.latitude, widget.position.longitude);

    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _needleAnim = Tween<double>(begin: 0, end: 0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );

    _compassSub = FlutterCompass.events!.listen((event) {
      if (!mounted) return;
      final heading = event.heading ?? 0;
      // Exponential smoothing
      _smoothedHeading = _smoothedHeading * 0.8 + heading * 0.2;
      final angle = (_qiblaBearing - _smoothedHeading) * math.pi / 180;
      if ((angle - _prevAngle).abs() > 0.01) {
        _needleAnim = Tween<double>(begin: _prevAngle, end: angle).animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );
        _prevAngle = angle;
        _animController.forward(from: 0);
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _compassSub?.cancel();
    _animController.dispose();
    super.dispose();
  }

  double _calculateQibla(double lat, double lon) {
    const kaabaLat = 21.4225 * math.pi / 180;
    const kaabaLon = 39.8262 * math.pi / 180;
    final userLat = lat * math.pi / 180;
    final userLon = lon * math.pi / 180;
    final deltaLon = kaabaLon - userLon;
    final y = math.sin(deltaLon) * math.cos(kaabaLat);
    final x = math.cos(userLat) * math.sin(kaabaLat) -
        math.sin(userLat) * math.cos(kaabaLat) * math.cos(deltaLon);
    final bearing = math.atan2(y, x) * 180 / math.pi;
    return (bearing + 360) % 360;
  }

  double _calculateDistance(double lat, double lon) {
    const R = 6371.0;
    const kaabaLat = 21.4225 * math.pi / 180;
    const kaabaLon = 39.8262 * math.pi / 180;
    final userLat = lat * math.pi / 180;
    final userLon = lon * math.pi / 180;
    final dLat = kaabaLat - userLat;
    final dLon = kaabaLon - userLon;
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(userLat) * math.cos(kaabaLat) * math.sin(dLon / 2) * math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return R * c;
  }

  String _directionLabel(double bearing) {
    const dirs = ['U', 'TL', 'T', 'TG', 'S', 'BD', 'B', 'BL'];
    return dirs[((bearing + 22.5) / 45).floor() % 8];
  }

  @override
  Widget build(BuildContext context) {
    final bearingDisplay = _qiblaBearing.toStringAsFixed(0);
    final dir = _directionLabel(_qiblaBearing);
    final distKm = (_distance / 1000).toStringAsFixed(0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xxl, AppSpacing.lg, AppSpacing.xxl, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Expanded(child: Text('Arah Kiblat', style: AppTextStyles.headline3)),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            // ── Bearing info ────────────────────────────────────
            Text(
              '$bearingDisplay° $dir',
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text('$distKm km dari lokasi Anda', style: AppTextStyles.subtitle),

            // ── Compass ─────────────────────────────────────────
            Expanded(
              child: Center(
                child: AnimatedBuilder(
                  animation: _needleAnim,
                  builder: (context, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer ring
                        Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.cardBorder, width: 2),
                            color: AppColors.card,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Cardinal labels
                              const _CardinalLabel(label: 'U', offset: Offset(0, -110)),
                              const _CardinalLabel(label: 'T', offset: Offset(110, 0)),
                              const _CardinalLabel(label: 'S', offset: Offset(0, 110)),
                              const _CardinalLabel(label: 'B', offset: Offset(-110, 0)),
                              // Tick marks
                              CustomPaint(painter: _CompassTicksPainter(), size: const Size(280, 280)),
                            ],
                          ),
                        ),
                        // Needle (Kaaba direction)
                        Transform.rotate(
                          angle: _needleAnim.value,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Green tip pointing to Qibla
                              Container(
                                width: 4,
                                height: 90,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [AppColors.primary, Color(0x0013EC5B)],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              // Center dot
                              Container(
                                width: 16,
                                height: 16,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              // Red tail
                              Container(
                                width: 4,
                                height: 90,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0x00FF4444), AppColors.error],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Kaaba icon at top of needle tip
                        Transform.translate(
                          offset: Offset(
                            _prevAngle == 0 ? 0 : 90 * math.sin(_needleAnim.value),
                            _prevAngle == 0 ? -106 : -90 * math.cos(_needleAnim.value),
                          ),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.mosque_rounded, color: AppColors.textOnPrimary, size: 14),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // ── Calibration hint ────────────────────────────────
            const Padding(
              padding: EdgeInsets.fromLTRB(AppSpacing.xxl, 0, AppSpacing.xxl, AppSpacing.xxl),
              child: Text(
                'Goyangkan perangkat membentuk angka 8 untuk kalibrasi.',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardinalLabel extends StatelessWidget {
  final String label;
  final Offset offset;
  const _CardinalLabel({required this.label, required this.offset});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: offset,
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _CompassTicksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;
    final paint = Paint()
      ..color = AppColors.divider
      ..strokeWidth = 1;

    for (int i = 0; i < 72; i++) {
      final angle = i * 5 * math.pi / 180;
      final isMajor = i % 9 == 0;
      final tickLen = isMajor ? 12.0 : 6.0;
      paint.color = isMajor ? AppColors.textMuted : AppColors.divider;
      paint.strokeWidth = isMajor ? 2 : 1;
      final start = Offset(center.dx + (radius - tickLen) * math.sin(angle), center.dy - (radius - tickLen) * math.cos(angle));
      final end = Offset(center.dx + radius * math.sin(angle), center.dy - radius * math.cos(angle));
      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
// Sensor Unavailable
// ─────────────────────────────────────────────────────────────────────────────
class QiblaSensorUnavailableScreen extends StatelessWidget {
  const QiblaSensorUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Text('Arah Qibla', style: AppTextStyles.headline3),
                ],
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: const Icon(Icons.explore_off_rounded, color: AppColors.textMuted, size: 48),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    const Text('Sensor Kompas Tidak Tersedia', style: AppTextStyles.headline2, textAlign: TextAlign.center),
                    const SizedBox(height: AppSpacing.md),
                    const Text(
                      'Sensor kompas tidak tersedia di perangkat Anda.\nSilakan gunakan peta manual untuk menentukan arah kiblat.',
                      style: AppTextStyles.subtitle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Location Disabled
// ─────────────────────────────────────────────────────────────────────────────
class QiblaLocationDisabledScreen extends StatelessWidget {
  final bool isPermanent;
  const QiblaLocationDisabledScreen({super.key, this.isPermanent = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  const Text('Arah Kiblat', style: AppTextStyles.headline3),
                ],
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: const Icon(Icons.location_off_rounded, color: AppColors.textMuted, size: 48),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    const Text('Lokasi Tidak Aktif', style: AppTextStyles.headline2, textAlign: TextAlign.center),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      isPermanent
                          ? 'Akses lokasi ditolak permanen. Buka pengaturan untuk mengaktifkan.'
                          : 'Aktifkan layanan lokasi untuk menentukan arah kiblat yang akurat.',
                      style: AppTextStyles.subtitle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xxxl),
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        onTap: () async {
                          if (isPermanent) {
                            await Geolocator.openAppSettings();
                          } else {
                            await Geolocator.openLocationSettings();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Text(
                            isPermanent ? 'Buka Pengaturan Aplikasi' : 'Aktifkan Lokasi',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textOnPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
