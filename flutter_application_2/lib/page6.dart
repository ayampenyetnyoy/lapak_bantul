import 'package:flutter/material.dart';

class DetailSpptPage extends StatelessWidget {
  final String nop;
  final String year;
  final bool isPaid;
  final String amount;
  final String fine; 

  const DetailSpptPage({
    super.key,
    required this.nop,
    required this.year,
    required this.isPaid,
    required this.amount,
    required this.fine,
  });

  @override
  Widget build(BuildContext context) {
    const Color labelGrey = Color(0xFF94A3B8);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: labelGrey),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Detail SPPT $year",
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('No. NOP $nop', style: const TextStyle(color: labelGrey, fontSize: 14)),
            const SizedBox(height: 8),
            const Text(
              'AHMAD NABIL BAHROIN\nROGER SUMATRA',
              style: TextStyle(color: Color(0xFF2D3E50), fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            _buildDetailItem("Lokasi", "DS. Ngireng-ireng, RT01/RW01"),
            
            _buildStatusItem(
              "Status", 
              isPaid ? "Sudah Lunas" : "Belum Lunas", 
              isPaid: isPaid
            ),

            _buildDetailItem("Denda", "Rp. $fine"),

            _buildDetailItem("NJOP Bumi", "Rp. $amount"), 

            _buildDetailItem("NJOP Bangunan", "Rp. 0"),
            _buildDetailItem("Luas Bumi", "227m"),
            _buildDetailItem("Luas Bangunan", "-", showDivider: false),
          ],
        ),
      ),
    );
  }

  // Widget helpers
  Widget _buildDetailItem(String label, String value, {bool showDivider = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.w600)),
        if (showDivider) ...[
          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 15),
        ],
      ],
    );
  }

  Widget _buildStatusItem(String label, String status, {required bool isPaid}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: isPaid ? const Color(0xFF34A853) : const Color(0xFFFF7676), // Hijau jika lunas, Merah jika belum
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(status, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 12),
        Divider(color: Colors.grey.shade300, thickness: 1),
        const SizedBox(height: 15),
      ],
    );
  }
}