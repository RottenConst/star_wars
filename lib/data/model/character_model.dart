import 'package:star_wars/domain/entities/character.dart';

class CharacterModel extends Character {
  const CharacterModel({
    required super.name,
    required super.height,
    required super.mass,
    required super.birthYear,
    required super.gender,
    required super.eyeColor,
    required super.hairColor,
    required super.skinColor,
    required super.filmUrls,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      name: json['name'],
      height: json['height'],
      mass: json['mass'],
      birthYear: json['birth_year'],
      gender: json['gender'],
      eyeColor: json['eye_color'],
      hairColor: json['hair_color'],
      skinColor: json['skin_color'],
      filmUrls: json['films'],
    );
  }

  Character toEntity() => Character(
    name: name,
    birthYear: birthYear,
    gender: gender,
    height: height,
    mass: mass,
    hairColor: hairColor,
    skinColor: skinColor,
    eyeColor: eyeColor,
    filmUrls: filmUrls,
  );
}
