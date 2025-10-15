import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/article_model.dart';
import 'widgets/article_card.dart';

class BookmarksView extends StatelessWidget {
  final String userId;
  const BookmarksView({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmark'),
      ),
      body: StreamBuilder<List<Article>>(
        stream: firestoreService.getBookmarks(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Belum ada bookmark',
                      style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          } else {
            final bookmarkedArticles = snapshot.data!;
            return ListView.builder(
              itemCount: bookmarkedArticles.length,
              itemBuilder: (context, index) {
                return ArticleCard(article: bookmarkedArticles[index]);
              },
            );
          }
        },
      ),
    );
  }
}
