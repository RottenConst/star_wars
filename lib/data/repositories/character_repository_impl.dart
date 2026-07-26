import 'package:star_wars/data/datasources/character_datasource_remote_impl.dart';
import 'package:star_wars/domain/entities/character.dart';
import 'package:star_wars/domain/entities/film.dart';
import 'package:star_wars/domain/repository/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterDataSourceRemoteImpl dataSource;

  CharacterRepositoryImpl(this.dataSource);

  @override
  Future<List<Character>> getCharacters({int page = 1}) async {
    return await dataSource.getCharacters(page: page);
  }

  @override
  Future<List<Film>> getFilms(List<String> filmUrls) async {
    return dataSource.getFilms(filmUrls);
  }
}
