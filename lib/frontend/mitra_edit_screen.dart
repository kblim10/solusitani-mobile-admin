import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MitraEditScreen extends StatefulWidget {
  final String name;
  final String leader;
  final String address;
  final String phone;
  final String email;
  final String web;
  final String desc;
  final String? imagePath;

  const MitraEditScreen({
    super.key,
    required this.name,
    required this.leader,
    required this.address,
    required this.phone,
    required this.email,
    required this.web,
    required this.desc,
    this.imagePath,
  });

  @override
  State<MitraEditScreen> createState() => _MitraEditScreenState();
}

class _MitraEditScreenState extends State<MitraEditScreen> {
  // Controllers
  late TextEditingController _nameController;
  late TextEditingController _leaderController;
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _webController;
  late TextEditingController _descController;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    // Isi data awal
    _nameController = TextEditingController(text: widget.name);
    _leaderController = TextEditingController(text: widget.leader);
    _addressController = TextEditingController(text: widget.address);
    _phoneController = TextEditingController(text: widget.phone);
    _emailController = TextEditingController(text: widget.email);
    _webController = TextEditingController(text: widget.web);
    _descController = TextEditingController(text: widget.desc);
    
    if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      _selectedImage = File(widget.imagePath!);
    }
  }

  // Fungsi Ambil Gambar
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  // FUNGSI SIMPAN PERMANEN
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('mitra_name', _nameController.text);
    await prefs.setString('mitra_leader', _leaderController.text);
    await prefs.setString('mitra_address', _addressController.text);
    await prefs.setString('mitra_phone', _phoneController.text);
    await prefs.setString('mitra_email', _emailController.text);
    await prefs.setString('mitra_web', _webController.text);
    await prefs.setString('mitra_desc', _descController.text);
    
    if (_selectedImage != null) {
      await prefs.setString('mitra_image', _selectedImage!.path);
    }

    if (mounted) {
      Navigator.pop(context, true); // Kembali dengan sinyal "Sukses Update"
    }
  }

  // FUNGSI HAPUS DATA (Reset ke Default)
  Future<void> _deleteData() async {
    final prefs = await SharedPreferences.getInstance();
    // Menghapus semua key terkait mitra
    await prefs.remove('mitra_name');
    await prefs.remove('mitra_leader');
    await prefs.remove('mitra_address');
    await prefs.remove('mitra_phone');
    await prefs.remove('mitra_email');
    await prefs.remove('mitra_web');
    await prefs.remove('mitra_desc');
    await prefs.remove('mitra_image');

    if (mounted) {
      Navigator.pop(context, true); // Kembali dengan sinyal update
    }
  }

  // Dialog Konfirmasi Hapus
  void _showDeleteConfirm() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber_rounded, size: 50, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                "Hapus Perusahaan?", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
              ),
              const SizedBox(height: 8),
              const Text(
                "Tindakan ini tidak dapat diurungkan.", 
                textAlign: TextAlign.center, 
                style: TextStyle(color: Colors.grey)
              ),
              const SizedBox(height: 24),
              
              // --- PERUBAHAN: SUSUNAN VERTIKAL (KE BAWAH) ---
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _deleteData(); // Jalankan Hapus
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Merah Terang
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                  child: const Text("Ya, Hapus", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    elevation: 0,
                  ),
                  child: const Text("Batal", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Edit Perusahaan", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // FOTO PROFIL MITRA
            GestureDetector(
              onTap: _pickImage,
              child: Stack(
                children: [
                  Container(
                    height: 100, width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[200],
                      image: _selectedImage != null 
                        ? DecorationImage(image: FileImage(_selectedImage!), fit: BoxFit.cover)
                        : null,
                    ),
                    child: _selectedImage == null 
                      ? const Icon(Icons.person, size: 50, color: Colors.grey)
                      : null,
                  ),
                  Positioned(
                    bottom: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.edit, size: 16, color: Colors.black),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            // FORM INPUTS
            _buildInputGroup("Nama Pemimpin Mitra", _leaderController),
            _buildInputGroup("Nama Mitra", _nameController),
            _buildInputGroup("Deskripsi Mitra", _descController, maxLines: 3),
            _buildInputGroup("Alamat", _addressController),
            _buildInputGroup("Nomor Telepon", _phoneController, isNumber: true),
            _buildInputGroup("Email", _emailController),
            _buildInputGroup("Website", _webController),

            const SizedBox(height: 30),

            // TOMBOL SIMPAN (WARNA TERANG)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006400), // Hijau Gelap Terang
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("Simpan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),

            // TOMBOL HAPUS (WARNA TERANG)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _showDeleteConfirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Merah Terang
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("Hapus", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputGroup(String label, TextEditingController controller, {int maxLines = 1, bool isNumber = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: isNumber ? TextInputType.phone : TextInputType.text,
          decoration: InputDecoration(
            hintText: "Masukkan $label",
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Colors.grey)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Colors.grey)),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}