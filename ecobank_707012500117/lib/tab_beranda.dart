import 'package:flutter/material.dart';

class TabFormulir extends StatelessWidget {
  final TextEditingController alamatController;
  final String? kecamatanDipilih;
  final DateTime? tanggalKejadian;
  final VoidCallback onPilihKecamatan;
  final VoidCallback onPilihTanggal;
  final VoidCallback onSubmit;

  const TabFormulir({
    super.key,
    required this.alamatController,
    required this.kecamatanDipilih,
    required this.tanggalKejadian,
    required this.onPilihKecamatan,
    required this.onPilihTanggal,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final tanggalStr = tanggalKejadian != null
        ? '${tanggalKejadian!.day.toString().padLeft(2, '0')}/${tanggalKejadian!.month.toString().padLeft(2, '0')}/${tanggalKejadian!.year}'
        : 'Belum ditentukan';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Banner Info Dishub Kota Bandung
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E3A8A).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF1E3A8A).withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A8A),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.lightbulb_outline,
                  size: 28,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bandung SportZone',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Reservasi Resmi',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey.shade700,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Card Formulir Pelaporan
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.edit_note,
                      color: Color(0xFF1E3A8A),
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Formulir Pengisian Data',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 1. Input Alamat
                const Text(
                  'Nama',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: alamatController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    hintText: 'Contoh: haris',
                    hintStyle: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade500,
                    ),
                    prefixIcon: const Icon(
                      Icons.account_box_outlined,
                      color: Color(0xFF1E3A8A),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: const BorderSide(
                        color: Color(0xFF1E3A8A),
                        width: 1.8,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // 2. Pemilihan Wilayah Kecamatan
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF1E3A8A)
                        .withValues(alpha: 0.12),
                    child: const Icon(
                      Icons.map_outlined,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  title: const Text(
                    'Fasilitas',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  subtitle: Text(
                    kecamatanDipilih ?? 'Belum dipilih',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: kecamatanDipilih != null
                          ? const Color(0xFF1E3A8A)
                          : Colors.grey.shade800,
                    ),
                  ),
                  trailing: OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_drop_down, size: 18),
                    label: const Text('Pilih'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF1E3A8A),
                      side: const BorderSide(color: Color(0xFF1E3A8A)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onPilihKecamatan,
                  ),
                ),
                const Divider(height: 20),

                // 3. Pemilihan Tanggal Kejadian
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber.withValues(alpha: 0.2),
                    child: const Icon(
                      Icons.calendar_month,
                      color: Color(0xFFD97706),
                    ),
                  ),
                  title: const Text(
                    'Tanggal Booking',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  subtitle: Text(
                    tanggalStr,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: tanggalKejadian != null
                          ? const Color(0xFFD97706)
                          : Colors.grey.shade800,
                    ),
                  ),
                  trailing: OutlinedButton.icon(
                    icon: const Icon(Icons.event_available, size: 18),
                    label: const Text('Pilih'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFD97706),
                      side: const BorderSide(color: Color(0xFFD97706)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onPilihTanggal,
                  ),
                ),
                const SizedBox(height: 22),

                // 4. Tombol Kirim Aduan
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.send_rounded),
                    label: const Text(
                      'Kirim form Pengisian Data',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: onSubmit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
