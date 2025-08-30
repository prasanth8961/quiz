import 'package:flutter/foundation.dart';
import 'package:quiz/core/constants/host.dart';
import 'package:quiz/core/services/api_service.dart';
import 'package:quiz/core/services/http_service.dart';
import 'package:quiz/models/question.model.dart';
import 'package:quiz/models/quiz.model.dart';

class QuizProvider extends ChangeNotifier {
  final HttpHandler _http = HttpHandler(baseUrl);

  Quiz? _quiz;
  final List<String> _quizRoomKeys = [];
  List<Question> _questions = [];
  bool _isLoading = false;

  Quiz? get quiz => _quiz;
  List<Question> get questions => _questions;
  List<String> get quizRoomKeys => _quizRoomKeys;
  bool get isLoading => _isLoading;

  Future<String> createQuiz(
    String startingAt,
    int noOfQtns,
    List<String> categories,
  ) async {
    _isLoading = true;
    notifyListeners();
    final response = await _http.post(
      ApiService.createQuiz,
      body: {
        "startingAt": startingAt,
        "noOfQuestions": noOfQtns,
        "categories": categories,
      },
    );
    _quizRoomKeys.add(response["roomKey"]);
    _isLoading = false;
    notifyListeners();
    return response["roomKey"];
  }

  Future<void> joinQuizWithKey(String playerId, String roomKey) async {
    final response = await _http.post(
      ApiService.joinQuiz,
      body: {"playerId": playerId, "roomKey": roomKey},
    );

    _quiz = Quiz.fromJson(response);

    _questions = (response["questions"] as List)
        .map((qtn) => Question.fromJson(qtn))
        .toList();
    notifyListeners();
  }

  Future<void> joinQuizWithoutKey(String playerId) async {
    final response = await _http.post(
      ApiService.joinQuiz,
      body: {"playerId": playerId, "roomKey": ""},
    );
    _questions = (response["questions"] as List)
        .map((qtn) => Question.fromJson(qtn))
        .toList();

    notifyListeners();
  }

  void clearQuiz() {
    if (_quiz != null) {
      _quiz = null;
      notifyListeners();
    }
  }
}
