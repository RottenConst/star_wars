import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/film/film_event.dart';
import 'package:star_wars/bloc/film/film_state.dart';
import 'package:star_wars/domain/usecase/get_film.dart';

class FilmBloc extends Bloc<FilmEvent, FilmState> {
  final GetFilms getFilms;

  FilmBloc(this.getFilms) : super(FilmInitial()) {
    on<LoadFilmEvent>(_onLoadFilms);
  }

  Future<void> _onLoadFilms(
    LoadFilmEvent event,
    Emitter<FilmState> emit,
  ) async {
    emit(FilmLoading());
    try {
      final films = await getFilms(filmUrls: event.filmUrls);
      emit(FilmLoaded(films: films));
    } catch (e) {
      emit(FilmError(e.toString()));
    }
  }
}
