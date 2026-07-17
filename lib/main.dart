import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/character/character_bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/data/datasources/character_datasource_remote_impl.dart';
import 'package:star_wars/data/repositories/character_repository_impl.dart';
import 'package:star_wars/domain/usecase/get_characters.dart';
import 'package:star_wars/presentation/characters_list_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dataSource = CharacterDataSourceRemoteImpl();
    final repository = CharacterRepositoryImpl(dataSource);
    final getCharacters = GetCharacters(repository, dataSource: dataSource);

    return BlocProvider(
      create: (_) => CharacterBloc(getCharacters)..add(LoadCharacterEvent()),
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: const Text('Star Wars')),
          body: CharactersListView(),
        ),
      ),
    );
  }
}
