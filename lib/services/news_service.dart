import 'package:dio/dio.dart';

import 'package:newsify2/models/article_model.dart';

class NewsService {
  Future<List<ArticleModel>> getNews(String category) async {
    var response = await Dio().get(
      "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=746fa2831f884e1e99e9aa601a578c15",
    );
    List<dynamic> articles = response.data['articles'];
    List<ArticleModel> articlesModels = [];

    for (var item in articles) {
      articlesModels.add(
        ArticleModel(
          author: item['author'] ?? "No data",
          content: item['content'] ?? "No data",
          description: item['description'] ?? "No data",
          publishedAt: item['publishedAt'] ?? "No data",
          title: item['title'] ?? "No data",
          urlToImage:
              item['urlToImage'] ??
              "https://www.bing.com/th/id/OIP.SQOMCf7wp-hciCmo3Sr4OQHaHa?w=207&h=211&c=8&rs=1&qlt=90&r=0&o=6&dpr=1.6&pid=3.1&rm=2",
        ),
      );
    }
    return articlesModels;
  }
}
