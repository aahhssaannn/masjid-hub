import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/screens/login_screen.dart';
import 'package:masjid_hub/screens/register_screen.dart';
import 'package:masjid_hub/screens/waiting_verification_screen.dart';
import 'package:masjid_hub/screens/main_navigation_screen.dart';
import 'package:masjid_hub/screens/search_screen.dart';
import 'package:masjid_hub/screens/qibla_fullscreen_screen.dart';
import 'package:masjid_hub/screens/pilih_masjid_screen.dart';
import 'package:masjid_hub/screens/detail_dana_masjid_screen.dart';
import 'package:masjid_hub/screens/detail_aktivitas_dana_screen.dart';
import 'package:masjid_hub/screens/jadwal_sholat_screen.dart';
import 'package:masjid_hub/screens/app_version_screen.dart';
import 'package:masjid_hub/screens/privacy_policy_screen.dart';
import 'package:masjid_hub/screens/terms_conditions_screen.dart';
import 'package:masjid_hub/screens/root_screen.dart';
import 'package:masjid_hub/screens/daftar_program_donasi_screen.dart';
import 'package:masjid_hub/screens/detail_program_donasi_screen.dart';
import 'package:masjid_hub/screens/konfirmasi_donasi_screen.dart';
import 'package:masjid_hub/screens/transaksi_berhasil_screen.dart';
import 'package:masjid_hub/screens/transaksi_gagal_screen.dart';
import 'package:masjid_hub/screens/quran_list_screen.dart';
import 'package:masjid_hub/screens/quran_detail_screen.dart';
import 'package:masjid_hub/screens/hadits_list_screen.dart';
import 'package:masjid_hub/screens/hadits_detail_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_main_navigation_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_dashboard_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_program_list_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_laporan_list_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_laporan_detail_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_settings_screen.dart';
import 'package:masjid_hub/screens/takmir/tambah_program_screen.dart';
import 'package:masjid_hub/screens/takmir/tambah_laporan_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_success_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_info_profil_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_detail_donasi_program_screen.dart';
import 'package:masjid_hub/screens/admin/admin_main_navigation_screen.dart';
import 'package:masjid_hub/screens/admin/admin_dashboard_screen.dart';
import 'package:masjid_hub/screens/admin/verifikasi_masjid_screen.dart';
import 'package:masjid_hub/screens/admin/approval_program_screen.dart';
import 'package:masjid_hub/screens/admin/approval_laporan_screen.dart';
import 'package:masjid_hub/screens/admin/approval_laporan_detail_screen.dart';
import 'package:masjid_hub/screens/admin/kelola_pengguna_screen.dart';
import 'package:masjid_hub/screens/admin/detail_legalitas_screen.dart';
import 'package:masjid_hub/screens/admin/admin_settings_screen.dart';
import 'package:masjid_hub/screens/admin/audit_log_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://qckihusvwksiimvhrioi.supabase.co',
    anonKey: 'sb_publishable_7lK_TB_fqxJ6dKz0NlJSZA_kzrcWNpt',
  );

  runApp(const MasjidHubApp());
}

class MasjidHubApp extends StatelessWidget {
  const MasjidHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if user is logged in
    
