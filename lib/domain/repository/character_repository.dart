import 'package:star_wars/domain/entities/character.dart';
import 'package:star_wars/domain/entities/film.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters({int page = 1});
  Future<List<Film>> getFilms(List<String> urls);
}
