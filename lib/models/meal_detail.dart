class Ingredient {
  final String name;
  final String measure;

  const Ingredient({required this.name, required this.measure});
}

class MealDetail {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final String? youtubeUrl;
  final List<Ingredient> ingredients;

  const MealDetail({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];

    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (name != null && name.toString().trim().isNotEmpty) {
        ingredients.add(
          Ingredient(
            name: name.toString().trim(),
            measure: (measure ?? '').toString().trim(),
          ),
        );
      }
    }

    final youtube = json['strYoutube'];

    return MealDetail(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnail: json['strMealThumb'],
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtubeUrl: (youtube != null && youtube.toString().isNotEmpty)
          ? youtube
          : null,
      ingredients: ingredients,
    );
  }
}
