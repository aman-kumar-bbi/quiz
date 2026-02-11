import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:get/get.dart';
import 'package:quiz_app/features/quiz/presentation/controllers/quiz_controller.dart';
import 'package:quiz_app/routes/app_routes.dart';

final quizProvider =
    StateNotifierProvider.autoDispose<QuizController, QuizState>((ref) {
      final QuizState initialState = Get.arguments as QuizState;
      return QuizController(initialState);
    });

class QuizScreen extends ConsumerWidget {
  const QuizScreen({super.key});

  Color _getOptionColor(QuizState state, int index, BuildContext context) {
    if (!state.locked) return Theme.of(context).colorScheme.surface;

    if (state.current.isCorrectIndex(index)) return Colors.green.shade400;

    if (state.selectedIndex == index) return Colors.red.shade400;

    return Theme.of(context).colorScheme.surface;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quizProvider);
    final controller = ref.read(quizProvider.notifier);

    if (state.isFinished) {
      Future.microtask(() {
        Get.offNamed(AppRoutes.result, arguments: state);
      });
      return const SizedBox.shrink();
    }

    final q = state.current;

    return Scaffold(
      appBar: AppBar(
        title: Text("Question ${state.index + 1}/${state.questions.length}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "Score: ${state.score}",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Row(
                  children: List.generate(
                    3,
                    (i) => Icon(
                      i < state.lives ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  q.question,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: q.options.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => controller.answer(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: _getOptionColor(state, index, context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Text(
                        q.options[index],
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  );
                },
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => controller.skip(),
                    child: const Text("Skip"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (!state.locked) {
                        Get.snackbar(
                          "Select Answer",
                          "Please select an option first!",
                        );
                        return;
                      }
                      controller.next();
                    },
                    child: const Text("Next"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
