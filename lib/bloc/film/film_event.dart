import 'package:equatable/equatable.dart';

abstract class FilmEvent extends Equatable {
  const FilmEvent();
}

class LoadFilmEvent extends FilmEvent {
  final List<String> filmUrls;

  const LoadFilmEvent({required this.filmUrls});

  @override
  List<Object?> get props => [filmUrls];
}
