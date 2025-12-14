import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Tambahkan Import ini
import 'forgot_password_screen.dart'; 
import 'dashboard_screen.dart';       

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controller untuk logika login
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _isChecked = false; // Checkbox

  // 2. FUNGSI LOGIKA LOGIN (SUDAH DIPERBAIKI)
  // Menggunakan Future<void> karena membaca data dari memori butuh waktu (async)
  Future<void> _handleLogin() async {
    // Ambil inputan dari kolom teks
    String inputUser = _usernameController.text;
    String inputPass = _passwordController.text;

    // Panggil SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Ambil data terbaru yang disimpan oleh Edit Profile
    // Jika belum ada, gunakan default: user1234@gmail.com & 123456
    String savedEmail = prefs.getString('user_email') ?? "user1234@gmail.com";
    String savedPassword = prefs.getString('user_password') ?? "123456";

    // Cek Kecocokan
    // Catatan: Karena Edit Profile mengubah Email, maka login menggunakan Email
    if (inputUser == savedEmail && inputPass == savedPassword) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Berhasil!"), backgroundColor: Colors.green),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            // Tampilkan pesan error yang sesuai
            content: Text("Email atau Password salah!"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final paddingTop = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFF006400), // Hijau Gelap
      body: Column(
        children: [
          // Bagian Header Hijau (Kosong, hanya spacer)
          SizedBox(height: paddingTop + 20),
          SizedBox(height: size.height * 0.12), // Mengatur tinggi area hijau

          // Bagian Kontainer Putih (Card)
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  children: [
                    // 1. Garis Handle Kecil (Garis abu di atas)
                    Container(
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    
                    const SizedBox(height: 40), // Jarak ke judul

                    // 2. JUDUL & SUBJUDUL
                    const Text(
                      "Login Admin PT. BAS",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Silahkan masuk untuk melanjutkan",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),

                    const SizedBox(height: 40), // Jarak ke Input

                    // 3. Input Nama Pengguna (Login pakai Email)
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        hintText: "Email (contoh: user1234@gmail.com)", // Hint diperjelas
                        hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                        prefixIcon: Icon(Icons.person_outline, color: Colors.grey[600]),
                        filled: true,
                        fillColor: const Color(0xFFF1F1F1), // Abu-abu sangat muda
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 4. Input Kata Sandi
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Kata Sandi",
                        hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                        prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
                        filled: true,
                        fillColor: const Color(0xFFF1F1F1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 5. Checkbox & Lupa Password
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: Checkbox(
                                value: _isChecked,
                                activeColor: const Color(0xFF006400),
                                side: const BorderSide(color: Colors.grey),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (bool? value) {
                                  setState(() {
                                    _isChecked = value!;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "Ingatkan Saya",
                              style: TextStyle(color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForgotPasswordScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Lupa Password?",
                            style: TextStyle(
                              color: Color(0xFF006400),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // 6. Tombol Masuk
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _handleLogin, // Panggil fungsi logika baru
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006400), // Hijau Gelap
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 2,
                        ),
                        child: const Text(
                          "Masuk",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40), 
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}