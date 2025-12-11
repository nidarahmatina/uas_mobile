import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/meal_service.dart';
import '../models/meal_model.dart';
import '../providers/favorite_provider.dart';
import '../providers/planner_provider.dart';

class DetailMenuPage extends StatefulWidget {
  final String mealId;

  const DetailMenuPage({super.key, required this.mealId});

  @override
  State<DetailMenuPage> createState() => _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  final MealService _service = MealService();
  late Future<Meal> _mealDetailFuture;

  @override
  void initState() {
    super.initState();
    _mealDetailFuture = _service.fetchMealDetail(widget.mealId);
  }

  void _openYouTube(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  // ============================================================
  // DIALOG PILIH HARI
  // ============================================================
  void _showDayPicker(BuildContext context, Meal meal) async {
  final pickedDate = await showDatePicker(
    context: context,
    firstDate: DateTime(2023),
    lastDate: DateTime(2030),
    initialDate: DateTime.now(),
  );

  if (pickedDate != null) {
    Provider.of<PlannerProvider>(context, listen: false)
        .addMeal(pickedDate, meal);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Ditambahkan ke rencana tanggal ${pickedDate.day}-${pickedDate.month}-${pickedDate.year}",
        ),
      ),
    );
  }
}


  // ============================================================
  // UI DETAIL
  // ============================================================
  @override
  Widget build(BuildContext context) {
    final favProvider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Detail Makanan",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: FutureBuilder<Meal>(
        future: _mealDetailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final meal = snapshot.data!;
          final isFavorite = favProvider.isFavorite(meal);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // =============================
                // GAMBAR + FAVORIT BUTTON ❤️
                // =============================
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Image.network(
                        meal.thumbnail,
                        width: double.infinity,
                        height: 260,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: GestureDetector(
                        onTap: () {
                          favProvider.toggleFavorite(meal);
                        },
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white,
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.grey,
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // =============================
                // DETAIL MENU
                // =============================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF222222),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Icon(Icons.category, color: Colors.blueGrey[400]),
                          const SizedBox(width: 6),
                          Text(meal.category, style: const TextStyle(color: Colors.black54)),

                          const SizedBox(width: 16),

                          Icon(Icons.flag, color: Colors.blueGrey[400]),
                          const SizedBox(width: 6),
                          Text(
                            meal.area.isEmpty ? "Unknown" : meal.area,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Bahan – Bahan",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF222222),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      ...meal.ingredients.map((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle, color: Colors.green, size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "${item['ingredient']} – ${item['measure']}",
                                  style: const TextStyle(fontSize: 14, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 28),

                      const Text(
                        "Instruksi Memasak",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF222222),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        meal.instructions,
                        style: const TextStyle(fontSize: 14, height: 1.6),
                      ),

                      const SizedBox(height: 30),

                      // Tombol YouTube
                      if (meal.youtube != null && meal.youtube!.isNotEmpty)
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: () => _openYouTube(meal.youtube!),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text("Tonton di YouTube"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      // ============================================================
                      // TOMBOL TAMBAH KE RENCANA MINGGUAN 📅
                      // ============================================================
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () => _showDayPicker(context, meal),
                          icon: const Icon(Icons.calendar_month),
                          label: const Text("Tambah ke Rencana"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueGrey,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 12,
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
