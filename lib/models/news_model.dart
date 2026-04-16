import 'package:intl/intl.dart';

class NewsModel {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime publishedAt;

  NewsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.publishedAt,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      title: json['title'],
      description: json['body'] ?? 'Không có mô tả',
      imageUrl: 'https://picsum.photos/id/${json['id']}/800/600',
      publishedAt: DateTime.now().subtract(Duration(days: json['id'] % 30)),
    );
  }

  String get formattedDate => DateFormat('dd/MM/yyyy HH:mm').format(publishedAt);
}