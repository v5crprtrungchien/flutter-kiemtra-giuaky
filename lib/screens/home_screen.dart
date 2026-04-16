import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NewsProvider>(context, listen: false).loadNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    final newsProvider = Provider.of<NewsProvider>(context);

    return RefreshIndicator(
      onRefresh: () => newsProvider.loadNews(),
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Tin tức hôm nay'),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.blue.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  labelText: 'Tìm kiếm tin tức...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
          if (newsProvider.isLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
          if (newsProvider.errorMessage != null) // ← Đã sửa
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 60,
                        color: Colors.red.shade400),
                    const SizedBox(height: 16),
                    Text(
                      'Lỗi: ${newsProvider.errorMessage}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => newsProvider.loadNews(),
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            ),
          if (!newsProvider.isLoading && newsProvider.errorMessage == null)
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final news = newsProvider.searchNews(
                      _searchController.text)[index];
                  return NewsCard(
                    news: news,
                    onTap: () =>
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => NewsDetailScreen(news: news)),
                        ),
                  );
                },
                childCount: newsProvider
                    .searchNews(_searchController.text)
                    .length,
              ),
            ),
        ],
      ),
    );
  }
}