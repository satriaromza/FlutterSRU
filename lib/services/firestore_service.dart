import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Menambahkan artikel ke bookmark
  Future<void> addBookmark(String userId, Article article) async {
    if (article.url == null) return;
    await _db
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .doc(Uri.encodeComponent(article.url!))
        .set(article.toMap());
  }

  // Menghapus artikel dari bookmark
  Future<void> removeBookmark(String userId, String articleUrl) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .doc(Uri.encodeComponent(articleUrl))
        .delete();
  }

  // Mengecek apakah artikel sudah di-bookmark
  Stream<bool> isBookmarked(String userId, String articleUrl) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .doc(Uri.encodeComponent(articleUrl))
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }
  
  // Mengambil semua bookmark
  Stream<List<Article>> getBookmarks(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('bookmarks')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => Article.fromMap(doc.data())).toList());
  }
}
