import 'package:dio/dio.dart';
import 'models/photo_model.dart';

class GalleryRepository {
  final Dio dio;

  GalleryRepository(this.dio);

  Future<List<PhotoModel>> fetchPhotos({required String query, int page = 1}) async {
    final response = await dio.get(
      "/search/photos",
      queryParameters: {
        "query": query,
        "page": page,
        "per_page": 20,
      },
    );

    final results = response.data['results'] as List<dynamic>;
    return results.map((json) => PhotoModel.fromJson(json)).toList();
  }
}
