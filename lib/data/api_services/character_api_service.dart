import 'package:dio/dio.dart';

import '../../constant/strings.dart';
import '../models/character.dart';

class CharactersApiService {
  CharactersApiService([Dio? dio])
      : _dio = dio ??
            Dio(BaseOptions(
              baseUrl: baseUrl,
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
            ));

  final Dio _dio;

  /// Throws a [DioException] when the request fails.
  Future<CharacterPage> fetchCharacters(int page, {String name = ''}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        'character',
        queryParameters: {'page': page, if (name.isNotEmpty) 'name': name},
      );
      return CharacterPage.fromJson(response.data ?? const {});
    } on DioException catch (error) {
      // The API answers 404 when no character matches a search.
      if (name.isNotEmpty && error.response?.statusCode == 404) {
        return CharacterPage.empty;
      }
      rethrow;
    }
  }
}
