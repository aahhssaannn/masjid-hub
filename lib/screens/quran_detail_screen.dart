
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/core/constants/app_spacing.dart';
import 'package:masjid_hub/models/quran_model.dart';
import 'package:masjid_hub/services/api_service.dart';

class QuranDetailScreen extends StatefulWidget {
  const QuranDetailScreen({super.key});

  @override
  State<QuranDetailScreen> createState() => _QuranDetailScreenState();
}

class _QuranDetailScreenState extends State<QuranDetailScreen> {
  final ApiService _apiService = ApiService();
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  bool _isTafsirMode = false;
  String _selectedQari = 'Misyari-Rasyid-Al-Afasi';
  int? _currentlyPlayingAyat;
  bool _isFullPlaying = false;

  final List<String> _qaris = [
    'Abdullah-Al-Juhany',
    'Abdul-Muhsin-Al-Qasim',
    'Abdurrahman-as-Sudais',
    'Ibrahim-Al-Dossari',
    'Misyari-Rasyid-Al-Afasi',
    'Yasser-Al-Dosari',
  ];

  @override
  void initState() {
    super.initState();
    // Enable audio session for web if needed
    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        _currentlyPlayingAyat = null;
        _isFullPlaying = false;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.stop();
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatThreeDigits(int n) => n.toString().padLeft(3, '0');

  Future<void> _playAyat(int surahNomor, int ayatNomor) async {
    final url = '${ApiService.baseUrl}/audio-partial/$_selectedQari/${_formatThreeDigits(surahNomor)}${_formatThreeDigits(ayatNomor)}.mp3';
    try {
      if (_currentlyPlayingAyat == ayatNomor) {
        await _audioPlayer.stop();
        setState(() => _currentlyPlayingAyat = null);
      } else {
        await _audioPlayer.stop();
        await _audioPlayer.play(UrlSource(url));
        setState(() {
          _currentlyPlayingAyat = ayatNomor;
          _isFullPlaying = false;
        });
      }
    } catch (e) {
      debugPrint('Audio error: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal memutar audio: $e')));
    }
  }

  Future<void> _playFullSurah(int surahNomor) async {
    final url = '${ApiService.baseUrl}/audio-full/$_selectedQari/${_formatThreeDigits(surahNomor)}.mp3';
    try {
      if (_isFullPlaying) {
        await _audioPlayer.stop();
        setState(() => _isFullPlaying = false);
      } else {
        await _audioPlayer.stop();
        await _audioPlayer.play(UrlSource(url));
        setState(() {
          _isFullPlaying = true;
          _currentlyPlayingAyat = null;
        });
      }
    } catch (e) {
      debugPrint('Audio error: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal memutar audio: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final surah = ModalRoute.of(context)!.settings.arguments as Surah;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: FutureBuilder<SurahDetail>(
        future: _apiService.getSurahDetail(surah.nomor),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          }
          if (snapshot.hasError) {
            return _buildError(snapshot.error.toString(), surah);
          }

          final detail = snapshot.data!;
          return CustomScrollView(
            slivers: [
              _buildSliverAppBar(detail),
              _buildTafsirToggle(),
              if (_isTafsirMode)
                _buildTafsirContent(detail)
              else
                _buildAyatList(detail),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSliverAppBar(SurahDetail detail) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      centerTitle: true,
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        _buildQariButton(),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          alignment: Alignment.center,
          children: [
            // Background Pattern or Design
             Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.1),
                      AppColors.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 100, left: 24, right: 24, bottom: 24),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Decorative Mosque Icon in background
                  Positioned(
                    right: -20,
                    bottom: -20,
                    child: Icon(
                      Icons.mosque_rounded,
                      size: 150,
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        detail.namaLatin,
                        style: AppTextStyles.headline1.copyWith(
                          color: Colors.black, 
                          fontWeight: FontWeight.w800,
                          fontSize: 32,
                        )
                      ),
                      Text(
                        detail.arti, 
                        style: AppTextStyles.subtitle.copyWith(
                          color: Colors.black.withValues(alpha: 0.7),
                          fontWeight: FontWeight.w600
                        )
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${detail.tempatTurun.toUpperCase()} • ${detail.jumlahAyat} AYAT',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextButton.icon(
                        onPressed: () => _playFullSurah(detail.nomor),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        icon: Icon(_isFullPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded),
                        label: Text(_isFullPlaying ? 'Stop Murottal' : 'Putar Murottal', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQariButton() {
    return IconButton(
      icon: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: const Icon(Icons.mic_none_rounded, color: AppColors.primary, size: 20),
      ),
      onPressed: () => _showQariPicker(),
    );
  }

  void _showQariPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textMuted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Pilih Qari', style: AppTextStyles.headline3),
              const SizedBox(height: 16),
              ..._qaris.map((q) => ListTile(
                onTap: () {
                  setState(() {
                    _selectedQari = q;
                    if (_isFullPlaying || _currentlyPlayingAyat != null) {
                       _audioPlayer.stop();
                       _isFullPlaying = false;
                       _currentlyPlayingAyat = null;
                    }
                  });
                  Navigator.pop(context);
                },
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _selectedQari == q ? AppColors.primary.withValues(alpha: 0.1) : AppColors.surfaceVariant,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.record_voice_over_rounded, 
                    color: _selectedQari == q ? AppColors.primary : AppColors.textMuted,
                    size: 20
                  ),
                ),
                title: Text(
                  q.replaceAll('-', ' '),
                  style: TextStyle(
                    color: _selectedQari == q ? AppColors.primary : AppColors.textPrimary,
                    fontWeight: _selectedQari == q ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                trailing: _selectedQari == q ? const Icon(Icons.check_circle_rounded, color: AppColors.primary) : null,
              )),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTafsirToggle() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: AppSpacing.lg),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isTafsirMode = false),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: !_isTafsirMode ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text('Ayat', 
                      style: TextStyle(
                        color: !_isTafsirMode ? Colors.black : AppColors.textMuted,
                        fontWeight: FontWeight.bold
                      )),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isTafsirMode = true),
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: _isTafsirMode ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text('Tafsir', 
                      style: TextStyle(
                        color: _isTafsirMode ? Colors.black : AppColors.textMuted,
                        fontWeight: FontWeight.bold
                      )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAyatList(SurahDetail detail) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final ayat = detail.ayat[index];
          bool isPlaying = _currentlyPlayingAyat == ayat.nomor;

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: 8),
            decoration: BoxDecoration(
              color: isPlaying ? AppColors.primary.withValues(alpha: 0.05) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isPlaying ? AppColors.primary.withValues(alpha: 0.3) : Colors.transparent,
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isPlaying ? AppColors.primary : AppColors.surfaceVariant,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          ayat.nomor.toString(), 
                          style: TextStyle(
                            color: isPlaying ? Colors.black : AppColors.primary, 
                            fontSize: 12, 
                            fontWeight: FontWeight.bold
                          )
                        )
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            isPlaying ? Icons.stop_circle_rounded : Icons.play_circle_filled_rounded,
                            color: AppColors.primary,
                            size: 32,
                          ),
                          onPressed: () => _playAyat(detail.nomor, ayat.nomor),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  ayat.ar,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.arabic.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  ayat.tr, 
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primary, 
                    fontStyle: FontStyle.italic,
                    fontSize: 13,
                  )
                ),
                const SizedBox(height: 12),
                Text(
                  ayat.idn, 
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.6,
                    fontSize: 15,
                  )
                ),
              ],
            ),
          );
        },
        childCount: detail.ayat.length,
      ),
    );
  }

  Widget _buildTafsirContent(SurahDetail detail) {
    return SliverToBoxAdapter(
      child: FutureBuilder<Map<String, dynamic>>(
        future: _apiService.getTafsir(detail.nomor),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
            );
          }
          if (snapshot.hasError) return Padding(padding: const EdgeInsets.all(20), child: Text('Gagal memuat tafsir: ${snapshot.error}'));

          final tafsirList = snapshot.data!['tafsir'] as List;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 const SizedBox(height: 10),
                 ...tafsirList.map((t) => Container(
                   margin: const EdgeInsets.only(bottom: 24),
                   padding: const EdgeInsets.all(20),
                   decoration: BoxDecoration(
                     color: AppColors.surfaceVariant,
                     borderRadius: BorderRadius.circular(16),
                     border: Border.all(color: AppColors.cardBorder),
                   ),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                              child: Center(child: Text(t['ayat'].toString(), style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold))),
                            ),
                            const SizedBox(width: 12),
                            const Text('Tafsir Ayat', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                         ],
                       ),
                       const SizedBox(height: 16),
                       Text(t['teks'], style: AppTextStyles.body.copyWith(height: 1.7, fontSize: 15)),
                     ],
                   ),
                 )),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildError(String error, Surah surah) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline_rounded, size: 64, color: AppColors.error),
            const SizedBox(height: 20),
            Text(error, textAlign: TextAlign.center, style: AppTextStyles.subtitle),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() {}),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              child: const Text('Coba Lagi', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
