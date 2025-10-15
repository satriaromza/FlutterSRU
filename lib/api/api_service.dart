import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/article_model.dart';

class NewsApiService {
  static const String _apiKey = "81480cb33ef642d08372f7a5cd2a8071";
  static const String _baseUrl = "https://newsapi.org/v2/top-headlines";

  Future<List<Article>> fetchArticles({String country = 'id'}) async {
    final response =
        await http.get(Uri.parse('$_baseUrl?country=$country&apiKey=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      if (json['status'] == 'ok') {
        List<dynamic> body = json['articles'];
        List<Article> articles =
            body.map((dynamic item) => Article.fromJson(item)).toList();
        return articles;
      } else {
        throw Exception(json['message'] ?? 'Gagal memuat berita.');
      }
    } else {
      throw Exception(
          'Gagal terkoneksi ke server. Kode: ${response.statusCode}');
    }
  }
}
