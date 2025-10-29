import 'package:flutter/material.dart';
import 'package:uts_teori_mobile/pages/transportasi_page.dart';
import '../services/place_service.dart';
import '../models/place_model.dart';
import '../widgets/place_card.dart';
import '../utils/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PlaceService _service = PlaceService();
  late Future<List<Place>> _placesFuture;
  List<Place> _allPlaces = [];
  List<Place> _filteredPlaces = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    _placesFuture = _service.loadPlaces();
  }

  void _filterPlaces(String query) {
    setState(() {
      _query = query.toLowerCase();
      _filteredPlaces = _allPlaces
          .where((p) =>
              p.name.toLowerCase().contains(_query) ||
              p.location.toLowerCase().contains(_query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0E84E5);
    const softGray = Color(0xFFF5F7FA);
    const darkText = Color(0xFF222222);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Jelajahi Indonesia 🇮🇩",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: darkText,
            fontSize: 20,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black87),
          SizedBox(width: 16),
        ],
      ),

      // =================== BODY ===================
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: softGray,
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Cari destinasi atau kota...',
                  border: InputBorder.none,
                ),
                onChanged: _filterPlaces,
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Empat tombol utama sejajar di tengah
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _FeatureButton(
                    icon: Icons.place_rounded,
                    label: 'Destinasi',
                    color: Colors.blueGrey,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.placeList,
                      arguments: 'Semua',
                    ),
                  ),
                  const SizedBox(width: 16),
                  _FeatureButton(
                    icon: Icons.confirmation_number_rounded,
                    label: 'Tiket',
                    color: Colors.blueGrey,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.ticketPage),
                  ),
                  const SizedBox(width: 16),
                  _FeatureButton(
                    icon: Icons.event_note_rounded,
                    label: 'Rencana',
                    color: Colors.blueGrey,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.rencanaPage),
                  ),
                  const SizedBox(width: 16),
                  _FeatureButton(
                    icon: Icons.directions_car_rounded,
                    label: 'Transportasi',
                    color: Colors.blueGrey,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TransportasiPage()),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Konten utama
            Expanded(
              child: FutureBuilder<List<Place>>(
                future: _placesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final places = snapshot.data ?? [];
                  if (_allPlaces.isEmpty) _allPlaces = places;
                  final tampilkan = _query.isEmpty ? places : _filteredPlaces;

                  final populer = tampilkan.where((p) => p.isPopular).toList();
                  final terbaru = tampilkan.where((p) => p.isNew).toList();

                  return ListView(
                    children: [
                      // 🌴 Wisata Populer
                      const Text(
                        "Wisata Populer",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: darkText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 190,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: populer.length,
                          itemBuilder: (context, index) {
                            final p = populer[index];
                            return _PlaceHorizontalCard(p: p);
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 🆕 Wisata Terbaru
                      const Text(
                        "Wisata Terbaru",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: darkText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...terbaru.map(
                        (p) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: PlaceCard(
                            place: p,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.placeDetail,
                              arguments: p,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ========================
// 🌟 Kartu Horizontal (Wisata Populer)
// ========================
class _PlaceHorizontalCard extends StatelessWidget {
  final Place p;
  const _PlaceHorizontalCard({required this.p});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.placeDetail, arguments: p),
      child: Container(
        width: 240,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                p.imageUrl,
                width: 240,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 14, color: Colors.blueGrey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          p.location,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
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

// ========================
// 🔘 Tombol Fitur Utama (modern & sejajar tengah)
// ========================
class _FeatureButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FeatureButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 28),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
