import 'package:equatable/equatable.dart';
import 'package:star_wars/domain/entities/character.dart';

abstract class CharacterState extends Equatable {
  const CharacterState();

  @override
  List<Object?> get props => [];
}

class CharacterInitial extends CharacterState {}

class CharacterLoading extends CharacterState {}

class CharacterLoaded extends CharacterState {
  final List<Character> characters;
  final int currentPage;
  final int? totalPages;

  const CharacterLoaded({
    required this.characters,
    required this.currentPage,
    this.totalPages,
  });

  @override
  List<Object?> get props => [characters, currentPage, totalPages];

  CharacterLoaded copyWith({
    List<Character>? characters,
    int? currentPage,
    int? totalPages,
  }) {
    return CharacterLoaded(
        characters: characters ?? this.characters,
        currentPage: currentPage ?? this.currentPage,
        totalPages: totalPages ?? this.totalPages
    );
  }
}

class CharacterLoadingMore extends CharacterState {}

class CharacterError extends CharacterState {
  final String message;

  const CharacterError(this.message);

  @override
  List<Object?> get props => [message];
}
