import 'package:quiz_app/features/quiz/data/trivia_api.dart';
import 'package:quiz_app/features/quiz/domain/models/quiz_question.dart';

class TriviaRepository {
  TriviaRepository(this._api);

  final TriviaApi _api;

  Future<List<QuizQuestion>> getQuestions({
    required String difficulty,
    int amount = 10,
  }) async {
    final response = await _api.fetchQuestions(
      difficulty: difficulty,
      amount: amount,
    );

    return response.map((e) {
      final correct = e['correctAnswer'] as String;
      final incorrect = (e['incorrectAnswers'] as List<dynamic>).cast<String>();

      final options = <String>[correct, ...incorrect];

      final base = QuizQuestion(
        id: e['id'] as String?,
        category: e['category'] as String?,
        difficulty: e['difficulty'] as String?,
        type: e['type'] as String?,
        tags: (e['tags'] as List<dynamic>?)?.cast<String>(),
        question: e['question'] as String,
        options: options,
        correctAnswers: {0},
      );

      return base.shuffledCopy();
    }).toList();
  }
}
