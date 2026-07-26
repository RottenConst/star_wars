import 'package:star_wars/domain/entities/film.dart';
import 'package:star_wars/domain/repository/character_repository.dart';

class GetFilms {
  final CharacterRepository repository;

  GetFilms(this.repository);

  Future<List<Film>> call({required List<String> filmUrls}) async {
    return repository.getFilms(filmUrls);
  }
}
