import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../models/cocktail_model.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<dynamic> _favorites = [];

  List<dynamic> get favorites => _favorites;

  bool isFavorite(dynamic item) {
    return _favorites.any((x) => _isSame(x, item));
  }

  void toggleFavorite(dynamic item) {
    if (isFavorite(item)) {
      _favorites.removeWhere((x) => _isSame(x, item));
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }

  bool _isSame(dynamic a, dynamic b) {
    if (a is Meal && b is Meal) return a.id == b.id;
    if (a is Cocktail && b is Cocktail) return a.id == b.id;
    return false;
  }
}
