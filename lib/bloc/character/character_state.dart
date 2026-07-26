import 'package:equatable/equatable.dart';
import 'package:star_wars/domain/entities/character.dart';
import 'package:star_wars/domain/entities/film.dart';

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
  final String searchTerm;

  const CharacterLoaded({
    required this.characters,
    required this.currentPage,
    this.totalPages,
    this.searchTerm = '',
  });

  @override
  List<Object?> get props => [...super.props, searchTerm];

  CharacterLoaded copyWith({
    List<Character>? characters,
    int? currentPage,
    int? totalPages,
    String? searchTerm,
  }) {
    return CharacterLoaded(
      characters: characters ?? this.characters,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      searchTerm: searchTerm ?? this.searchTerm,
    );
  }

  List<Character> get filteredCharacters {
    if (searchTerm.isEmpty) return characters;
    final term = searchTerm.toLowerCase().trim();
    return characters.where((c) {
      final fields = c.fields;
      return fields.values.any((field) => field.toLowerCase().contains(term));
    }).toList();
  }
}

class CharacterSearching extends CharacterState {
  final String searchTerm;

  const CharacterSearching({required this.searchTerm});

  @override
  List<Object?> get props => [searchTerm];
}

class CharacterLoadingMore extends CharacterState {}

class CharacterError extends CharacterState {
  final String message;
  final String? context;

  const CharacterError(this.message, {this.context});

  @override
  List<Object?> get props => [message, context];
}

class CharacterFilmsLoading extends CharacterState {}

class CharacterFilmsLoaded extends CharacterState {
  final List<Film> films;

  const CharacterFilmsLoaded({required this.films});

  CharacterLoaded copyWithOriginal() {
    throw UnsupportedError('Use original state handling');
  }
}
