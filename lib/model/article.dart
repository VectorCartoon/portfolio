import 'package:cloud_firestore/cloud_firestore.dart';

class Article {
  final String title;
  final String body;

  Article({required this.title, required this.body});

  factory Article.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Article(
      title: data['title'] ?? '',
      body: data['body'] ?? '',
    );
  }
}