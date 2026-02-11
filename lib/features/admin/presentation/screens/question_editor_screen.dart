import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:quiz_app/features/admin/presentation/controllers/admin_quiz_controller.dart';
import 'package:quiz_app/features/quiz/domain/models/quiz_question.dart';

class QuestionEditorScreen extends ConsumerStatefulWidget {
  const QuestionEditorScreen({super.key});

  @override
  ConsumerState<QuestionEditorScreen> createState() =>
      _QuestionEditorScreenState();
}

class _QuestionEditorScreenState extends ConsumerState<QuestionEditorScreen> {
  final questionController = TextEditingController();
  final optionControllers = List.generate(4, (_) => TextEditingController());

  int? editIndex;
  int selectedCorrectIndex = 0;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments;

    if (args != null && args is Map) {
      editIndex = args["index"];
      final QuizQuestion q = args["question"];

      questionController.text = q.question;

      for (int i = 0; i < 4; i++) {
        optionControllers[i].text = q.options[i];
      }

      selectedCorrectIndex = q.correctAnswers.first;
    }
  }

  @override
  void dispose() {
    questionController.dispose();
    for (final c in optionControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void saveQuestion() {
    final questionText = questionController.text.trim();

    if (questionText.isEmpty) {
      Get.snackbar("Validation", "Question cannot be empty");
      return;
    }

    final options = optionControllers.map((e) => e.text.trim()).toList();

    if (options.any((e) => e.isEmpty)) {
      Get.snackbar("Validation", "All options are required");
      return;
    }

    final question = QuizQuestion(
      question: questionText,
      options: options,
      correctAnswers: {selectedCorrectIndex},
      category: "Custom",
      difficulty: "custom",
      type: "Multiple Choice",
    );

    final controller = ref.read(adminQuizProvider.notifier);

    if (editIndex != null) {
      controller.updateQuestion(editIndex!, question);
    } else {
      controller.addQuestion(question);
    }

    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(editIndex != null ? "Edit Question" : "Create Question"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: "Question",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              "Options (Select Correct Answer)",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            for (int i = 0; i < 4; i++)
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: Radio<int>(
                    value: i,
                    groupValue: selectedCorrectIndex,
                    onChanged: (v) {
                      setState(() => selectedCorrectIndex = v!);
                    },
                  ),
                  title: TextField(
                    controller: optionControllers[i],
                    decoration: InputDecoration(
                      labelText: "Option ${i + 1}",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveQuestion,
              child: const Text("Save Question"),
            ),
          ],
        ),
      ),
    );
  }
}
