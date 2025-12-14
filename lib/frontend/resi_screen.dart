import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart'; 
import 'package:pdf/pdf.dart'; 
import 'package:pdf/widgets.dart' as pw; 
import 'package:open_file/open_file.dart'; 
import 'resi_model.dart'; 
import 'resi_detail_screen.dart';

class ResiScreen extends StatefulWidget {
  const ResiScreen({super.key});

  @override
  State<ResiScreen> createState() => _ResiScreenState();
}

class _ResiScreenState extends State<ResiScreen> {
  final Set<String> _selectedItems = {};
  final TextEditingController _searchController = TextEditingController();
  List<ResiModel> _filteredList = [];
  bool _isSelectionMode = false;

  @override
  void initState() {
    super.initState();
    _filteredList = List.from(dummyResiList);
  }

  void _filterResi(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredList = List.from(dummyResiList);
      } else {
        _filteredList = dummyResiList.where((resi) {
          return resi.id.toLowerCase().contains(query.toLowerCase()) || 
                 resi.receiver.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  // --- FUNGSI MENU POPUP CUSTOM (SESUAI GAMBAR) ---
  void _showCustomMenu(BuildContext context) {
    showMenu(
      context: context,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
      position: const RelativeRect.fromLTRB(100, 80, 20, 0), // Posisi di kanan atas
      items: [
        // 1. Opsi PILIH (Bentuk Kapsul Abu-abu)
        PopupMenuItem(
          value: 'pilih',
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[200], // Warna abu-abu muda
              borderRadius: BorderRadius.circular(30), // Bentuk Kapsul
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline, color: Colors.black, size: 20),
                SizedBox(width: 8),
                Text(
                  "Pilih",
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                ),
              ],
            ),
          ),
        ),
        
        // 2. Opsi BATAL (Teks Biasa)
        const PopupMenuItem(
          value: 'batal',
          height: 40, // Tinggi lebih kecil
          child: Center(
            child: Text(
              "Batal",
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    ).then((value) {
      // Logika saat menu diklik
      if (value == 'pilih') {
        setState(() {
          _isSelectionMode = true;
        });
      } else if (value == 'batal') {
        setState(() {
          _isSelectionMode = false;
          _selectedItems.clear(); // Hapus semua centang
        });
      }
    });
  }

  // --- FUNGSI PDF ---
  Future<void> _generateAndSavePdf() async {
    final pdf = pw.Document();
    final selectedResis = dummyResiList.where((r) => _selectedItems.contains(r.id)).toList();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(level: 0, child: pw.Text("Laporan Unduhan Resi PT. BAS")),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                context: context,
                border: pw.TableBorder.all(),
                headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
                headers: <String>['Nomor Resi', 'Tanggal', 'Penerima', 'Status'],
                data: selectedResis.map((resi) => [resi.id, resi.date, resi.receiver, resi.status]).toList(),
              ),
            ],
          );
        },
      ),
    );

    try {
      final output = await getApplicationDocumentsDirectory();
      final fileName = "laporan_resi_${DateTime.now().millisecondsSinceEpoch}.pdf";
      final file = File("${output.path}/$fileName");
      await file.writeAsBytes(await pdf.save());
      if (mounted) _showSuccessDialog(file.path);
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gagal: $e")));
    }
  }

  // --- DIALOG UNDUH (VERTIKAL SEJAJAR KE BAWAH) ---
  void _showDownloadConfirmation() {
    if (_selectedItems.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.green[50], shape: BoxShape.circle),
                child: const Icon(Icons.description, size: 40, color: Color(0xFF006400)),
              ),
              const SizedBox(height: 16),
              const Text(
                "Apakah anda ingin\nmengunduh Resi Tersebut?",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 24),
              
              // 1. TOMBOL IYA (Hijau) - Full Width
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); 
                    _generateAndSavePdf();  
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006400),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                  child: const Text("Iya, Unduh", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 12), // Jarak ke bawah

              // 2. TOMBOL BATAL (Abu-abu) - Full Width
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

  void _showSuccessDialog(String path) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.green[50], shape: BoxShape.circle),
                child: const Icon(Icons.check, size: 40, color: Colors.green),
              ),
              const SizedBox(height: 16),
              const Text("Resi berhasil di unduh", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              const Text("File tersimpan di folder Unduhan", style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    OpenFile.open(path); 
                    Navigator.pop(context);
                    setState(() {
                      _isSelectionMode = false;
                      _selectedItems.clear();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006400),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))
                  ),
                  child: const Text("Buka File PDF", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup", style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Daftar Resi", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          // ICON MENU (Garis Tiga)
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => _showCustomMenu(context), // Panggil Popup Custom
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // 1. SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _filterResi,
                decoration: const InputDecoration(
                  hintText: "Cari Resi atau Penerima...",
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          // 2. LIST RESI
          Expanded(
            child: _filteredList.isEmpty 
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 60, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    const Text("Tidak Ada Resi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const Text("Tidak ada resi yang cocok dengan pencarian anda", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _filteredList.length,
                  itemBuilder: (context, index) {
                    final resi = _filteredList[index];
                    final isSelected = _selectedItems.contains(resi.id);

                    return GestureDetector(
                      onTap: () {
                        if (_isSelectionMode) {
                          setState(() {
                            if (isSelected) _selectedItems.remove(resi.id);
                            else _selectedItems.add(resi.id);
                          });
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ResiDetailScreen(resi: resi)),
                          );
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: _isSelectionMode && isSelected 
                              ? Border.all(color: const Color(0xFF006400), width: 2) 
                              : null,
                          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 5)],
                        ),
                        child: Row(
                          children: [
                            if (_isSelectionMode)
                              Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: Icon(
                                  isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                                  color: isSelected ? const Color(0xFF006400) : Colors.grey,
                                  size: 28,
                                ),
                              )
                            else 
                              Container(
                                margin: const EdgeInsets.only(right: 16),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(10)),
                                child: const Icon(Icons.description, color: Color(0xFF006400)),
                              ),
                            
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(resi.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                  const SizedBox(height: 4),
                                  Text("${resi.receiver} • ${resi.date}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                  const SizedBox(height: 8),
                                  _buildStatusChip(resi.status),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          ),
        ],
      ),
      
      // TOMBOL UNDUH
      bottomNavigationBar: (_isSelectionMode && _selectedItems.isNotEmpty)
        ? Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: ElevatedButton(
              onPressed: _showDownloadConfirmation,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006400),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text("Unduh (${_selectedItems.length}) Resi", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        : null,
    );
  }

  Widget _buildStatusChip(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "Selesai": bgColor = Colors.green[50]!; textColor = Colors.green; break;
      case "Proses": bgColor = Colors.orange[50]!; textColor = Colors.orange; break;
      case "Gagal": bgColor = Colors.red[50]!; textColor = Colors.red; break;
      default: bgColor = Colors.grey[100]!; textColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}