import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../controllers/favorites_controller.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final FavoritesController favController = FavoritesController();
  bool isFavorite = false;
  bool isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final Anime anime = ModalRoute.of(context)!.settings.arguments as Anime;
    final result = await favController.isFavorite(anime.id);
    setState(() {
      isFavorite = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // menerima data yang dikirim dari HomePage
    final Anime anime = ModalRoute.of(context)!.settings.arguments as Anime;

    return Scaffold(
      appBar: AppBar(
        title: Text(anime.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          isLoading
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : null,
                  ),
                  onPressed: () async {
                    setState(() {
                      isLoading = true;
                    });
                    await favController.toggleFavorite(anime);
                    setState(() {
                      isFavorite = !isFavorite;
                      isLoading = false;
                    });
                  },
                ),
        ],
      ),

      // isi halaman detail
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // poster anime
            Center(
              child: Image.network(
                anime.imageUrl,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // judul
            Text(
              anime.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // score
            Text(
              "Score: ${anime.score}",
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            // sinopsis
            const Text(
              "Synopsis:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              anime.synopsis,
              style: const TextStyle(fontSize: 15),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}