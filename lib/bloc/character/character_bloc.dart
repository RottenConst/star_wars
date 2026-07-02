import 'package:bloc/bloc.dart';
import 'package:star_wars/bloc/character/character_event.dart';
import 'package:star_wars/bloc/character/character_state.dart';
import 'package:star_wars/domain/usecase/get_characters.dart';

class CharacterBloc extends Bloc<CharacterEvent, CharacterState> {
  final GetCharacters getCharacters;

  CharacterBloc(this.getCharacters) : super(CharacterInitial()) {
    on<LoadCharacterEvent>(_onLoadCharacters);
  }

  Future<void> _onLoadCharacters(
    LoadCharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    emit(CharacterLoading());
    try {
      final characters = await getCharacters();
      emit(CharacterLoaded(characters));
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }
}
