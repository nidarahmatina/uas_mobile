import 'package:flutter/material.dart';
import '../services/place_service.dart';
import '../models/place_model.dart';
import '../widgets/place_card.dart';
import '../utils/app_routes.dart';

class DaftarWisataPage extends StatefulWidget {
  final String category;
  const DaftarWisataPage({required this.category, super.key});

  @override
  State<DaftarWisataPage> createState() => _DaftarWisataPageState();
}

class _DaftarWisataPageState extends State<DaftarWisataPage> {
  final PlaceService _service = PlaceService();
  late Future<List<Place>> _placesFuture;

  @override
  void initState() {
    super.initState();
    _placesFuture = _service.loadPlaces();
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0E84E5);
    const darkText = Color(0xFF222222);
    const accent = Colors.blueGrey;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Daftar ${widget.category}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final allPlaces = snapshot.data ?? [];
          final list = widget.category == 'Semua'
              ? allPlaces
              : allPlaces
                  .where((p) =>
                      p.category.toLowerCase() ==
                      widget.category.toLowerCase())
                  .toList();

          if (list.isEmpty) {
            return const Center(
              child: Text(
                'Tidak ada data wisata.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 10),

                // Daftar wisata
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final p = list[i];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: PlaceCard(
                          place: p,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.placeDetail,
                            arguments: p,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
