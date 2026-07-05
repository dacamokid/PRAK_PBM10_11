class WorkoutModel {
  final int id;
  final String title;
  final String category;
  final String description;

  WorkoutModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
  });

  factory WorkoutModel.fromJson(Map<String, dynamic> json) {
    return WorkoutModel(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      description: json['description'],
    );
  }
}