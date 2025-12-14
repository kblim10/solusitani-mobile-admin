import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 1. DATABASE NOTIFIKASI
  // Kita simpan semua data di sini agar bisa difilter
  final List<Map<String, dynamic>> _allNotifications = [
    {
      "title": "Resi BAS-123456789 berhasil dikirim",
      "desc": "Pengiriman ke tujuan akhir telah selesai.",
      "time": "10 Menit yang lalu",
      "icon": Icons.description_outlined,
      "category": "Hari Ini" // Penanda grup
    },
    {
      "title": "Permintaan Mitra baru dari PT Abadi",
      "desc": "Pembaruan sistem akan dilakukan malam ini.",
      "time": "1 Jam yang lalu",
      "icon": Icons.mail_outline,
      "category": "Hari Ini"
    },
    {
      "title": "Pembayaran untuk invoice #INV050 telah diverifikasi",
      "desc": "",
      "time": "5 Jam yang lalu",
      "icon": Icons.description_outlined,
      "category": "Hari Ini"
    },
    {
      "title": "Sistem akan menjalani maintenace",
      "desc": "Pembaruan sistem akan dilakukan malam ini pada Pukul 22.00",
      "time": "1 Hari yang lalu",
      "icon": Icons.settings_suggest_outlined, // Icon disesuaikan
      "category": "Kemaren"
    },
    {
      "title": "Resi SBY012 telah tiba digudang",
      "desc": "Paket sedang diproses untuk pengiriman selanjutnya",
      "time": "1 Hari yang lalu",
      "icon": Icons.inventory_2_outlined, // Icon disesuaikan
      "category": "Kemaren"
    },
  ];

  // List untuk menampung hasil pencarian
  List<Map<String, dynamic>> _foundNotifications = [];
  
  // Status apakah sedang mode cari atau tidak
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Saat aplikasi dibuka, tampilkan semua data
    _foundNotifications = _allNotifications;
  }

  // 2. LOGIKA PENCARIAN
  void _runFilter(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      // Jika kosong, tampilkan semua
      results = _allNotifications;
    } else {
      // Filter berdasarkan Judul atau Deskripsi
      results = _allNotifications
          .where((item) =>
              item["title"].toLowerCase().contains(enteredKeyword.toLowerCase()) ||
              item["desc"].toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    // Update UI
    setState(() {
      _foundNotifications = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Memisahkan hasil filter menjadi dua grup untuk ditampilkan
    final hariIniList = _foundNotifications
        .where((element) => element['category'] == 'Hari Ini')
        .toList();
    final kemarenList = _foundNotifications
        .where((element) => element['category'] == 'Kemaren')
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
             if (_isSearching) {
               // Jika sedang cari, tombol back menutup mode cari
               setState(() {
                 _isSearching = false;
                 _searchController.clear();
                 _runFilter('');
               });
             } else {
               // Jika tidak, kembali ke screen sebelumnya
               Navigator.pop(context);
             }
          },
        ),
        centerTitle: true,
        // LOGIKA JUDUL VS KOLOM SEARCH
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) => _runFilter(value),
                decoration: const InputDecoration(
                  hintText: 'Cari notifikasi...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
                style: const TextStyle(color: Colors.black),
              )
            : const Text(
                "Notifikasi",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _isSearching = false;
                  _searchController.clear();
                  _runFilter('');
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            // TAMPILKAN GROUP 'HARI INI' JIKA ADA DATANYA
            if (hariIniList.isNotEmpty) ...[
              const Text(
                "Hari Ini",
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...hariIniList.map((item) => _buildNotifItem(
                icon: item['icon'],
                title: item['title'],
                desc: item['desc'],
                time: item['time'],
              )),
              const SizedBox(height: 24),
            ],

            // TAMPILKAN GROUP 'KEMAREN' JIKA ADA DATANYA
            if (kemarenList.isNotEmpty) ...[
              const Text(
                "Kemaren",
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...kemarenList.map((item) => _buildNotifItem(
                icon: item['icon'],
                title: item['title'],
                desc: item['desc'],
                time: item['time'],
              )),
            ],

            // TAMPILKAN PESAN JIKA TIDAK ADA HASIL SEARCH
            if (_foundNotifications.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 50),
                  child: Text("Tidak ada notifikasi ditemukan"),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // WIDGET ITEM NOTIFIKASI (Sama seperti desain Anda)
  Widget _buildNotifItem({
    required IconData icon,
    required String title,
    required String desc,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IKON KOTAK
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1), // Sedikit diperhalus shadow-nya
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Icon(icon, color: Colors.grey[700], size: 24),
          ),
          const SizedBox(width: 16),
          
          // TEKS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                if (desc.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}