import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'mitra_detail_screen.dart';   
import 'notification_screen.dart';   

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- DATA DEFAULT (Cadangan jika belum ada data tersimpan) ---
  final String _defaultName = "PT Bahagia Alam Sejati (PT BAS)";
  final String _defaultAddress = "Jl. Pubian VI No.163, Kel. Susunan Baru, Kec. Tanjung Karang Barat, Kota Bandar Lampung";
  final String _defaultDesc = "perusahaan agribisnis berbadan hukum di Bandar Lampung yang memproduksi benih, pupuk, dan pestisida.";

  // Variabel yang akan ditampilkan di layar
  String _displayName = "";
  String _displayContent = "";

  @override
  void initState() {
    super.initState();
    // Set tampilan awal menggunakan default dulu biar tidak kosong loading
    _displayName = _defaultName;
    _displayContent = "$_defaultAddress\n\n$_defaultDesc";
    
    _loadMitraData(); // Lalu cek memori HP
  }

  // FUNGSI LOAD DATA DARI MEMORI HP (DIPERBAIKI)
  Future<void> _loadMitraData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Ambil data, jika null (belum pernah diedit) gunakan data Default
      String name = prefs.getString('mitra_name') ?? _defaultName;
      String address = prefs.getString('mitra_address') ?? _defaultAddress;
      String desc = prefs.getString('mitra_desc') ?? _defaultDesc;

      // Update variabel tampilan
      _displayName = name;
      _displayContent = "$address\n\n$desc"; // Gabung alamat & deskripsi untuk tampilan Dashboard
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 1. HEADER
          _buildHeaderStack(context),

          // 2. KONTEN BODY
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40), 
                
                // 3. BANNER CARD (Dinamis)
                _buildBannerCard(context),

                const SizedBox(height: 20),
                
                // Grid Statistik
                Row(
                  children: [
                    Expanded(child: _buildStatCard("Sedang Dikemas", "65", Icons.inventory_2_outlined)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard("Sudah Diterima", "57", Icons.check_circle_outline)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildStatCard("Sedang Dikirim", "81", Icons.local_shipping_outlined)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard("Total Resi", "175", Icons.receipt_long_outlined)),
                  ],
                ),
                
                const SizedBox(height: 24),
                const Text("Aktivitas Terbaru", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 12),
                
                // List Aktivitas Dummy
                _buildActivityItem("Pengiriman BAS-123456789 telah sampai", "5 Menit yang lalu", Icons.check_circle, Colors.green),
                _buildActivityItem("Resi BAS-123456789 Sedang dalam perjalanan", "2 Jam yang lalu", Icons.local_shipping, Colors.blue),
                _buildActivityItem("Pengiriman BAS-123456789 sedang dikemas", "5 Jam yang lalu", Icons.inventory, Colors.orange),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET COMPONENTS ---

  Widget _buildHeaderStack(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 220, 
          width: double.infinity,
          padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
          decoration: const BoxDecoration(
            color: Color(0xFF006400),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                  const Text("Halo Selamat\nDatang,", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen()));
                    },
                    child: Container(
                      width: 45, height: 45,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(Icons.notifications_outlined, color: Color(0xFF006400), size: 26),
                          Positioned(top: 10, right: 12, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle))),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        Positioned(
          bottom: -25, left: 20, right: 20,
          child: Row(children: [
              Expanded(child: Container(height: 50, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))]), child: TextField(decoration: InputDecoration(hintText: "Cari Disini.....", hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14), prefixIcon: const Icon(Icons.search, color: Colors.grey), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14))))),
              const SizedBox(width: 12),
              Container(height: 50, width: 50, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))]), child: const Icon(Icons.add, color: Color(0xFF006400))),
            ]),
        ),
      ],
    );
  }

  // --- WIDGET BANNER YANG DINAMIS ---
  Widget _buildBannerCard(BuildContext context) {
    return Container(
      width: double.infinity, 
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 2, blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(
        children: [
          Container(height: 140, width: double.infinity, decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)), gradient: LinearGradient(colors: [Color(0xFF81C784), Color(0xFF80DEEA)], begin: Alignment.centerLeft, end: Alignment.centerRight)), child: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.grass, size: 50, color: Color(0xFF006400)), SizedBox(height: 8), Text("PT BAS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Color(0xFF006400)))])),),
          
          Padding(
            padding: const EdgeInsets.all(16.0), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                // MENAMPILKAN NAMA MITRA
                Text(_displayName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF006400))), 
                const SizedBox(height: 8), 
                // MENAMPILKAN ALAMAT + DESKRIPSI
                Text(_displayContent, style: TextStyle(color: Colors.grey[600], fontSize: 12, height: 1.5), maxLines: 4, overflow: TextOverflow.ellipsis), 
                const SizedBox(height: 16), 
                
                SizedBox(
                  width: double.infinity, 
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigasi ke Detail, dan Refresh data saat kembali
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MitraDetailScreen()),
                      ).then((_) {
                        _loadMitraData(); // PANGGIL ULANG SAAT KEMBALI DARI DETAIL
                      });
                    }, 
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF81C784), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), elevation: 0), 
                    child: const Text("Baca Selengkapnya", style: TextStyle(color: Colors.white))
                  )
                )
              ]
            )
          ),
        ]
      ),
    );
  }
  
  Widget _buildStatCard(String title, String count, IconData icon) {
     return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(20)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: const Color(0xFF006400), size: 28), const SizedBox(height: 12), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)), const SizedBox(height: 4), Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black))]));
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color iconColor) {
    return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 2))]), child: Row(children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: iconColor, width: 2)), child: Icon(icon, color: iconColor, size: 20)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 12, color: Colors.black87), maxLines: 2, overflow: TextOverflow.ellipsis)])), Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey))]));
  }
}