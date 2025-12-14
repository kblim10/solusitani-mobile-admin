import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mitra_edit_screen.dart'; // Import Edit Screen

class MitraDetailScreen extends StatefulWidget {
  const MitraDetailScreen({super.key});

  @override
  State<MitraDetailScreen> createState() => _MitraDetailScreenState();
}

class _MitraDetailScreenState extends State<MitraDetailScreen> {
  // DATA DEFAULT (Jika belum ada yang disimpan)
  String _name = "PT Bahagia Alam Sejati";
  String _desc = "perusahaan agribisnis berbadan hukum di Bandar Lampung yang memproduksi benih, pupuk, dan pestisida.";
  String _leader = "Sobhita Vimala Purnakirti";
  String _address = "Jl. Pubian VI No.163, Kel. Susunan Baru, Kec. Tanjung Karang Barat, Kota Bandar Lampung.";
  String _phone = "0821-7374-0606";
  String _email = "pt.bahagiaalamsejati@gmail.com";
  String _web = "www.dynamicgogo.id";
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _loadData(); // Load data saat halaman dibuka
  }

  // Load Data dari SharedPreferences
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('mitra_name') ?? "PT Bahagia Alam Sejati";
      _desc = prefs.getString('mitra_desc') ?? "perusahaan agribisnis berbadan hukum...";
      _leader = prefs.getString('mitra_leader') ?? "Sobhita Vimala Purnakirti";
      _address = prefs.getString('mitra_address') ?? "Jl. Pubian VI No.163...";
      _phone = prefs.getString('mitra_phone') ?? "0821-7374-0606";
      _email = prefs.getString('mitra_email') ?? "pt.bahagiaalamsejati@gmail.com";
      _web = prefs.getString('mitra_web') ?? "www.dynamicgogo.id";
      _imagePath = prefs.getString('mitra_image');
    });
  }

  // Navigasi ke Edit
  Future<void> _navigateToEdit() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MitraEditScreen(
          name: _name,
          desc: _desc,
          leader: _leader,
          address: _address,
          phone: _phone,
          email: _email,
          web: _web,
          imagePath: _imagePath,
        ),
      ),
    );

    // Jika kembali dengan hasil 'true', refresh data
    if (result == true) {
      _loadData();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Data Mitra Diperbarui!"), backgroundColor: Colors.green));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text("Informasi Mitra", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // 1. LOGO MITRA (Bisa berubah)
            Container(
              height: 120, width: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF81C784), Color(0xFF80DEEA)],
                ),
                image: _imagePath != null 
                  ? DecorationImage(image: FileImage(File(_imagePath!)), fit: BoxFit.cover)
                  : null,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: _imagePath == null 
                ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.grass, size: 40, color: Color(0xFF006400)),
                      Text("PT BAS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF006400)))
                    ],
                  )
                : null,
            ),
            const SizedBox(height: 24),

            // 2. JUDUL & DESKRIPSI
            Text(_name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 12),
            Text(_desc, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.grey[600], height: 1.5)),

            const SizedBox(height: 30),

            // 3. DAFTAR INFO
            _buildInfoCard(icon: Icons.person_outline, label: "Pemimpin Mitra", value: _leader),
            _buildInfoCard(icon: Icons.location_on_outlined, label: "Alamat Mitra", value: _address),
            _buildInfoCard(icon: Icons.contacts_outlined, label: "Kontak", value: _phone),
            _buildInfoCard(icon: Icons.email_outlined, label: "Email", value: _email, isLink: true),
            _buildInfoCard(icon: Icons.language, label: "Website", value: _web, isLink: true),

            const SizedBox(height: 30),

            // 4. TOMBOL EDIT (Hanya Tombol Edit, Hapus pindah ke dalam)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _navigateToEdit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006400),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("Edit Data Mitra", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String label, required String value, bool isLink = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40, width: 40,
            decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFF006400), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
                const SizedBox(height: 4),
                Text(value, style: TextStyle(fontSize: 13, color: isLink ? Colors.blue : Colors.grey[700])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}