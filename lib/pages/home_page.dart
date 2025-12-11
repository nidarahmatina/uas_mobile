import 'package:flutter/material.dart';
import '../services/meal_service.dart';
import '../services/cocktail_service.dart';
import '../models/meal_model.dart';
import '../models/cocktail_model.dart';
import '../widgets/meal_card.dart';
import '../widgets/cocktail_card.dart';
import '../utils/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MealService _mealService = MealService();
  final CocktailService _drinkService = CocktailService();

  String? selectedMode;

  late Future<List<Meal>> _mealsFuture;
  late Future<List<String>> _mealCategoryFuture;

  late Future<List<Cocktail>> _drinkFuture;
  late Future<List<String>> _drinkCategoryFuture;

  List<Meal> _allMeals = [];
  List<Meal> _filteredMeals = [];

  List<Cocktail> _allDrinks = [];
  List<Cocktail> _filteredDrinks = [];

  String _query = "";

  @override
  void initState() {
    super.initState();
    _mealsFuture = _mealService.fetchMeals();
    _mealCategoryFuture = _mealService.fetchCategories();

    _drinkFuture = _drinkService.fetchCocktailsByCategory("Cocktail");
    _drinkCategoryFuture = _drinkService.fetchCategories();
  }

  void _searchMeals(String text) async {
    setState(() => _query = text);
    if (text.isEmpty) {
      _filteredMeals = _allMeals;
      return;
    }
    _filteredMeals = await _mealService.searchMeals(text);
    setState(() {});
  }

  void _searchDrinks(String text) async {
    setState(() => _query = text);
    if (text.isEmpty) {
      _filteredDrinks = _allDrinks;
      return;
    }
    _filteredDrinks = await _drinkService.searchDrinks(text);
    setState(() {});
  }

  Widget _buildModeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Mau lihat apa hari ini?",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          _menuChoiceCard(
            title: "Makanan",
            subtitle: "Lihat berbagai resep dan menu lezat",
            color1: Colors.orange,
            color2: Colors.deepOrange,
            icon: Icons.fastfood,
            onTap: () => setState(() => selectedMode = "meal"),
          ),

          const SizedBox(height: 20),

          _menuChoiceCard(
            title: "Minuman",
            subtitle: "Cocktail segar & minuman spesial",
            color1: Colors.blue,
            color2: Colors.blueAccent,
            icon: Icons.local_drink,
            onTap: () => setState(() => selectedMode = "drink"),
          ),
        ],
      ),
    );
  }

  Widget _menuChoiceCard({
    required String title,
    required String subtitle,
    required Color color1,
    required Color color2,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            colors: [color1.withOpacity(0.85), color2.withOpacity(0.85)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: color2.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 50),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(subtitle,
                      style: TextStyle(
                          fontSize: 15, color: Colors.white.withOpacity(0.9))),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(String hint, Function(String) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          icon: Icon(Icons.search, color: Colors.grey[600]),
          hintText: hint,
        ),
      ),
    );
  }

  Widget _buildMealUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchBar("Cari makanan...", _searchMeals),
        const SizedBox(height: 16),

        SizedBox(
          height: 40,
          child: FutureBuilder<List<String>>(
            future: _mealCategoryFuture,
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              return ListView(
                scrollDirection: Axis.horizontal,
                children: snap.data!
                    .map((cat) => GestureDetector(
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.mealList,
                              arguments: cat),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(cat,
                                style: const TextStyle(
                                    color: Colors.orange, fontWeight: FontWeight.bold)),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: FutureBuilder<List<Meal>>(
            future: _mealsFuture,
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());

              _allMeals = snap.data!;
              final tampil = _query.isEmpty ? _allMeals : _filteredMeals;

              return ListView(
                children: tampil
                    .map((m) => MealCard(
                          meal: m,
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.mealDetail,
                              arguments: m.id),
                        ))
                    .toList(),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _buildDrinkUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSearchBar("Cari minuman...", _searchDrinks),
        const SizedBox(height: 16),

        SizedBox(
          height: 40,
          child: FutureBuilder<List<String>>(
            future: _drinkCategoryFuture,
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              return ListView(
                scrollDirection: Axis.horizontal,
                children: snap.data!
                    .map((cat) => GestureDetector(
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.drinkList,
                              arguments: cat),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(cat,
                                style: const TextStyle(
                                    color: Colors.blue, fontWeight: FontWeight.bold)),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: FutureBuilder<List<Cocktail>>(
            future: _drinkFuture,
            builder: (context, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());

              _allDrinks = snap.data!;
              final tampil = _query.isEmpty ? _allDrinks : _filteredDrinks;

              return ListView(
                children: tampil
                    .map((c) => CocktailCard(
                          drink: c,
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.drinkDetail,
                              arguments: c.id),
                        ))
                    .toList(),
              );
            },
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (selectedMode == null) return Scaffold(body: _buildModeSelector());

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => setState(() => selectedMode = null),
        ),

        title: Text(
          selectedMode == "meal" ? "🍽 Makanan" : "🍹 Minuman",
          style: const TextStyle(color: Colors.black87),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.favoritePage);
            },
          ),

          // ⭐ TOMBOL MENUJU PLANNER
          IconButton(
            icon: const Icon(Icons.calendar_month, color: Colors.deepPurple),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.plannerPage);
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: selectedMode == "meal" ? _buildMealUI() : _buildDrinkUI(),
      ),
    );
  }
}
