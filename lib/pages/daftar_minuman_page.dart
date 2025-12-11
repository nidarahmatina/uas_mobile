import 'package:flutter/material.dart';
import '../services/cocktail_service.dart';
import '../models/cocktail_model.dart';
import '../widgets/cocktail_card.dart';
import '../utils/app_routes.dart';

class DaftarMinumanPage extends StatefulWidget {
  final String category;

  const DaftarMinumanPage({
    super.key,
    required this.category,
  });

  @override
  State<DaftarMinumanPage> createState() => _DaftarMinumanPageState();
}

class _DaftarMinumanPageState extends State<DaftarMinumanPage> {
  final CocktailService _service = CocktailService();
  late Future<List<Cocktail>> _drinkFuture;

  @override
  void initState() {
    super.initState();
    _drinkFuture = _service.fetchCocktailsByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: Colors.blueGrey,
      ),
      body: FutureBuilder<List<Cocktail>>(
        future: _drinkFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Gagal memuat data minuman:\n${snapshot.error}",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final drinks = snapshot.data ?? [];

          if (drinks.isEmpty) {
            return const Center(child: Text("Tidak ada minuman ditemukan 😢"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final drink = drinks[index];
              return CocktailCard(
                drink: drink,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.drinkDetail,
                    arguments: drink.id,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
