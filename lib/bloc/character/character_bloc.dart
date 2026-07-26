import 'package:bloc/bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/bloc/character/character_state.dart';
import 'package:star_wars/bloc/film/film_bloc.dart';
import 'package:star_wars/bloc/film/film_event.dart';
import 'package:star_wars/domain/usecase/get_characters.dart';

class CharacterBloc extends Bloc<CharacterEvent, CharacterState> {
  final GetCharacters getCharacters;
  final FilmBloc filmBloc;

  CharacterBloc(this.getCharacters, this.filmBloc) : super(CharacterInitial()) {
    on<LoadCharacterEvent>(_onLoadCharacters);
    on<LoadMoreCharacterEvent>(_onLoadMore);
    on<SearchCharactersEvent>(_onSearchCharacters);
    on<LoadFilmsEvent>(_onLoadFilms);
  }

  Future<void> _onLoadCharacters(
    LoadCharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    emit(CharacterLoading());
    try {
      final characters = await getCharacters(page: 1);
      final totalPages = await getCharacters.getTotalPages();

      emit(
        CharacterLoaded(
          characters: characters,
          currentPage: 1,
          totalPages: totalPages,
        ),
      );
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }

  Future<void> _onLoadMore(
    LoadMoreCharacterEvent event,
    Emitter<CharacterState> emit,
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

        emit(
          CharacterLoaded(
            characters: [...currentState.characters, ...newCharacters],
            currentPage: nextPage,
            totalPages: currentState.totalPages,
            searchTerm: currentState.searchTerm,
          ),
        );
      } catch (e) {
        emit(CharacterError(e.toString()));
      }
    }
  }

  Future<void> _onSearchCharacters(
    SearchCharactersEvent event,
    Emitter<CharacterState> emit,
  ) async {
    final currentState = state;
    if (currentState is CharacterLoaded) {
      emit(
        CharacterLoaded(
          characters: currentState.characters,
          currentPage: currentState.currentPage,
          totalPages: currentState.totalPages,
          searchTerm: event.searchTerm,
        ),
      );
    }
  }

  Future<void> _onLoadFilms(
    LoadFilmsEvent event,
    Emitter<CharacterState> emit,
  ) async {
    filmBloc.add(LoadFilmsEvent(filmUrls: event.filmUrls) as FilmEvent);
  }
}
