import 'package:news_reader/models/article.dart';

class NewsService {
  final List<Article> _articles = [
    Article(
      title: 'Healthy Aging: Tips for a Long and Active Life',
      source: 'Global Health Times',
      content: 'Staying active, eating a balanced diet, and getting regular check-ups are key to healthy aging. This article explores simple lifestyle changes that can make a big difference.'
    ),
    Article(
      title: 'New Breakthrough in Renewable Energy',
      source: 'Tech Chronicle',
      content: 'Scientists have announced a major breakthrough in solar panel efficiency, potentially revolutionizing the renewable energy sector. The new technology is said to be 50% more efficient than current models.'
    ),
    Article(
      title: 'The Benefits of Gardening for Mental Health',
      source: 'Lifestyle Magazine',
      content: 'Gardening is not just about growing plants; it\'s a therapeutic activity that can reduce stress, improve mood, and provide a sense of accomplishment. Learn how to start your own small garden today.'
    ),
    Article(
      title: 'World Leaders Meet to Discuss Climate Change',
      source: 'World News Network',
      content: 'Leaders from around the globe are gathering this week for a summit on climate change, aiming to set new, more ambitious goals for reducing carbon emissions.'
    ),
  ];

  List<Article> getArticles() {
    return _articles;
  }
}
