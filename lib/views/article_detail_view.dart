import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/article_model.dart';
import '../services/firestore_service.dart';

class ArticleDetailPage extends StatelessWidget {
  final Article article;

  const ArticleDetailPage({super.key, required this.article});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();
    final userId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: Text(article.sourceName),
        actions: [
          if (userId != null && article.url != null)
            StreamBuilder<bool>(
              stream: firestoreService.isBookmarked(userId, article.url!),
              builder: (context, snapshot) {
                final isBookmarked = snapshot.data ?? false;
                return IconButton(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    if (isBookmarked) {
                      firestoreService.removeBookmark(userId, article.url!);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Dihapus dari bookmark'),
                            duration: Duration(seconds: 1)),
                      );
                    } else {
                      firestoreService.addBookmark(userId, article);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Disimpan ke bookmark'),
                            duration: Duration(seconds: 1)),
                      );
                    }
                  },
                );
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: article.url ?? UniqueKey().toString(),
              child: article.urlToImage != null
                  ? Image.network(
                      article.urlToImage!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildImagePlaceholder(),
                    )
                  : _buildImagePlaceholder(),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title ?? 'Tanpa Judul', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  if (article.author != null)
                    Text('Oleh: ${article.author}', style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.grey[700])),
                  const SizedBox(height: 4),
                  if (article.publishedAt != null)
                    Text('Diterbitkan pada: ${article.publishedAt}', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  const Divider(height: 30),
                  Text(article.content ?? article.description ?? 'Tidak ada konten.', style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 20),
                  if (article.url != null)
                    Center(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.open_in_browser),
                        label: const Text('Baca Selengkapnya'),
                        onPressed: () => _launchURL(article.url!),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      height: 250,
      width: double.infinity,
      color: Colors.grey[300],
      child: Icon(Icons.image_not_supported, color: Colors.grey[600], size: 60),
    );
  }
}
