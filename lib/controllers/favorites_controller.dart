import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/anime_model.dart';

class FavoritesController {
  final String favoritesKey = "favorite_animes";

  /// Ambil daftar anime favorit
  Future<List<Anime>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(favoritesKey);

    if (jsonString == null) return [];

    List decoded = jsonDecode(jsonString);
    return decoded.map((item) => Anime.fromJson(item)).toList();
  }

  /// Cek apakah anime sudah jadi favorit
  Future<bool> isFavorite(int id) async {
    final favorites = await getFavorites();
    return favorites.any((anime) => anime.id == id);
  }

  /// Tambah anime ke favorit
  Future<void> addFavorite(Anime anime) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.add(anime);

    String jsonString = jsonEncode(
      favorites.map((item) => {
        "mal_id": item.id,
        "title": item.title,
        "images": {
          "jpg": {"image_url": item.imageUrl}
        },
        "score": item.score,
        "synopsis": item.synopsis,
      }).toList(),
    );

    await prefs.setString(favoritesKey, jsonString);
  }

  /// Hapus anime dari favorit
  Future<void> removeFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.removeWhere((anime) => anime.id == id);

    String jsonString = jsonEncode(
      favorites.map((item) => {
        "mal_id": item.id,
        "title": item.title,
        "images": {
          "jpg": {"image_url": item.imageUrl}
        },
        "score": item.score,
        "synopsis": item.synopsis,
      }).toList(),
    );

    await prefs.setString(favoritesKey, jsonString);
  }

  /// Toggle: jika belum favorit → tambah, jika sudah → hapus
  Future<void> toggleFavorite(Anime anime) async {
    if (await isFavorite(anime.id)) {
      await removeFavorite(anime.id);
    } else {
      await addFavorite(anime);
    }
  }
}

