class Article {
  final String? title;
  final String? description;
  final String? urlToImage;
  final String? url;
  final String? author;
  final String? publishedAt;
  final String? content;
  final String sourceName;

  Article({
    this.title,
    this.description,
    this.urlToImage,
    this.url,
    this.author,
    this.publishedAt,
    this.content,
    required this.sourceName,
  });

  // Konversi dari JSON data API
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'],
      description: json['description'],
      urlToImage: json['urlToImage'],
      url: json['url'],
      author: json['author'],
      publishedAt: json['publishedAt'] != null
          ? _formatDate(DateTime.parse(json['publishedAt']))
          : null,
      content: json['content'],
      sourceName: json['source']?['name'] ?? 'Sumber Tidak Diketahui',
    );
  }

  // Konversi ke Map untuk disimpan di Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'urlToImage': urlToImage,
      'url': url,
      'author': author,
      'publishedAt': publishedAt,
      'content': content,
      'sourceName': sourceName,
    };
  }

  // Konversi dari data Firestore
  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      title: map['title'],
      description: map['description'],
      urlToImage: map['urlToImage'],
      url: map['url'],
      author: map['author'],
      publishedAt: map['publishedAt'],
      content: map['content'],
      sourceName: map['sourceName'],
    );
  }

  static String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }
}
