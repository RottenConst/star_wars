import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/character/character_bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/bloc/character/character_state.dart';

class CharactersListView extends StatelessWidget {
  const CharactersListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharacterBloc, CharacterState>(
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            context.read<CharacterBloc>().add(LoadCharacterEvent());
          },
          child: switch (state) {
            CharacterInitial() => const Center(
              child: CircularProgressIndicator(),
            ),
            CharacterLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            CharacterLoaded(characters: final characters) => ListView.builder(
              itemCount: characters.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(characters[index].name),
                subtitle: Text(
                  'Рост: ${characters[index].height}, Вес: ${characters[index].mass}',
                ),
              ),
            ),
            CharacterError(message: final message) => Center(
              child: Text('Ошибка загрузки персонажей: $message'),
            ),
            _ => const Center(child: Text('Нету данных')),
          },
        );
      },
    );
  }
}
