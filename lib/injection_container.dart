import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:star_wars/bloc/character/character_bloc.dart';
import 'package:star_wars/bloc/film/film_bloc.dart';
import 'package:star_wars/data/datasources/character_datasource_remote_impl.dart';
import 'package:star_wars/data/repositories/character_repository_impl.dart';
import 'package:star_wars/domain/usecase/get_characters.dart';
import 'package:star_wars/domain/usecase/get_film.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerSingleton<Dio>(
    Dio(BaseOptions(baseUrl: 'https://swapi.dev/api/')),
  );

  getIt.registerSingleton<CharacterDataSourceRemoteImpl>(
    CharacterDataSourceRemoteImpl(),
  );

  getIt.registerSingleton<CharacterRepositoryImpl>(
    CharacterRepositoryImpl(getIt<CharacterDataSourceRemoteImpl>()),
  );

  getIt.registerSingleton<GetCharacters>(
    GetCharacters(
      getIt<CharacterRepositoryImpl>(),
      dataSource: getIt<CharacterDataSourceRemoteImpl>(),
    ),
  );

  getIt.registerSingleton<GetFilms>(GetFilms(getIt<CharacterRepositoryImpl>()));

  getIt.registerSingleton<FilmBloc>(FilmBloc(getIt<GetFilms>()));

  getIt.registerSingleton<CharacterBloc>(
    CharacterBloc(getIt<GetCharacters>(), getIt<FilmBloc>()),
  );
}
