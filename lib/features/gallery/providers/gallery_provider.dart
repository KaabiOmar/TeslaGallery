import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../../core/env.dart';
import '../data/models/photo_model.dart';
import '../data/gallery_repository.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.baseUrl = "https://api.unsplash.com/";
  dio.options.headers = {
    "Authorization": "Client-ID ${Env.unsplashApiKey}",
    "Content-Type": "application/json",
  };
  return dio;
});

final galleryRepositoryProvider = Provider<GalleryRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return GalleryRepository(dio);
});

final galleryProvider = StateNotifierProvider<GalleryNotifier, AsyncValue<List<PhotoModel>>>(
      (ref) {
    final repo = ref.watch(galleryRepositoryProvider);
    return GalleryNotifier(repo);
  },
);

class GalleryNotifier extends StateNotifier<AsyncValue<List<PhotoModel>>> {
  final GalleryRepository _repository;
  int _page = 1;
  String _currentModel = "Tesla Model 3";
  bool _isFetching = false;
  bool _hasMore = true;
  final Map<String, List<PhotoModel>> _cache = {};

  GalleryNotifier(this._repository) : super(const AsyncValue.loading());

  Future<void> fetchPhotos({String? model}) async {
    if (_isFetching || !_hasMore) return;

    _isFetching = true;

    try {
      if (model != null && model != _currentModel) {
        _currentModel = model;
        _page = 1;
        _hasMore = true;

        if (_cache.containsKey(_currentModel)) {
          state = AsyncValue.data(_cache[_currentModel]!);
          _isFetching = false;
          return;
        } else {
          state = const AsyncValue.loading();
        }
      }

      final newPhotos = await _repository.fetchPhotos(
        query: _currentModel,
        page: _page,
      );

      if (newPhotos.isEmpty) {
        _hasMore = false;
        _isFetching = false;
        return;
      }

      final currentPhotos = state.value ?? [];
      final updatedPhotos = [...currentPhotos, ...newPhotos];

      state = AsyncValue.data(updatedPhotos);
      _cache[_currentModel] = updatedPhotos;

      _page++;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    } finally {
      _isFetching = false;
    }
  }
}