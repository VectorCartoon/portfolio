import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:portfolio/model/article.dart';

class BlogNotifier with ChangeNotifier {
  final Logger _logger = Logger();
  List<Article> _articles = [];
  bool _isLoading = false;
  String? _errorMessage;
  // StreamSubscription? _articlesSubscription;

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  BlogNotifier() {
    getArticles();
  }
  
  void getArticles() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    FirebaseFirestore.instance
        .collection("articles")
        .orderBy("title", descending: false)
        .snapshots()
        .listen(
          (querySnapshot) {
            _isLoading = false; // Loading finished
            _errorMessage = null; // Clear any previous errors
            _articles =
                querySnapshot.docs
                    .map((doc) => Article.fromFirestore(doc))
                    .toList();
            _logger.d("Fetched ${_articles.length} articles.");
            notifyListeners();
          },
          onError: (error) {
            _isLoading = false;
            _errorMessage = "Failed to load articles: $error";
            _logger.e("Error fetching articles: $error");
            notifyListeners();
          },
          onDone: () {
            _logger.d("Article stream is done.");
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  void refreshArticles() {
    getArticles();
  }
}
