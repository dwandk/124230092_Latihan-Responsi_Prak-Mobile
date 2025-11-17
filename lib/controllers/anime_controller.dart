import 'package:flutter/foundation.dart';
import '../models/anime_model.dart';
import '../repositories/anime_repository.dart';

class AnimeController {
  final AnimeRepository _animeRepository = AnimeRepository();

  final ValueNotifier<List<Anime>> animeList = ValueNotifier([]);
  final ValueNotifier<bool> isLoading = ValueNotifier(false);
  String? errorMessage;

  /// AMBIL DATA LIST TOP ANIME
  Future<void> fetchTopAnime() async {
    try {
      isLoading.value = true;
      errorMessage = null;

      final result = await _animeRepository.fetchTopAnime();
      animeList.value = result;

    } catch (e) {
      errorMessage = "Gagal memuat data anime";
    } finally {
      isLoading.value = false;
    }
  }

  /// AMBIL DETAIL ANIME
  Future<Anime?> fetchAnimeDetail(int id) async {
    try {
      return await _animeRepository.fetchAnimeDetail(id);
    } catch (e) {
      return null;
    }
  }
}