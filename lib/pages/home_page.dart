import 'package:flutter/material.dart';
import '../controllers/anime_controller.dart';
import '../models/anime_model.dart';
import 'favorites_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AnimeController animeController = AnimeController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    animeController.fetchTopAnime();
  }

  @override
  Widget build(BuildContext context) {
    // halaman utama berisi list anime
    final Widget homeContent = ValueListenableBuilder<bool>(
      valueListenable: animeController.isLoading,
      builder: (context, loading, _) {
        if (loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return ValueListenableBuilder<List<Anime>>(
          valueListenable: animeController.animeList,
          builder: (context, animes, _) {
            return ListView.builder(
              itemCount: animes.length,
              itemBuilder: (context, index) {
                final anime = animes[index];

                return ListTile(
                  leading: Image.network(
                    anime.imageUrl,
                    width: 50,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  title: Text(anime.title),
                  subtitle: Text("Score: ${anime.score}"),
                  onTap: () {
                    Navigator.pushNamed(context, '/detail', arguments: anime);
                  },
                );
              },
            );
          },
        );
      },
    );

    // daftar halaman berdasarkan nav index
    final List<Widget> pages = [
      homeContent, // Beranda (list anime)
      const FavoritesPage(), // Favorit
      const ProfilePage(), // Profil
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Top Anime")),
      body: pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorit"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
