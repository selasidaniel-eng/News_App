class Article {
  final String title;
  final String content;
  final String source;

  Article({
    required this.title,
    required this.content,
    required this.source,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'source': source,
      };

  static Article fromJson(Map<String, dynamic> json) => Article(
        title: json['title'],
        content: json['content'],
        source: json['source'],
      );
}
