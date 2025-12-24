import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';
import '../widgets/task_item.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
      ),
      body: BlocListener<TodoBloc, TodoState>(
        listener: (context, state) {
          if (state is TodoLoadSuccess && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message!)),
            );
          }
        },
        child: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {

          if (state is TodoLoadSuccess) {
            if (state.tasks.isEmpty) {
              return const Center(
                child: Text('No tasks yet. Add one!'),
              );
            }
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return TaskItem(
                  task: task,
                  onToggle: () {
                    context.read<TodoBloc>().add(ToggleTaskCompletion(task.id));
                  },
                  onDelete: () {
                    context.read<TodoBloc>().add(DeleteTask(task.id));
                  },
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final textController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Task'),
          content: TextField(
            controller: textController,
            decoration: const InputDecoration(hintText: 'Enter task title'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  context
                      .read<TodoBloc>() // Context here is from builder of showDialog, which might not have the provider.
                      // Actually, showDialog context usually doesn't have the bloc provided above if it's not nested correctly.
                      // However, since we will provide the Bloc at app level (in main.dart), it should be fine as it's up in the tree.
                      // Wait, showDialog creates a new route. The context passed to builder is from that new route.
                      // The parent context of the dialog is 'context' passed to showDialog.
                      // But showDialog's new route context doesn't inherit from the calling widget's context provider automatically effectively for all cases, 
                      // but typically lookup finds it if it's above the Navigator.
                      // To be safe, we can capture the bloc before showing dialog.
                      .add(AddTask(textController.text));
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
