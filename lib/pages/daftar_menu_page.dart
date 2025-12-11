import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../models/meal_model.dart';
import '../widgets/meal_card.dart';
import '../utils/app_routes.dart';

class DaftarMenuPage extends StatefulWidget {
  final String category;

  const DaftarMenuPage({super.key, required this.category});

  @override
  State<DaftarMenuPage> createState() => _DaftarMenuPageState();
}

class _DaftarMenuPageState extends State<DaftarMenuPage> {
  final MealService _service = MealService();
  late Future<List<Meal>> _mealsFuture;

  @override
  void initState() {
    super.initState();
    _mealsFuture = _service.fetchMealsByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    const darkText = Color(0xFF222222);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Kategori: ${widget.category}',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: FutureBuilder<List<Meal>>(
        future: _mealsFuture,
        builder: (context, snapshot) {
          // LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ERROR
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Terjadi kesalahan: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final list = snapshot.data ?? [];

          // KOSONG
          if (list.isEmpty) {
            return const Center(
              child: Text(
                'Tidak ada menu dalam kategori ini.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            );
          }

          // DATA READY
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final meal = list[i];
                return MealCard(
                  meal: meal,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.mealDetail,
                      arguments: meal.id,
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
