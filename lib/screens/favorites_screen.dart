import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return favoritesProvider.favorites.isEmpty
        ? const Center(child: Text('Chưa có tin yêu thích nào'))
        : ListView.builder(
      itemCount: favoritesProvider.favorites.length,
      itemBuilder: (context, index) {
        final news = favoritesProvider.favorites[index];
        return NewsCard(
          news: news,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NewsDetailScreen(news: news),
            ),
          ),
        );
      },
    );
  }
}