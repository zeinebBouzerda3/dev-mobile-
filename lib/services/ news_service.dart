import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String _url = 'https://api.github.com/search/repositories?q=language:dart&sort=stars&order=desc';

  Future<List<Article>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List items = data['items'];

        return items.map((repo) {
          return Article(
            title: repo['name'].toString().toUpperCase(),
            description: repo['description'] ?? "Projet d'ingénierie logicielle sans description.",
            urlToImage: repo['owner']['avatar_url'],
            url: repo['html_url'],
          );
        }).toList();
      } else {
        throw Exception("Erreur de connexion à l'API GitHub");
      }
    } catch (e) {
      return [];
    }
  }
}