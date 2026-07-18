class Character {
  final String name;
  final String birthYear;
  final String gender;
  final String height;
  final String mass;
  final String hairColor;
  final String skinColor;
  final String eyeColor;

  const Character({
    required this.name,
    required this.birthYear,
    required this.gender,
    required this.height,
    required this.mass,
    required this.hairColor,
    required this.skinColor,
    required this.eyeColor,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] ?? '',
      birthYear: json['birthYear'] ?? '',
      gender: json['gender'] ?? '',
      height: json['height'] ?? '',
      mass: json['mass'] ?? '',
      hairColor: json['hairColor'] ?? '',
      skinColor: json['skinColor'] ?? '',
      eyeColor: json['eyeColor'] ?? '',
    );
  }

  Map<String, String> get fields {
    return {
      'name': name,
      'gender': gender,
      'birthYear': birthYear,
      'height': height,
      'mass': mass
    };
  }
}
