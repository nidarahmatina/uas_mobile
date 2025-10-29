import 'package:flutter/material.dart';

class TransportasiPage extends StatelessWidget {
  const TransportasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = Colors.blueGrey;

    return Scaffold(
      backgroundColor: Colors.white, // ✅ latar belakang putih
      appBar: AppBar(
        backgroundColor: accent,
        elevation: 3,
        centerTitle: true,
        title: const Text(
          'Transportasi Wisata',
          style: TextStyle(
            color: Colors.white, // ✅ teks putih
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          _TransportCard(
            title: 'Sewa Mobil',
            icon: Icons.directions_car,
            color: Colors.blueGrey,
            desc:
                'Sewa mobil dengan sopir lokal untuk menjelajahi destinasi wisata dengan nyaman dan fleksibel.',
          ),
          const SizedBox(height: 12),

          _TransportCard(
            title: 'Bus Pariwisata',
            icon: Icons.directions_bus,
            color: Colors.blueGrey,
            desc:
                'Cocok untuk perjalanan kelompok besar dengan fasilitas lengkap dan jadwal fleksibel.',
          ),
          const SizedBox(height: 12),

          _TransportCard(
            title: 'Sepeda Motor',
            icon: Icons.motorcycle,
            color: Colors.blueGrey,
            desc:
                'Sewa motor untuk menjelajahi tempat wisata dengan lebih bebas dan hemat biaya.',
          ),
          const SizedBox(height: 12),

          _TransportCard(
            title: 'Transportasi Online',
            icon: Icons.local_taxi,
            color: Colors.blueGrey,
            desc:
                'Gunakan layanan ojek dan taksi online untuk mobilitas cepat antar tempat wisata.',
          ),
          const SizedBox(height: 12),

          _TransportCard(
            title: 'Kereta Wisata',
            icon: Icons.train,
            color: Colors.blueGrey,
            desc:
                'Nikmati perjalanan dengan pemandangan indah menggunakan kereta wisata ke destinasi tertentu.',
          ),

          const SizedBox(height: 24),

          // Info tambahan
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.blueGrey[50], // ✅ diganti dari putih jadi warna lembut
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.info, color: Colors.blueGrey),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Kamu dapat memesan transportasi langsung di lokasi atau melalui aplikasi pihak ketiga.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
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

class _TransportCard extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;
  final Color color;

  const _TransportCard({
    required this.title,
    required this.desc,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey[50], // ✅ warna lembut agar tidak putih semua
      elevation: 3,
      shadowColor: color.withOpacity(0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
