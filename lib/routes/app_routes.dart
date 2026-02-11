import 'package:get/get.dart';
import 'package:quiz_app/features/admin/presentation/screens/admin_screen.dart';
import 'package:quiz_app/features/admin/presentation/screens/question_editor_screen.dart';
import 'package:quiz_app/features/quiz/presentation/screens/home_screen.dart';
import 'package:quiz_app/features/quiz/presentation/screens/quiz_screen.dart';
import 'package:quiz_app/features/quiz/presentation/screens/result_screen.dart';

class AppRoutes {
  static const home = '/';
  static const quiz = '/quiz';
  static const result = '/result';
  static const admin = '/admin';
  static const questionEditor = '/question-editor';

  static final pages = [
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: quiz, page: () => const QuizScreen()),
    GetPage(name: result, page: () => const ResultScreen()),
    GetPage(name: admin, page: () => const AdminScreen()),
    GetPage(name: questionEditor, page: () => const QuestionEditorScreen()),
  ];
}
