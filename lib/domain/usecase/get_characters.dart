import 'package:star_wars/domain/entities/character.dart';
import 'package:star_wars/domain/repository/character_repository.dart';

class GetCharacters {
  final CharacterRepository _repository;

  GetCharacters(this._repository);

  Future<List<Character>> call() async => await _repository.getCharacters();
}
