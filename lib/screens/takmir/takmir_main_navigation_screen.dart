import 'package:flutter/material.dart';
import 'package:masjid_hub/core/theme/app_theme.dart';
import 'package:masjid_hub/screens/takmir/takmir_dashboard_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_program_list_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_laporan_list_screen.dart';
import 'package:masjid_hub/screens/takmir/takmir_settings_screen.dart';

class TakmirMainNavigationScreen extends StatefulWidget {
  const TakmirMainNavigationScreen({super.key});

  @override
  State<TakmirMainNavigationScreen> createState() => _TakmirMainNavigationScreenState();
}

class _TakmirMainNavigationScreenState extends State<TakmirMainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    TakmirDashboardScreen(),
    TakmirProgramListScreen(),
    TakmirLaporanListScreen(),
    TakmirSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.navBar,
          border: Border(
            top: BorderSide(color: AppColors.navBarBorder, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: AppColors.navBar,
          selectedItemColor: AppColors.navActive,
          unselectedItemColor: AppColors.navInactive,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.campaign_rounded),
              label: 'Program',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_rounded),
              label: 'Laporan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded),
              label: 'Pengaturan',
            ),
          ],
        ),
      ),
    );
  }
}
