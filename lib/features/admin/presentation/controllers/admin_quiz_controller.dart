import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:quiz_app/features/quiz/domain/models/quiz_question.dart';

class AdminQuizState {
  const AdminQuizState({required this.questions});
  final List<QuizQuestion> questions;

  AdminQuizState copyWith({List<QuizQuestion>? questions}) {
    return AdminQuizState(questions: questions ?? this.questions);
  }
}

class AdminQuizController extends StateNotifier<AdminQuizState> {
  AdminQuizController({this.maxQuestions = 10})
    : super(const AdminQuizState(questions: []));

  final int maxQuestions;

  void addQuestion(QuizQuestion question) {
    if (state.questions.length >= maxQuestions) return;

    state = state.copyWith(questions: [...state.questions, question]);
  }

  void updateQuestion(int index, QuizQuestion question) {
    final list = [...state.questions];
    list[index] = question;

    state = state.copyWith(questions: list);
  }

  void deleteQuestion(int index) {
    final list = [...state.questions]..removeAt(index);
    state = state.copyWith(questions: list);
  }
}

final adminQuizProvider =
    StateNotifierProvider<AdminQuizController, AdminQuizState>((ref) {
      return AdminQuizController(maxQuestions: 10);
    });
