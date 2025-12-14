import 'package:flutter/material.dart';
import 'resi_model.dart'; // IMPORT MODEL DARI SINI

class ResiDetailScreen extends StatelessWidget {
  final ResiModel resi;

  const ResiDetailScreen({super.key, required this.resi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Detail Resi", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // INFORMASI PENGIRIMAN
            _buildSectionHeader("Informasi Pengiriman"),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  _buildDetailRow("Nomor Resi", resi.id),
                  _buildDetailRow("Tanggal", resi.date),
                  _buildDetailRow("Layanan", "Reguler"), 
                ],
              ),
            ),
            const SizedBox(height: 20),

            // INFORMASI PENERIMA
            _buildSectionHeader("Informasi Penerima"),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  _buildDetailRow("Nama Mitra", resi.receiver),
                  const SizedBox(height: 8),
                  _buildDetailRow("Alamat", "Jl. Soekarno Hatta No. 45, Desa Padang Cermin..."),
                  const SizedBox(height: 8),
                  _buildDetailRow("Kontak", "+62 822 80441687"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // DETAIL PRODUK
            _buildSectionHeader("Detail Produk"),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Row(
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.inventory_2, color: Colors.green),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Agrimul Cabai", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("10 Karung", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Text("200 Kg", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // RIWAYAT STATUS (TIMELINE)
            _buildSectionHeader("Riwayat Status"),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  _buildTimelineItem("Diterima Oleh Penerima", "20 November 2025 15:00", true, true),
                  _buildTimelineItem("Paket sedang dalam perjalanan", "20 November 2025 08:00", false, true),
                  _buildTimelineItem("Paket telah dikemas", "19 November 2025 14:00", false, false), 
                ],
              ),
            ),

            const SizedBox(height: 30),
            
            // TOMBOL UNDUH
             SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF006400),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text("Unduh Resi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HELPER WIDGETS
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String status, String date, bool isCurrent, bool hasLine) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              Icons.check_circle, 
              color: isCurrent ? const Color(0xFF006400) : Colors.grey, 
              size: 20
            ),
            if (hasLine)
              Container(
                width: 2,
                height: 40,
                color: Colors.grey[300],
              )
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(status, style: TextStyle(
                fontWeight: FontWeight.bold, 
                color: isCurrent ? const Color(0xFF006400) : Colors.black,
                fontSize: 13
              )),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 10)),
              const SizedBox(height: 24), 
            ],
          ),
        )
      ],
    );
  }
}