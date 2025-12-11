import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/planner_provider.dart';
import '../models/meal_model.dart';
import '../models/cocktail_model.dart';
import '../utils/app_routes.dart';

class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final planner = Provider.of<PlannerProvider>(context);

    // Ambil rencana hari ini
    final data = planner.getPlanForDate(selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rencana Harian"),
        backgroundColor: Colors.blueGrey,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(2023),
                lastDate: DateTime(2030),
                initialDate: selectedDate,
              );

              if (picked != null) {
                setState(() => selectedDate = picked);
              }
            },
          )
        ],
      ),

      body: Column(
        children: [
          // ==============================================
          // TANGGAL TERPILIH
          // ==============================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple[50],
            child: Column(
              children: [
                const Text(
                  "Tanggal terpilih:",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ==============================================
          // ISI RENCANA HARI INI
          // ==============================================
          Expanded(
            child: (data.meals.isEmpty && data.drinks.isEmpty)
                ? const Center(
                    child: Text(
                      "Tidak ada rencana di tanggal ini 😄",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (data.meals.isNotEmpty) ...[
                        const Text(
                          "🍽️ Makanan",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),

                        ...data.meals.map(
                          (meal) => _plannerCard(
                            title: meal.name,
                            image: meal.thumbnail,
                            type: "Makanan",
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.mealDetail,
                                arguments: meal.id,
                              );
                            },
                            onDelete: () {
                              planner.removeMeal(selectedDate, meal);
                            },
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],

                      if (data.drinks.isNotEmpty) ...[
                        const Text(
                          "🥤 Minuman",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),

                        ...data.drinks.map(
                          (drink) => _plannerCard(
                            title: drink.name,
                            image: drink.thumbnail,
                            type: "Minuman",
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.drinkDetail,
                                arguments: drink.id,
                              );
                            },
                            onDelete: () {
                              planner.removeDrink(selectedDate, drink);
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),

      floatingActionButton: (data.meals.isNotEmpty || data.drinks.isNotEmpty)
          ? FloatingActionButton.extended(
              backgroundColor: Colors.blueGrey,
              label: const Text("Hapus Semua"),
              icon: const Icon(Icons.delete_forever),
              onPressed: () {
                planner.clearDay(selectedDate);
              },
            )
          : null,
    );
  }

  // ==========================================================
  // CARD UNTUK ITEM (Makanan / Minuman)
  // ==========================================================
  Widget _plannerCard({
    required String title,
    required String image,
    required String type,
    required VoidCallback onTap,
    required VoidCallback onDelete,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            image,
            width: 55,
            height: 55,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(title),
        subtitle: Text(type),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
