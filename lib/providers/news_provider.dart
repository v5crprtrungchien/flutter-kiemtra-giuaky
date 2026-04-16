import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../repositories/news_repository.dart';

class NewsProvider with ChangeNotifier {
  final NewsRepository _repository = NewsRepository();

  List<NewsModel> _newsList = [];
  List<NewsModel> get newsList => _newsList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Sửa thành public (bỏ dấu _)
  String? _errorMessage;
  String? get errorMessage => _errorMessage;     // ← Getter public

  Future<void> loadNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _newsList = await _repository.fetchNews();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<NewsModel> searchNews(String query) {
    if (query.isEmpty) return _newsList;
    return _newsList
        .where((news) =>
        news.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}