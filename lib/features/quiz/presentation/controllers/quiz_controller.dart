import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:quiz_app/features/quiz/domain/models/quiz_question.dart';
import 'package:quiz_app/features/quiz/domain/quiz_engine.dart';

enum QuizSource { api, custom }

class QuizState {
  const QuizState({
    required this.questions,
    required this.index,
    required this.score,
    required this.lives,
    required this.selectedIndex,
    required this.locked,
    required this.source,
  });

  final List<QuizQuestion> questions;
  final int index;
  final int score;
  final int lives;

  final int? selectedIndex;
  final bool locked;
  final QuizSource source;

  bool get isFinished => index >= questions.length || lives <= 0;

  QuizQuestion get current => questions[index];

  QuizState copyWith({
    List<QuizQuestion>? questions,
    int? index,
    int? score,
    int? lives,
    int? selectedIndex,
    bool? locked,
    QuizSource? source,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      index: index ?? this.index,
      score: score ?? this.score,
      lives: lives ?? this.lives,
      selectedIndex: selectedIndex,
      locked: locked ?? this.locked,
      source: source ?? this.source,
    );
  }

  static QuizState initial(List<QuizQuestion> questions, QuizSource source) {
    return QuizState(
      questions: questions,
      index: 0,
      score: 0,
      lives: QuizEngine.totalLives,
      selectedIndex: null,
      locked: false,
      source: source,
    );
  }
}

class QuizController extends StateNotifier<QuizState> {
  QuizController(super.state);

  void answer(int optionIndex) {
    if (state.locked || state.isFinished) return;

    final correct = state.current.isCorrectIndex(optionIndex);

    final newScore = correct
        ? QuizEngine.correctScore(state.score)
        : state.score;

    final newLives = correct ? state.lives : QuizEngine.wrongLife(state.lives);

    state = state.copyWith(
      score: newScore,
      lives: newLives,
      selectedIndex: optionIndex,
      locked: true,
    );
  }

  void next() {
    if (state.isFinished) return;

    state = state.copyWith(
      index: state.index + 1,
      selectedIndex: null,
      locked: false,
    );
  }

  void skip() {
    if (state.isFinished) return;

    final newScore = QuizEngine.skipScore(state.score);

    state = state.copyWith(score: newScore);

    next();
  }
}
