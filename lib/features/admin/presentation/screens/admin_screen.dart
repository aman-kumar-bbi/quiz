import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:quiz_app/features/admin/presentation/controllers/admin_quiz_controller.dart';
import 'package:quiz_app/routes/app_routes.dart';

class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(adminQuizProvider);
    final controller = ref.read(adminQuizProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text("Admin Panel")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.questionEditor),
        child: const Icon(Icons.add),
      ),
      body: state.questions.isEmpty
          ? const Center(child: Text("No questions created yet."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.questions.length,
              itemBuilder: (context, index) {
                final q = state.questions[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    title: Text(q.question),
                    subtitle: Text("Options: ${q.options.length}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {
                            Get.toNamed(
                              AppRoutes.questionEditor,
                              arguments: {"index": index, "question": q},
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => controller.deleteQuestion(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
