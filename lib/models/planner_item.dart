import 'package:flutter/foundation.dart';
import 'meal_model.dart';
import 'cocktail_model.dart';

class PlannerItem {
  List<Meal> meals;
  List<Cocktail> drinks;

  PlannerItem({
    required this.meals,
    required this.drinks,
  });
}
