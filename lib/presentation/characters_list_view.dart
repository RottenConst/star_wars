import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/character/character_bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/bloc/character/character_state.dart';
import 'package:star_wars/domain/entities/character.dart';

class CharactersListView extends StatefulWidget {
  const CharactersListView({super.key});

  @override
  State<CharactersListView> createState() => _CharactersListViewState();
}

class _CharactersListViewState extends State<CharactersListView> {
  late final ScrollController _scrollController;
  List<Character> _lastCharacters = [];

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // прокрутка до конца списка
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CharacterBloc>().add(LoadMoreCharacterEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharacterBloc, CharacterState>(
      builder: (context, state) {
        final characters = (state is CharacterLoaded)
            ? state.characters
            : _lastCharacters;

        if (state is CharacterLoaded && _lastCharacters != state.characters) {
          _lastCharacters = List.of(state.characters);
        }

        return ListView.separated(
          controller: _scrollController,
          itemCount: (state is CharacterLoadingMore)
              ? characters.length + 1
              : characters.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            // Загрузка следующей страницы
            if (state is CharacterLoadingMore &&
                index == characters.length) {
              return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
              );
            }

            if (index >= characters.length) {
              return const SizedBox.shrink();
            }

            final character = characters[index];
            return ListTile(
              title: Text(character.name),
              subtitle: Text('Рост: ${character.height}, Вес: ${character.mass}')
            );
          },
        );
      },
    );
  }
}
