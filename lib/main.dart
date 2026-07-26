import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/character/character_bloc.dart';
import 'package:star_wars/bloc/film/film_bloc.dart';
import 'package:star_wars/injection_container.dart';
import 'package:star_wars/presentation/characters_list_view.dart';

void main() {
  setupLocator();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<CharacterBloc>()),
        BlocProvider(create: (_) => getIt<FilmBloc>()),
      ],
      child: MaterialApp(home: CharactersListView()),
    );
  }
}
