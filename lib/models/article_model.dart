class ArticleModel {
  String author;
  String title;
  String description;
  String urlToImage;
  String publishedAt;
  String content;
  ArticleModel({
    required this.author,
    required this.content,
    required this.description,
    required this.publishedAt,
    required this.title,
    required this.urlToImage,
  });
}
