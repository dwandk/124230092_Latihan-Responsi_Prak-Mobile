import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class AnimeRepository {
  final String baseUrl = "https://api.jikan.moe/v4/top/anime";

  /// Mengambil list anime dari API Jikan
  Future<List<Anime>> fetchTopAnime() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      final List data = body['data'];

      // Convert JSON ke model Anime
      return data.map((json) => Anime.fromJson(json)).toList();
    } else {
      throw Exception("Gagal mengambil data anime");
    }
  }

  /// (Opsional) Ambil detail anime berdasarkan ID
  Future<Anime> fetchAnimeDetail(int id) async {
    final response =
        await http.get(Uri.parse("https://api.jikan.moe/v4/anime/$id"));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final data = body['data'];
      return Anime.fromJson(data);
    } else {
      throw Exception("Gagal mengambil detail anime");
    }
  }
}
