import 'package:star_wars/data/datasources/character_datasource_remote_impl.dart';
import 'package:star_wars/domain/entities/character.dart';
import 'package:star_wars/domain/repository/character_repository.dart';

class GetCharacters {
  final CharacterRepository repository;
  final CharacterDataSourceRemoteImpl? dataSource;

  GetCharacters(this.repository, {this.dataSource});

  Future<List<Character>> call({int page = 1}) async {
    return await repository.getCharacters(page: page);
  }

  Future<int> getTotalPages() async {
    if (dataSource == null) return 0;
    return await dataSource!.getTotalPages();
  }
}
