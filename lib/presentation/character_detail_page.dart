import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:star_wars/bloc/film/film_bloc.dart';
import 'package:star_wars/bloc/film/film_event.dart';
import 'package:star_wars/bloc/film/film_state.dart';
import 'package:star_wars/domain/entities/character.dart';

class CharacterDetailPage extends StatefulWidget {
  final Character character;

  const CharacterDetailPage({super.key, required this.character});

  @override
  State<CharacterDetailPage> createState() => _CharacterDetailPageState();
}

class _CharacterDetailPageState extends State<CharacterDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<FilmBloc>().add(
      LoadFilmEvent(filmUrls: widget.character.filmUrls ?? []),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.character.name),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Поделиться (не реализовано')),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FilmBloc, FilmState>(
        builder: (context, filmState) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    child: Text(
                      widget.character.name[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    widget.character.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow('Пол', widget.character.gender),
                          _buildInfoRow(
                            'Год рождения',
                            widget.character.birthYear,
                          ),
                          _buildInfoRow('Рост', widget.character.height),
                          _buildInfoRow('Вес', widget.character.mass),
                          _buildInfoRow(
                            'цвет волос',
                            widget.character.hairColor,
                          ),
                          _buildInfoRow('Цвет глаз', widget.character.eyeColor),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  if ((widget.character.filmUrls ?? []).isNotEmpty) ...[
                    const Text(
                      'Фильмы',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (filmState is FilmLoading) ...[
                      const Center(child: CircularProgressIndicator()),
                    ] else if (filmState is FilmLoaded) ...[
                      ...filmState.films.map(
                        (film) => ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.secondaryContainer,
                            child: Text(
                              film.episodeId,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(film.title),
                        ),
                      ),
                    ] else if (filmState is FilmError) ...[
                      ListTile(
                        title: Text(
                          'Ошибка загрузки фильмов: ${filmState.message}',
                        ),
                        leading: const Icon(Icons.error),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label: ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value.isEmpty ? 'Неизвестно' : value)),
        ],
      ),
    );
  }
}
