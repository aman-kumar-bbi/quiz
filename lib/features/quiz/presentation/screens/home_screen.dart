import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:quiz_app/core/theme/theme_controller.dart';
import 'package:quiz_app/features/admin/presentation/controllers/admin_quiz_controller.dart';
import 'package:quiz_app/features/quiz/data/trivia_provider.dart';
import 'package:quiz_app/features/quiz/presentation/controllers/quiz_controller.dart';
import 'package:quiz_app/routes/app_routes.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _startApiQuiz({
    required WidgetRef ref,
    required String difficulty,
  }) async {
    final repo = ref.read(triviaRepositoryProvider);

    final questions = await repo.getQuestions(
      difficulty: difficulty,
      amount: 10,
    );

    final quizState = QuizState.initial(questions, QuizSource.api);

    Get.toNamed(AppRoutes.quiz, arguments: quizState);
  }

  void _startCustomQuiz(WidgetRef ref) {
    final customQuestions = ref.read(adminQuizProvider).questions;

    if (customQuestions.isEmpty) {
      Get.snackbar(
        "No Quiz Found",
        "Admin has not created any custom quiz yet.",
      );
      return;
    }

    final quizState = QuizState.initial(customQuestions, QuizSource.custom);

    Get.toNamed(AppRoutes.quiz, arguments: quizState);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeController = Get.find<ThemeController>();
    final customQuizCount = ref.watch(adminQuizProvider).questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("TriviaX"),
        actions: [
          IconButton(
            onPressed: themeController.toggle,
            icon: const Icon(Icons.dark_mode),
          ),
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.admin),
            icon: const Icon(Icons.admin_panel_settings),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              "Choose Difficulty",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            _DifficultyCard(
              title: "Easy Quiz",
              color: Colors.green,
              onTap: () => _startApiQuiz(ref: ref, difficulty: "easy"),
            ),
            _DifficultyCard(
              title: "Medium Quiz",
              color: Colors.orange,
              onTap: () => _startApiQuiz(ref: ref, difficulty: "medium"),
            ),
            _DifficultyCard(
              title: "Hard Quiz",
              color: Colors.red,
              onTap: () => _startApiQuiz(ref: ref, difficulty: "hard"),
            ),

            const SizedBox(height: 30),

            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              tileColor: Theme.of(context).colorScheme.primaryContainer,
              title: Text(
                "Play Custom Quiz",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Questions available: $customQuizCount"),
              trailing: const Icon(Icons.play_arrow),
              onTap: () => _startCustomQuiz(ref),
            ),
          ],
        ),
      ),
    );
  }
}

class _DifficultyCard extends StatelessWidget {
  const _DifficultyCard({
    required this.title,
    required this.color,
    required this.onTap,
  });

  final String title;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
