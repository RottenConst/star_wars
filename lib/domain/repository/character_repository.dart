import 'package:star_wars/domain/entities/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters();
}
