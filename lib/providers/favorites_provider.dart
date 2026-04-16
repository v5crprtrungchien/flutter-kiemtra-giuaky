import 'package:flutter/material.dart';
import '../models/news_model.dart';

class FavoritesProvider with ChangeNotifier {
  final List<NewsModel> _favorites = [];

  List<NewsModel> get favorites => _favorites;

  void toggleFavorite(NewsModel news) {
    if (_favorites.any((item) => item.id == news.id)) {
      _favorites.removeWhere((item) => item.id == news.id);
    } else {
      _favorites.add(news);
    }
    notifyListeners();
  }

  bool isFavorite(NewsModel news) {
    return _favorites.any((item) => item.id == news.id);
  }
}