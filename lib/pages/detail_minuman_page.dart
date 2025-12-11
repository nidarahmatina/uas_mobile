import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/cocktail_service.dart';
import '../models/cocktail_model.dart';
import '../providers/favorite_provider.dart';
import '../providers/planner_provider.dart';

class DetailMinumanPage extends StatefulWidget {
  final String id;

  const DetailMinumanPage({super.key, required this.id});

  @override
  State<DetailMinumanPage> createState() => _DetailMinumanPageState();
}

class _DetailMinumanPageState extends State<DetailMinumanPage> {
  final CocktailService _service = CocktailService();
  late Future<Cocktail> _detailFuture;

  @override
  void initState() {
    super.initState();
    _detailFuture = _service.fetchCocktailDetail(widget.id);
  }

  Future<void> _openYoutube(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak dapat membuka link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favProvider = Provider.of<FavoriteProvider>(context);
    final plannerProvider = Provider.of<PlannerProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Detail Minuman"),
        backgroundColor: Colors.blueGrey,
      ),
      body: FutureBuilder<Cocktail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat detail: ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("Data tidak tersedia"));
          }

          final drink = snapshot.data!;
          final isFav = favProvider.isFavorite(drink);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================================
                // GAMBAR + FAVORIT BUTTON
                // ================================
                Stack(
                  children: [
                    Image.network(
                      drink.thumbnail,
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: double.infinity,
                        height: 260,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 60),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: GestureDetector(
                        onTap: () {
                          favProvider.toggleFavorite(drink);
                        },
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white,
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.grey,
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // ================================
                // DETAIL MINUMAN
                // ================================
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        drink.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),
                      Text("Kategori: ${drink.category ?? '-'}",
                          style: const TextStyle(color: Colors.black54)),
                      Text("Gelas: ${drink.glass ?? '-'}"),

                      const SizedBox(height: 10),
                      Text(
                        drink.alcohol ?? '-',
                        style: TextStyle(
                          color: (drink.alcohol ?? "")
                                  .toLowerCase()
                                  .contains("alcohol")
                              ? Colors.red
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // INGREDIENTS
                      if (drink.ingredients.isNotEmpty) ...[
                        const Text(
                          "Bahan & Takaran",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),

                        ...List.generate(drink.ingredients.length, (i) {
                          final ing = drink.ingredients[i];
                          final measure =
                              i < drink.measures.length ? drink.measures[i] : "";

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.check,
                                    size: 18, color: Colors.blueGrey),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    "$ing ${measure.isNotEmpty ? '— $measure' : ''}",
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 20),
                      ],

                      const Text(
                        "Instruksi",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(drink.instructions ?? "-"),

                      const SizedBox(height: 25),

                      // ====================================
                      // BUTTON YOUTUBE
                      // ====================================
                      if ((drink.youtube ?? "").isNotEmpty)
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: () => _openYoutube(drink.youtube!),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text("Tonton di YouTube"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),

                      const SizedBox(height: 25),

                      // ====================================
                      // BUTTON ADD TO PLANNER
                      // ====================================
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final pickedDate = await showDatePicker(
                              context: context,
                              firstDate: DateTime(2023),
                              lastDate: DateTime(2030),
                              initialDate: DateTime.now(),
                            );

                            if (pickedDate != null) {
                              plannerProvider.addDrink(pickedDate, drink);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${drink.name} ditambahkan ke rencana tanggal "
                                    "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}",
                                  ),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.calendar_month),
                          label: const Text("Tambahkan ke Rencana"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueGrey,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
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
