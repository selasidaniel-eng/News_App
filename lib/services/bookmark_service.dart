import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:news_reader/models/article.dart';

class BookmarkService {
  Future<List<Article>> getBookmarkedArticles() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarkedArticlesJson = prefs.getStringList('bookmarked_articles') ?? [];
    return bookmarkedArticlesJson.map((json) => Article.fromJson(jsonDecode(json))).toList();
  }

  Future<void> bookmarkArticle(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarkedArticlesJson = prefs.getStringList('bookmarked_articles') ?? [];
    bookmarkedArticlesJson.add(jsonEncode(article.toJson()));
    await prefs.setStringList('bookmarked_articles', bookmarkedArticlesJson);
  }

  Future<void> unbookmarkArticle(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> bookmarkedArticlesJson = prefs.getStringList('bookmarked_articles') ?? [];
    bookmarkedArticlesJson.removeWhere((json) => Article.fromJson(jsonDecode(json)).title == article.title);
    await prefs.setStringList('bookmarked_articles', bookmarkedArticlesJson);
  }

  Future<bool> isBookmarked(Article article) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> bookmarkedArticlesJson = prefs.getStringList('bookmarked_articles') ?? [];
    return bookmarkedArticlesJson.any((json) => Article.fromJson(jsonDecode(json)).title == article.title);
  }
}
