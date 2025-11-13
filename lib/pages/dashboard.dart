import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uts_pemob/pages/biodata_page.dart';
import 'package:uts_pemob/pages/kontak_page.dart';
import 'package:uts_pemob/pages/kalkulator_page.dart';
import 'package:uts_pemob/pages/cuaca_page.dart';
import 'package:uts_pemob/pages/berita_page.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const BiodataPage(),
    const KontakPage(),
    const KalkulatorPage(),
    const CuacaPage(),
    const BeritaPage(),
  ];

  final List<String> _pageTitles = [
    'Biodata',
    'Kontak',
    'Kalkulator',
    'Cuaca',
    'Berita',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          _buildNavItem(Icons.person_outline, Icons.person, 'Biodata', 0),
          _buildNavItem(Icons.contacts_outlined, Icons.contacts, 'Kontak', 1),
          _buildNavItem(Icons.calculate_outlined, Icons.calculate, 'Kalkulator', 2),
          _buildNavItem(Icons.cloud_outlined, Icons.cloud, 'Cuaca', 3),
          _buildNavItem(Icons.article_outlined, Icons.article, 'Berita', 4),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purple.shade300,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.poppins(),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData unselectedIcon, IconData selectedIcon, String label, int index) {
    return BottomNavigationBarItem(
      icon: Icon(_selectedIndex == index ? selectedIcon : unselectedIcon),
      label: label,
    );
  }
}
