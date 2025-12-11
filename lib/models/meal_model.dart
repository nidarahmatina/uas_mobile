class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? tags;
  final String? youtube;

  // ➕ Tambahan baru
  final List<Map<String, String>> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    this.tags,
    this.youtube,
    required this.ingredients,
  });

  // ========== Extract Ingredients Function ==========
  static List<Map<String, String>> extractIngredients(Map<String, dynamic> json) {
    List<Map<String, String>> list = [];

    for (int i = 1; i <= 20; i++) {
      String ingredient = json["strIngredient$i"] ?? "";
      String measure = json["strMeasure$i"] ?? "";

      if (ingredient.trim().isNotEmpty && ingredient != "null") {
        list.add({
          "ingredient": ingredient,
          "measure": measure,
        });
      }
    }

    return list;
  }

  // ========== JSON to Model ==========
  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      tags: json['strTags'],
      youtube: json['strYoutube'],
      ingredients: extractIngredients(json), // 👈 Tambahkan ini
    );
  }
}
