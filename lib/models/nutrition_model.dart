class NutritionModel {
  final int id;
  final String title;
  final int calories;
  final String description;

  NutritionModel({
    required this.id,
    required this.title,
    required this.calories,
    required this.description,
  });

  factory NutritionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return NutritionModel(
      id: json['id'],
      title: json['title'],
      calories: json['calories'],
      description: json['description'],
    );
  }
}