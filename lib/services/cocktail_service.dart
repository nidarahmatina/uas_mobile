import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cocktail_model.dart';

class CocktailService {
  final String baseUrl = "https://www.thecocktaildb.com/api/json/v1/1/";

  // ============================
  // FETCH CATEGORY
  // ============================
  Future<List<String>> fetchCategories() async {
    final url = Uri.parse("${baseUrl}list.php?c=list");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data['drinks'] == null) return [];
      return (data['drinks'] as List)
          .map((e) => e['strCategory']?.toString() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();
    }

    throw Exception("Gagal memuat kategori");
  }

  // ============================
  // FETCH COCKTAIL BY CATEGORY
  // ============================
  Future<List<Cocktail>> fetchCocktailsByCategory(String category) async {
    final url = Uri.parse("${baseUrl}filter.php?c=$category");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data['drinks'] == null) return [];
      return (data['drinks'] as List)
          .map((e) => Cocktail.fromListJson(e as Map<String, dynamic>))
          .toList();
    }

    throw Exception("Gagal memuat minuman");
  }

  // ============================
  // FETCH DETAIL MINUMAN
  // ============================
  Future<Cocktail> fetchCocktailDetail(String id) async {
    final url = Uri.parse("${baseUrl}lookup.php?i=$id");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data['drinks'] == null || (data['drinks'] as List).isEmpty) {
        throw Exception("Detail minuman tidak ditemukan");
      }
      return Cocktail.fromDetailJson(data['drinks'][0] as Map<String, dynamic>);
    }

    throw Exception("Gagal memuat detail minuman");
  }

  // ============================
  // SEARCH DRINK
  // ============================
  Future<List<Cocktail>> searchDrinks(String query) async {
    final url = Uri.parse("${baseUrl}search.php?s=$query");

    print("GET: $url"); // <-- LOG UNTUK VIDEO DEMO

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data['drinks'] == null) return [];
      return (data['drinks'] as List)
          .map((e) => Cocktail.fromDetailJson(e as Map<String, dynamic>))
          .toList();
    }

    throw Exception("Search error");
  }
}
