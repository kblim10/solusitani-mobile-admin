import 'package:flutter/material.dart';
import 'home_screen.dart';    // Import Halaman Beranda
import 'resi_screen.dart';    // Import Halaman Resi
import 'profile_screen.dart'; // Import Halaman Profile

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Daftar Halaman yang saling terhubung
  final List<Widget> _pages = [
    const HomeScreen(),    // Index 0: Tampilan Beranda (Header Hijau, Stats)
    const ResiScreen(),    // Index 1: Tampilan Daftar Resi
    const ProfileScreen(), // Index 2: Tampilan Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      
      // BODY AKAN BERUBAH SESUAI PILIHAN DI NAVBAR
      body: _pages[_selectedIndex],
      
      // CUSTOM NAVBAR (KAPSUL)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home_filled, "Beranda"),
              _buildNavItem(1, Icons.receipt_long, "Resi"),
              _buildNavItem(2, Icons.person_outline, "Profile"),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Item Navbar Kapsul
  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 8, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E9) : Colors.transparent, // Hijau muda background
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF006400) : Colors.grey, // Hijau tua jika aktif
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF006400),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}