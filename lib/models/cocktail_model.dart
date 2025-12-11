class Cocktail {
  final String id;
  final String name;
  final String thumbnail;

  // detail (nullable karena list.php tidak menyediakannya)
  final String? category;
  final String? instructions;
  final String? glass;
  final String? alcohol;
  final String? youtube;

  // parsed lists
  final List<String> ingredients;
  final List<String> measures;

  Cocktail({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.instructions,
    this.glass,
    this.alcohol,
    this.youtube,
    List<String>? ingredients,
    List<String>? measures,
  })  : ingredients = ingredients ?? [],
        measures = measures ?? [];

  /// Constructor untuk JSON singkat dari filter.php (list)
  factory Cocktail.fromListJson(Map<String, dynamic> json) {
    return Cocktail(
      id: json['idDrink']?.toString() ?? '',
      name: json['strDrink']?.toString() ?? '',
      thumbnail: json['strDrinkThumb']?.toString() ?? '',
      // detail kosong karena tidak tersedia di response list
    );
  }

  /// Constructor untuk JSON detail dari lookup.php / search.php
  factory Cocktail.fromDetailJson(Map<String, dynamic> json) {
    // parse ingredients & measures (1..15)
    final List<String> ings = [];
    final List<String> meas = [];

    for (int i = 1; i <= 15; i++) {
      final ing = json['strIngredient$i'];
      final m = json['strMeasure$i'];

      if (ing != null && ing.toString().trim().isNotEmpty) {
        ings.add(ing.toString().trim());
        meas.add((m ?? '').toString().trim());
      }
    }

    return Cocktail(
      id: json['idDrink']?.toString() ?? '',
      name: json['strDrink']?.toString() ?? '',
      thumbnail: json['strDrinkThumb']?.toString() ?? '',
      category: json['strCategory']?.toString(),
      instructions: json['strInstructions']?.toString(),
      glass: json['strGlass']?.toString(),
      alcohol: json['strAlcoholic']?.toString(),
      youtube: json['strVideo'] ?? json['strYoutube']?.toString(),
      ingredients: ings,
      measures: meas,
    );
  }
}
