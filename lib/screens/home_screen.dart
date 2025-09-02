import 'package:flutter/material.dart';
import 'package:news_reader/models/article.dart';
import 'package:news_reader/services/news_service.dart';
import 'package:news_reader/screens/article_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final newsService = NewsService();
    final List<Article> articles = newsService.getArticles();

    return Scaffold(
      appBar: AppBar(
        title: const Text('For you'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings screen
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                Chip(label: Text('Top')),
                SizedBox(width: 10),
                Chip(label: Text('Technology')),
                SizedBox(width: 10),
                Chip(label: Text('Business')),
                SizedBox(width: 10),
                Chip(label: Text('Science')),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ArticleDetailScreen(article: article),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(article.source, style: Theme.of(context).textTheme.bodyMedium),
                              const SizedBox(height: 5),
                              Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
                              const SizedBox(height: 5),
                              Text(article.content, maxLines: 3, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Image.network(
                          'https://picsum.photos/200/300', // Placeholder image
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
