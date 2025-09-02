import 'package:flutter/material.dart';
import 'package:news_reader/models/article.dart';
import 'package:news_reader/services/bookmark_service.dart';
import 'package:news_reader/screens/article_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({Key? key}) : super(key: key);

  @override
  _BookmarksScreenState createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final BookmarkService _bookmarkService = BookmarkService();
  late Future<List<Article>> _bookmarkedArticles;

  @override
  void initState() {
    super.initState();
    _loadBookmarkedArticles();
  }

  void _loadBookmarkedArticles() {
    setState(() {
      _bookmarkedArticles = _bookmarkService.getBookmarkedArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Articles'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search saved articles',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Chip(label: Text('Date Saved')),
              Chip(label: Text('Title')),
            ],
          ),
          Expanded(
            child: FutureBuilder<List<Article>>(
              future: _bookmarkedArticles,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No bookmarked articles yet.'));
                } else {
                  final articles = snapshot.data!;
                  return ListView.builder(
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      final article = articles[index];
                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            'https://picsum.photos/200/300', // Placeholder image
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                          title: Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
                          subtitle: const Text('Saved on: 2024-07-26'), // Placeholder date
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ArticleDetailScreen(article: article),
                              ),
                            );
                            _loadBookmarkedArticles();
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
