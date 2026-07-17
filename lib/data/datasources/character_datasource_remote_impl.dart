import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:star_wars/domain/entities/character.dart';

class CharacterDataSourceRemoteImpl {
  static const String _baseUrl = 'https://swapi.dev/api/people/';

  final Dio _dio;

  CharacterDataSourceRemoteImpl({Dio? dio})
    : _dio = dio ?? Dio(BaseOptions(baseUrl: _baseUrl)) {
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

  Future<Map<String, dynamic>> getCharactersRaw({int page = 1}) async {
    try {
      final response = await _dio.get('?page=$page');

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('HTTP error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Character>> getCharacters({int page = 1}) async {
    final data = await getCharactersRaw(page: page);
    final result = List.from(data['results'] ?? []);
    return result.map((json) => Character.fromJson(json)).toList();
  }

  Future<int> getTotalPages() async {
    final firstPageData = await getCharactersRaw(page: 1);
    final count = firstPageData['count'] as int?;
    if (count == null || count <= 0) return 0;

    const pageSize = 10;
    return (count / pageSize).ceil();
  }
}
