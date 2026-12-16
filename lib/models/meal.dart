class Meal {
  final String id;
  final String name;
  final String thumbnail;

  const Meal({required this.id, required this.name, required this.thumbnail});

  Meal.fromJson(Map<String, dynamic> json)
    : id = json['idMeal'],
      name = json['strMeal'],
      thumbnail = json['strMealThumb'];
}
