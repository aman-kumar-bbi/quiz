import 'dart:math';

class QuizQuestion {
  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswers,
    this.id,
    this.category,
    this.difficulty,
    this.type,
    this.tags,
  });

  final String question;
  final List<String> options;
  final Set<int> correctAnswers;

  final String? id;
  final String? category;
  final String? difficulty;
  final String? type;
  final List<String>? tags;

  bool isCorrectIndex(int index) => correctAnswers.contains(index);

  QuizQuestion shuffledCopy() {
    final rng = Random();

    final indexed = options.asMap().entries.toList();
    indexed.shuffle(rng);

    final shuffledOptions = indexed.map((e) => e.value).toList();

    final oldToNew = <int, int>{};
    for (int i = 0; i < indexed.length; i++) {
      oldToNew[indexed[i].key] = i;
    }

    final newCorrectAnswers = correctAnswers
        .map((oldIndex) => oldToNew[oldIndex]!)
        .toSet();

    return QuizQuestion(
      question: question,
      options: shuffledOptions,
      correctAnswers: newCorrectAnswers,
      id: id,
      category: category,
      difficulty: difficulty,
      type: type,
      tags: tags,
    );
  }
}
