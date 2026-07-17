import 'package:bloc/bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/bloc/character/character_state.dart';
import 'package:star_wars/domain/usecase/get_characters.dart';

class CharacterBloc extends Bloc<CharacterEvent, CharacterState> {
  final GetCharacters getCharacters;

  CharacterBloc(this.getCharacters) : super(CharacterInitial()) {
    on<LoadCharacterEvent>(_onLoadCharacters);
    on<LoadMoreCharacterEvent>(_onLoadMore);
  }

  Future<void> _onLoadCharacters(
    LoadCharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    emit(CharacterLoading());
    try {
      final characters = await getCharacters(page: 1);
      final totalPages = await getCharacters.getTotalPages();

      emit(CharacterLoaded(
          characters: characters,
          currentPage: 1,
          totalPages: totalPages
      ));
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }

  Future<void> _onLoadMore(
      LoadMoreCharacterEvent event,
      Emitter<CharacterState> emit
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      if (currentState.totalPages != null &&
          currentState.currentPage >= currentState.totalPages!) {
        return; // больше страниц нет
      }

      emit(CharacterLoadingMore());
      try {
        final nextPage = currentState.currentPage + 1;
        final newCharacters = await getCharacters(page: nextPage);

        emit(CharacterLoaded(
            characters: [...currentState.characters, ...newCharacters],
            currentPage: nextPage,
            totalPages: currentState.totalPages
        ));
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }
}
