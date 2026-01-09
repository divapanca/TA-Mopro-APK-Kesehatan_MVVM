class UserProfile {
  final String name;
  final String gender;
  final int? age;
  final double? height;
  final double? weight;
  
  UserProfile({
    required this.name,
    required this.gender,
    this.age,
    this.height,
    this.weight,
  });
  
  Map<String, dynamic> toJson() => {
    'name': name,
    'gender': gender,
    'age': age,
    'height': height,
    'weight': weight,
  };
}