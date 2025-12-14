class ResiModel {
  final String id;
  final String date;
  final String status; // "Selesai", "Proses", "Gagal"
  final String sender;
  final String receiver;
  final String currentLoc;

  ResiModel({
    required this.id,
    required this.date,
    required this.status,
    required this.sender,
    required this.receiver,
    required this.currentLoc,
  });
}

// Data Dummy
final List<ResiModel> dummyResiList = [
  ResiModel(id: "BAS-123456789", date: "20 November 2025", status: "Selesai", sender: "PT. BAS Pusat", receiver: "Kelompok Tani Maju Jaya", currentLoc: "Paket telah diterima"),
  ResiModel(id: "BAS-987654321", date: "19 November 2025", status: "Proses", sender: "Gudang A", receiver: "Budi Santoso", currentLoc: "Sedang dalam perjalanan"),
  ResiModel(id: "BAS-112233445", date: "18 November 2025", status: "Gagal", sender: "PT. BAS Pusat", receiver: "Toko Pertanian Abadi", currentLoc: "Alamat tidak ditemukan"),
  ResiModel(id: "BAS-556677889", date: "17 November 2025", status: "Selesai", sender: "Gudang C", receiver: "Siti Aminah", currentLoc: "Paket telah diterima"),
];