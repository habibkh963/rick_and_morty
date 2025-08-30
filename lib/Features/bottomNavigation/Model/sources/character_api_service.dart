import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';

import '../../../../Shared/Data/remote/base_url.dart';
import '../../../../Shared/Data/remote/dio_helper.dart';
import '../../../../Shared/model/error_message.dart';
import '../Home_page_model.dart' as models;

class CharacterApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Config.rickAndMortyBaseURL,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  static Future<Either<Object, models.Home>> getCharacters({
    int page = 1,
    String? name,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {'page': page};
      if (name != null && name.isNotEmpty) {
        queryParams['name'] = name;
      }

      final response = await _dio.get(
        'character',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;

        final transformedData = {
          'characters': data,
          'episodes': {'results': []},
          'locations': {'results': []},
        };

        final home = models.Home.fromJson(transformedData);
        return Right(home);
      } else {
        return Left(ErrorMessage(message: 'Failed to fetch characters'));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return Left(ErrorMessage(message: 'No characters found'));
      }
      return Left(ErrorMessage(message: e.message ?? 'Network error'));
    } catch (e) {
      return Left(ErrorMessage(message: 'Unexpected error occurred'));
    }
  }

  static Future<Either<Object, List<models.Results>>> searchCharacters(
    String name,
  ) async {
    try {
      final response = await _dio.get(
        'character',
        queryParameters: {'name': name},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final List<dynamic> results = data['results'] ?? [];

        final characters =
            results.map((json) => models.Results.fromJson(json)).toList();
        return Right(characters);
      } else {
        return Left(ErrorMessage(message: 'Failed to search characters'));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return Left(ErrorMessage(message: 'No characters found'));
      }
      return Left(ErrorMessage(message: e.message ?? 'Network error'));
    } catch (e) {
      return Left(ErrorMessage(message: 'Unexpected error occurred'));
    }
  }
}
