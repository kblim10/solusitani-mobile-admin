import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  final String currentName;
  final String currentEmail;
  final String currentPassword; // Tambahan: Terima password saat ini
  final File? currentImage;

  const EditProfileScreen({
    super.key,
    required this.currentName,
    required this.currentEmail,
    required this.currentPassword, 
    this.currentImage,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  
  // Controller Password
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  
  // Untuk menyembunyikan/menampilkan password (Mata)
  bool _obscureOldPass = true;
  bool _obscureNewPass = true;

  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _emailController = TextEditingController(text: widget.currentEmail);
    _selectedImage = widget.currentImage;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  void _showImageSourcePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 180,
          child: Column(
            children: [
              const Text(
                "Pilih Foto Profil",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildPickerOption(
                    icon: Icons.camera_alt,
                    label: "Kamera",
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.camera);
                    },
                  ),
                  _buildPickerOption(
                    icon: Icons.photo_library,
                    label: "Galeri",
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPickerOption({required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: const Color(0xFF006400)),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER & FOTO (Sama seperti sebelumnya)
            SizedBox(
              height: 230, 
              child: Stack(
                children: [
                  Positioned(
                    top: 0, left: 0, right: 0, height: 180,
                    child: Container(
                      padding: const EdgeInsets.only(top: 20, left: 10),
                      decoration: const BoxDecoration(
                        color: Color(0xFF006400),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: SafeArea(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back, color: Colors.white),
                                onPressed: () => Navigator.pop(context),
                              ),
                              const Text("Edit Profile", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => _showImageSourcePicker(context),
                        child: Stack(
                          children: [
                            Container(
                              height: 100, width: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 4),
                                color: Colors.grey[200],
                                image: _selectedImage != null 
                                  ? DecorationImage(image: FileImage(_selectedImage!), fit: BoxFit.cover)
                                  : null,
                              ),
                              child: _selectedImage == null ? const Icon(Icons.person, size: 50, color: Colors.grey) : null,
                            ),
                            Positioned(
                              bottom: 0, right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Colors.white, shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                                ),
                                child: const Icon(Icons.camera_alt, size: 18, color: Color(0xFF006400)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),

            // FORM INPUT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama & Email
                  _buildLabel("Nama Lengkap"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(30))),
                  ),
                  const SizedBox(height: 20),
                  
                  _buildLabel("Alamat Email"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(30))),
                  ),
                  
                  // DIVIDER GANTI PASSWORD
                  const SizedBox(height: 30),
                  const Divider(),
                  const Text("Ganti Password", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF006400))),
                  const SizedBox(height: 15),

                  // INPUT PASSWORD LAMA
                  _buildLabel("Password Lama"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _oldPasswordController,
                    obscureText: _obscureOldPass,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                      hintText: "Masukkan password saat ini",
                      suffixIcon: IconButton(
                        icon: Icon(_obscureOldPass ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscureOldPass = !_obscureOldPass),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),

                  // INPUT PASSWORD BARU
                  _buildLabel("Password Baru"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _newPasswordController,
                    obscureText: _obscureNewPass,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                      hintText: "Masukkan password baru",
                      suffixIcon: IconButton(
                        icon: Icon(_obscureNewPass ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscureNewPass = !_obscureNewPass),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // TOMBOL SIMPAN DENGAN LOGIKA VALIDASI
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        String oldPass = _oldPasswordController.text;
                        String newPass = _newPasswordController.text;
                        String finalPasswordToSave = widget.currentPassword;

                        // LOGIKA VALIDASI PASSWORD
                        if (oldPass.isNotEmpty || newPass.isNotEmpty) {
                          // Jika user mencoba mengisi salah satu kolom password
                          
                          // 1. Cek Password Lama Benar atau Tidak
                          if (oldPass != widget.currentPassword) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Password lama tidak sesuai!"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return; // Hentikan proses, jangan disimpan
                          }

                          // 2. Cek apakah Password Baru diisi
                          if (newPass.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Password baru tidak boleh kosong!"),
                                backgroundColor: Colors.orange,
                              ),
                            );
                            return;
                          }

                          // Jika lolos validasi, password baru siap disimpan
                          finalPasswordToSave = newPass;
                        }

                        // Kirim data kembali ke ProfileScreen
                        Navigator.pop(context, {
                          'name': _nameController.text,
                          'email': _emailController.text,
                          'password': finalPasswordToSave, // Password yang akan disimpan
                          'image': _selectedImage,
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF006400),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text("Simpan Perubahan",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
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

  Widget _buildLabel(String text) {
    return Text(text,
        style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500));
  }
}