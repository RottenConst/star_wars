import 'package:equatable/equatable.dart';

class CharacterEvent extends Equatable {
  const CharacterEvent();

  @override
  List<Object?> get props => [];
}

class LoadCharacterEvent extends CharacterEvent {}

class LoadMoreCharacterEvent extends CharacterEvent {}

class SearchCharactersEvent extends CharacterEvent {
  final String searchTerm;

  const SearchCharactersEvent({required this.searchTerm});

  @override
  List<Object?> get props => [searchTerm];
}

class LoadFilmsEvent extends CharacterEvent {
  final List<String> filmUrls;

  const LoadFilmsEvent({required this.filmUrls});

  @override
  List<Object?> get props => [filmUrls];
}
