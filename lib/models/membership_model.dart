class MembershipModel {
  final int id;
  final String name;
  final String duration;
  final int price;

  MembershipModel({
    required this.id,
    required this.name,
    required this.duration,
    required this.price,
  });

  factory MembershipModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return MembershipModel(
      id: json['id'],
      name: json['name'],
      duration: json['duration'],
      price: json['price'],
    );
  }
}