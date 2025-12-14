import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart'; // Pastikan import login_screen sesuai nama file Anda
import 'edit_profile_screen.dart'; // Pastikan import edit_profile_screen sesuai nama file Anda

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Variabel Data User
  String _name = "Admin.user1234";
  String _email = "user1234@gmail.com";
  String _password = "123456"; // Default password
  File? _profileImage;

  @override
  void initState() {
    super.initState();
    _loadUserData(); // Load data saat layar dibuka
  }

  // 1. LOAD DATA DARI MEMORI HP
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('user_name') ?? "Admin.user1234";
      _email = prefs.getString('user_email') ?? "user1234@gmail.com";
      _password = prefs.getString('user_password') ?? "123456"; 
      
      String? imagePath = prefs.getString('user_image_path');
      if (imagePath != null && imagePath.isNotEmpty) {
        _profileImage = File(imagePath);
      }
    });
  }

  // 2. SIMPAN DATA KE MEMORI HP
  Future<void> _saveUserData(String name, String email, String password, File? image) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Simpan ke SharedPreferences
    await prefs.setString('user_name', name);
    await prefs.setString('user_email', email);
    await prefs.setString('user_password', password); 
    
    if (image != null) {
      await prefs.setString('user_image_path', image.path);
    }
    
    // Update tampilan layar saat ini
    setState(() {
      _name = name;
      _email = email;
      _password = password;
      _profileImage = image;
    });
  }

  // Navigasi ke Edit Profile
  Future<void> _navigateToEditProfile() async {
    // Pindah ke layar Edit dan tunggu hasil baliknya (result)
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          currentName: _name,
          currentEmail: _email,
          currentPassword: _password, // Kirim password saat ini
          currentImage: _profileImage,
        ),
      ),
    );

    // JIKA TOMBOL 'SIMPAN' DITEKAN DI EDIT PROFILE
    if (result != null && result is Map) {
      // Simpan data baru (termasuk password baru) ke memori
      await _saveUserData(
        result['name'], 
        result['email'], 
        result['password'], // Ambil password baru
        result['image']
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profil & Password berhasil diperbarui!"), backgroundColor: Colors.green),
        );
      }
    }
  }

  // --- BAGIAN YANG DIPERBAIKI (Logout Dialog Atas-Bawah) ---
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Agar tinggi dialog menyesuaikan isi
              children: [
                const Text(
                  "Apakah anda yakin ingin keluar dari Akun ini?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                ),
                const SizedBox(height: 24),
                
                // TOMBOL 1: IYA, KELUAR (MERAH - DI ATAS)
                SizedBox(
                  width: double.infinity, // Agar tombol selebar dialog
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      // Logout: Kembali ke LoginScreen & Hapus history navigasi
                      Navigator.pushAndRemoveUntil(
                        context, 
                        MaterialPageRoute(builder: (context) => const LoginScreen()), 
                        (route) => false
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD32F2F), // Merah
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    child: const Text("Iya, Keluar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),

                const SizedBox(height: 12), // Jarak antar tombol

                // TOMBOL 2: BATAL (ABU-ABU - DI BAWAH)
                SizedBox(
                  width: double.infinity, // Agar tombol selebar dialog
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300], // Abu-abu
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    ),
                    child: const Text("Batal", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView( 
        child: Column(
          children: [
            // HEADER HIJAU & AVATAR
            Stack(
              clipBehavior: Clip.none, 
              alignment: Alignment.center,
              children: [
                Container(
                  height: 240, 
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF006400),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: const SafeArea(
                    child: Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        "Profile",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -60, 
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)]
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                          child: _profileImage == null ? const Icon(Icons.person, size: 50, color: Colors.grey) : null,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(_name, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(_email, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80), // Jarak kompensasi avatar

            // LIST MENU
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildMenuItem(
                    icon: Icons.person_outline,
                    text: "Edit Profile & Password",
                    onTap: _navigateToEditProfile, 
                  ),
                  
                  const SizedBox(height: 20),

                  InkWell(
                    onTap: _showLogoutDialog, 
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.red.withOpacity(0.5)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.logout, color: Colors.red),
                          SizedBox(width: 16),
                          Text("Keluar Akun", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30), 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({required IconData icon, required String text, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: const Color(0xFF006400)),
        ),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ),
    );
  }
}