import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:star_wars/domain/entities/character.dart';

class CharacterDataSourceRemoteImpl {
  static const String _baseUrl = 'https://swapi.dev/api/people/';

  final Dio _dio;

  CharacterDataSourceRemoteImpl({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: _baseUrl,
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (kDebugMode) {
            print('Request: ${options.method} ${options.uri}');
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (kDebugMode) {
            print('Error: ${e.response?.statusCode ?? 'unknow'}');
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<List<Character>> getCharacters() async {
    try {
      final response = await _dio.get('');

      if (response.statusCode == 200) {
        final data = response.data;
        final List result = data['results'] ?? [];

        return result.map((json) => Character.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load characters: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load characters: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load characters: $e');
    }
  }
}
