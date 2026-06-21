import 'dart:convert';

import 'package:http/http.dart' as http;

import 'article_model.dart';

class ApiService {
  static const String url =
      "https://api.spaceflightnewsapi.net/v4/articles/?limit=20";

  Future<List<ArticleModel>> getArticles() async {
    try {
      final response =
          await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data =
            jsonDecode(response.body);

        List articles =
            data["results"];

        return articles
            .map(
              (e) => ArticleModel.fromJson(
                e,
              ),
            )
            .toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }
}