    return MaterialApp(
      title: 'MasjidHub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: AppRoutes.root,
      routes: {
        AppRoutes.login:               (_) => const LoginScreen(),
        AppRoutes.register:            (_) => const RegisterScreen(),
        AppRoutes.waitingVerification: (_) => const WaitingVerificationScreen(),
        AppRoutes.main:                (_) => const MainNavigationScreen(),
        AppRoutes.search:              (_) => const SearchScreen(),
        AppRoutes.qiblaFullscreen:     (_) => const QiblaFullscreenScreen(),
        AppRoutes.pilihMasjid:         (_) => const PilihMasjidScreen(),
        AppRoutes.detailDana:          (_) => const DetailDanaMasjidScreen(),
        AppRoutes.detailAktivitas:     (_) => const DetailAktivitasDanaScreen(),
        AppRoutes.jadwalSholat:        (_) => const JadwalSholatScreen(),
        AppRoutes.appVersion:          (_) => const AppVersionScreen(),
        AppRoutes.privacyPolicy:       (_) => const PrivacyPolicyScreen(),
        AppRoutes.termsConditions:     (_) => const TermsConditionsScreen(),
        AppRoutes.root:                (_) => const RootScreen(),
        AppRoutes.daftarProgramDonasi: (_) => const DaftarProgramDonasiScreen(),
        AppRoutes.detailProgramDonasi: (_) => const DetailProgramDonasiScreen(),
        AppRoutes.konfirmasiDonasi:    (_) => const KonfirmasiDonasiScreen(),
        AppRoutes.transaksiBerhasil:   (_) => const TransaksiBerhasilScreen(),
        AppRoutes.transaksiGagal:      (_) => const TransaksiGagalScreen(),
        AppRoutes.quranList:           (_) => const QuranListScreen(),
        AppRoutes.quranDetail:         (_) => const QuranDetailScreen(),
        AppRoutes.haditsList:          (_) => const HaditsListScreen(),
        AppRoutes.haditsDetail:         (_) => const HaditsDetailScreen(),
        
        // Takmir Screens
        AppRoutes.takmirMain:            (_) => const TakmirMainNavigationScreen(),
        AppRoutes.takmirDashboard:       (_) => const TakmirDashboardScreen(),
        AppRoutes.takmirProgramList:    (_) => const TakmirProgramListScreen(),
        AppRoutes.takmirLaporanList:    (_) => const TakmirLaporanListScreen(),
        AppRoutes.takmirLaporanDetail:  (_) => const TakmirLaporanDetailScreen(),
        AppRoutes.takmirSettings:       (_) => const TakmirSettingsScreen(),
        AppRoutes.takmirTambahProgram:  (_) => const TambahProgramScreen(),
        AppRoutes.takmirTambahLaporan:  (_) => const TambahLaporanScreen(),
        AppRoutes.takmirProgramSukses:  (_) => const TakmirSuccessScreen(
          title: 'Program Berhasil Dibuat', 
          message: 'Program Anda telah berhasil dipublikasikan dan dapat dilihat oleh jamaah.',
        ),
        AppRoutes.takmirLaporanSukses:  (_) => const TakmirSuccessScreen(
          title: 'Laporan Berhasil Disimpan', 
          message: 'Laporan realisasi penggunaan dana telah berhasil diunggah ke sistem.',
        ),
        AppRoutes.takmirInfoProfil:     (_) => const TakmirInfoProfilScreen(),
        AppRoutes.takmirDetailDonasi:   (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return TakmirDetailDonasiProgramScreen(program: args);
        },
        
        // Admin Screens
        AppRoutes.adminMain:            (_) => const AdminMainNavigationScreen(),
        AppRoutes.adminDashboard:       (_) => const AdminDashboardScreen(),
        AppRoutes.adminVerifikasiMasjid:(_) => const VerifikasiMasjidScreen(),
        AppRoutes.adminApprovalProgram: (_) => const ApprovalProgramScreen(),
        AppRoutes.adminApprovalLaporan: (_) => const ApprovalLaporanScreen(),
        AppRoutes.adminApprovalLaporanDetail: (_) => const ApprovalLaporanDetailScreen(),
        AppRoutes.adminKelolaPengguna:  (_) => const KelolaPenggunaScreen(),
        AppRoutes.adminDetailLegalitas: (_) => const DetailLegalitasScreen(),
        AppRoutes.adminSettings:        (_) => const AdminSettingsScreen(),
        AppRoutes.adminAuditLog:        (_) => const AuditLogScreen(),
      },
    );
  }
}

class AppRoutes {
  static const String login               = '/';
  static const String register            = '/register';
  static const String waitingVerification = '/waiting-verification';
  static const String main                = '/main';
  static const String search              = '/search';
  static const String qiblaFullscreen     = '/qibla-fullscreen';
  static const String pilihMasjid         = '/pilih-masjid';
  static const String detailDana          = '/detail-dana';
  static const String detailAktivitas     = '/detail-aktivitas';
  static const String jadwalSholat        = '/jadwal-sholat';
  static const String appVersion          = '/app-version';
  static const String privacyPolicy       = '/privacy-policy';
  static const String termsConditions     = '/terms-conditions';
  static const String root                = '/root';
  static const String daftarProgramDonasi = '/daftar-program-donasi';
  static const String detailProgramDonasi = '/detail-program-donasi';
  static const String konfirmasiDonasi    = '/konfirmasi-donasi';
  static const String transaksiBerhasil   = '/transaksi-berhasil';
  static const String transaksiGagal      = '/transaksi-gagal';
  static const String quranList           = '/quran-list';
  static const String quranDetail         = '/quran-detail';
  static const String haditsList          = '/hadits-list';
  static const String haditsDetail         = '/hadits-detail';
  
  // Takmir Routes
  static const String takmirMain            = '/takmir-main';
  static const String takmirDashboard       = '/takmir-dashboard';
  static const String takmirProgramList      = '/takmir-program-list';
  static const String takmirLaporanList      = '/takmir-laporan-list';
  static const String takmirLaporanDetail    = '/takmir-laporan-detail';
  static const String takmirSettings         = '/takmir-settings';
  static const String takmirTambahProgram  = '/takmir-tambah-program';
  static const String takmirTambahLaporan  = '/takmir-tambah-laporan';
  static const String takmirProgramSukses  = '/takmir-program-sukses';
  static const String takmirLaporanSukses  = '/takmir-laporan-sukses';
  static const String takmirInfoProfil     = '/takmir-info-profil';
  static const String takmirDetailDonasi   = '/takmir-detail-donasi';

  // Admin Routes
  static const String adminMain            = '/admin-main';
  static const String adminDashboard       = '/admin-dashboard';
  static const String adminVerifikasiMasjid = '/admin-verifikasi-masjid';
  static const String adminApprovalProgram  = '/admin-approval-program';
  static const String adminApprovalLaporan  = '/admin-approval-laporan';
  static const String adminApprovalLaporanDetail = '/admin-approval-laporan-detail';
  static const String adminKelolaPengguna   = '/admin-kelola-pengguna';
  static const String adminDetailLegalitas  = '/admin-detail-legalitas';
  static const String adminSettings         = '/admin-settings';
  static const String adminAuditLog         = '/admin-audit-log';
}
