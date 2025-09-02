import 'package:flutter/material.dart';
import 'package:news_reader/models/article.dart';
import 'package:news_reader/services/bookmark_service.dart';
import 'package:flutter_tts/flutter_tts.dart';

class ArticleDetailScreen extends StatefulWidget {
  final Article article;

  const ArticleDetailScreen({Key? key, required this.article}) : super(key: key);

  @override
  _ArticleDetailScreenState createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  double _fontSize = 18.0;
  final FlutterTts _flutterTts = FlutterTts();
  final BookmarkService _bookmarkService = BookmarkService();
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _flutterTts.setLanguage("en-US");
    _checkIfBookmarked();
  }

  void _checkIfBookmarked() async {
    final isBookmarked = await _bookmarkService.isBookmarked(widget.article);
    setState(() {
      _isBookmarked = isBookmarked;
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.article.source),
        actions: [
          IconButton(
            icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () async {
              if (_isBookmarked) {
                await _bookmarkService.unbookmarkArticle(widget.article);
              } else {
                await _bookmarkService.bookmarkArticle(widget.article);
              }
              _checkIfBookmarked();
            },
          ),
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: () => _speak(widget.article.content),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.article.title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: _fontSize + 4),
              ),
              const SizedBox(height: 20),
              Text(
                widget.article.content,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: _fontSize),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Font Size:'),
                  Slider(
                    value: _fontSize,
                    min: 14.0,
                    max: 32.0,
                    divisions: 6,
                    label: _fontSize.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _fontSize = value;
                      });
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
