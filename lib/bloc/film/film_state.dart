import 'package:equatable/equatable.dart';
import 'package:star_wars/domain/entities/film.dart';

abstract class FilmState extends Equatable {
  const FilmState();

  @override
  List<Object?> get props => [];
}

class FilmInitial extends FilmState {}

class FilmLoading extends FilmState {}

class FilmLoaded extends FilmState {
  final List<Film> films;

  const FilmLoaded({required this.films});

  @override
  List<Object?> get props => [films];
}

class FilmError extends FilmState {
  final String message;

  const FilmError(this.message);

  @override
  List<Object?> get props => [message];
}
