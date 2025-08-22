import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TodoController controller = Get.put(TodoController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('To-Do List'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.isNotEmpty) {
          return Column(
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                controller.errorMessage.value.contains('403')
                    ? 'Access Forbidden: Unable to fetch todos. Try disabling VPN or switching networks.'
                    : 'Error: ${controller.errorMessage.value}',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  controller.clearError();
                  controller.loadTodos();
                },
                child: const Text('Retry'),
              ),
            ],
          );
        }
        if (controller.todos.isEmpty) {
          return const Center(
            child: Text('No todos found', style: TextStyle(fontSize: 18)),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.todos.length,
          itemBuilder: (context, index) {
            final todo = controller.todos[index];
            return Column(
              children: [
                ListTile(
                  title: Text(todo.title, style: TextStyle()),
                  leading: Checkbox(
                    activeColor: const Color.fromRGBO(109, 149, 227, 1),
                    value: todo.completed,
                    onChanged: (bool? value) {
                      controller.toggleTodoCompletion(todo.id);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 80.0),
                  child: const Divider(height: 0, thickness: 1),
                ),
              ],
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromRGBO(109, 149, 227, 1),
        onPressed: () {
          controller.loadTodos();
        },
        tooltip: 'Refresh',
        child: const Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }
}
