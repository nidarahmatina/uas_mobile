import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../models/cocktail_model.dart';
import '../models/planner_item.dart';

class PlannerProvider extends ChangeNotifier {
  // Struktur penyimpanan:
  // {
  //   "2025-01-14": PlannerItem(meals: [...], drinks: [...])
  // }
  final Map<String, PlannerItem> _plans = {};

  Map<String, PlannerItem> get plans => _plans;

  // Format helper: ubah DateTime -> "yyyy-mm-dd"
  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  // Ambil rencana untuk tanggal tertentu
  PlannerItem getPlanForDate(DateTime date) {
    String key = _formatDate(date);
    return _plans[key] ?? PlannerItem(meals: [], drinks: []);
  }

  // Tambahkan menu makanan
  void addMeal(DateTime date, Meal meal) {
    String key = _formatDate(date);

    if (!_plans.containsKey(key)) {
      _plans[key] = PlannerItem(meals: [], drinks: []);
    }

    if (!_plans[key]!.meals.contains(meal)) {
      _plans[key]!.meals.add(meal);
      notifyListeners();
    }
  }

  // Tambahkan minuman
  void addDrink(DateTime date, Cocktail drink) {
    String key = _formatDate(date);

    if (!_plans.containsKey(key)) {
      _plans[key] = PlannerItem(meals: [], drinks: []);
    }

    if (!_plans[key]!.drinks.contains(drink)) {
      _plans[key]!.drinks.add(drink);
      notifyListeners();
    }
  }

  // Hapus makanan dari rencana
  void removeMeal(DateTime date, Meal meal) {
    String key = _formatDate(date);

    if (_plans.containsKey(key)) {
      _plans[key]!.meals.remove(meal);
      notifyListeners();
    }
  }

  // Hapus minuman dari rencana
  void removeDrink(DateTime date, Cocktail drink) {
    String key = _formatDate(date);

    if (_plans.containsKey(key)) {
      _plans[key]!.drinks.remove(drink);
      notifyListeners();
    }
  }

  // Hapus semua rencana di tanggal tertentu
  void clearDay(DateTime date) {
    String key = _formatDate(date);
    _plans.remove(key);
    notifyListeners();
  }
}
