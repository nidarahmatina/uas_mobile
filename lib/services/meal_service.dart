import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_model.dart';

class MealService {
  // Pastikan ada trailing slash di akhir
  final String baseUrl = "https://www.themealdb.com/api/json/v1/1/";

  // ===============================
  // 1. Ambil semua makanan
  // ===============================
  Future<List<Meal>> fetchMeals() async {
    final url = Uri.parse("${baseUrl}search.php?s=");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["meals"] == null) {
          print("RESULT: meals = null");
          return [];
        }

        return (data["meals"] as List)
            .map((json) => Meal.fromJson(json))
            .toList();
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR FETCHING MEALS: $e");
      throw Exception("Gagal memuat data makanan");
    }
  }

  // ===================================
  // 2. Pencarian makanan berdasarkan nama
  // ===================================
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse("${baseUrl}search.php?s=$query");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["meals"] == null) {
          print("RESULT: meals = null (no results)");
          return [];
        }

        return (data["meals"] as List)
            .map((json) => Meal.fromJson(json))
            .toList();
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR SEARCHING MEALS: $e");
      throw Exception("Gagal mencari data makanan");
    }
  }

  // ===============================
  // 3. Ambil daftar kategori makanan
  // ===============================
  Future<List<String>> fetchCategories() async {
    final url = Uri.parse("${baseUrl}list.php?c=list");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["meals"] == null) return [];

        return (data["meals"] as List)
            .map((json) => json["strCategory"] as String)
            .toList();
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR FETCHING CATEGORIES: $e");
      throw Exception("Gagal memuat kategori");
    }
  }

  // =====================================
  // 4. Ambil makanan berdasarkan kategori
  // =====================================
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse("${baseUrl}filter.php?c=$category");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["meals"] == null) {
          print("RESULT: meals = null (no category results)");
          return [];
        }

        return (data["meals"] as List).map((json) {
          return Meal(
            id: json["idMeal"]?.toString() ?? "",
            name: json["strMeal"] ?? "",
            category: category,
            area: "",
            instructions: "",
            thumbnail: json["strMealThumb"] ?? "",
            tags: null,
            youtube: null,
            ingredients: [],
          );
        }).toList();
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR FETCHING CATEGORY MEALS: $e");
      throw Exception("Gagal memuat makanan berdasarkan kategori");
    }
  }

  // ===============================
  // 5. Ambil detail makanan by ID
  // ===============================
  Future<Meal> fetchMealDetail(String id) async {
    final url = Uri.parse("${baseUrl}lookup.php?i=$id");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["meals"] == null) {
          print("RESULT: meals = null (detail not found)");
          throw Exception("Data detail tidak ditemukan");
        }

        return Meal.fromJson(data["meals"][0]);
      } else {
        throw Exception("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("ERROR FETCHING DETAIL: $e");
      throw Exception("Gagal memuat detail makanan");
    }
  }
}
