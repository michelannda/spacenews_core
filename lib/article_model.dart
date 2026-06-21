class Article {
  final String title;
  final String imageUrl;
  final String summary;

  Article({
    required this.title,
    required this.imageUrl,
    required this.summary,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      imageUrl: json['image_url'] ?? '',
      summary: json['summary'] ?? '',
    );
  }
}