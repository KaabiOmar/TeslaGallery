import 'package:dio/dio.dart';
import '../../../core/env.dart';

class UnsplashApi {
  final Dio _dio;

  UnsplashApi()
      : _dio = Dio(
    BaseOptions(
      baseUrl: "https://api.unsplash.com",
      headers: {
        "Authorization": "Client-ID ${Env.unsplashApiKey}",
      },
    ),
  );

  Future<List<Map<String, dynamic>>> fetchTeslaPhotos({
    required String model,
    required int page,
    required int perPage,
  }) async {
    final response = await _dio.get(
      '/search/photos',
      queryParameters: {
        'query': 'Tesla $model',
        'page': page,
        'per_page': perPage,
      },
    );

    final data = response.data['results'] as List;
    return List<Map<String, dynamic>>.from(data);
  }
}
