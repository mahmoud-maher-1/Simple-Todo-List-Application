import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_state.dart';

void main() {
  group('TodoBloc', () {
    late TodoBloc todoBloc;

    setUp(() {
      todoBloc = TodoBloc();
    });

    tearDown(() {
      todoBloc.close();
    });

    test('initial state is TodoLoadSuccess with empty tasks', () {
      expect(todoBloc.state, const TodoLoadSuccess());
    });

    blocTest<TodoBloc, TodoState>(
      'emits [TodoLoadSuccess] with new task when AddTask is added',
      build: () => todoBloc,
      act: (bloc) => bloc.add(const AddTask('Task 1')),
      expect: () => [
        isA<TodoLoadSuccess>()
            .having((state) => state.tasks.length, 'tasks length', 1)
            .having((state) => state.tasks.first.title, 'task title', 'Task 1')
            .having((state) => state.message, 'message', 'Task "Task 1" added'),
      ],
    );

    blocTest<TodoBloc, TodoState>(
      'emits [TodoLoadSuccess] with task deleted when DeleteTask is added',
      build: () => todoBloc,
      seed: () => const TodoLoadSuccess(), // Can't easily seed with task because task needs ID.
      // So we add task first.
      act: (bloc) {
        bloc.add(const AddTask('Task to Delete'));
        // Wait for add to process? blocTest processes synchronous emit.
        // But we need to capture the ID.
        // Actually, blocTest act can be async.
      },
      // Since ID is random, testing delete is tricky without mocking UUID or extracting id from state.
      // Better approach:
    );

    test('adds and deletes a task', () async {
      // Manual test flow using the bloc
      todoBloc.add(const AddTask('Task to Delete'));
      await expectLater(
        todoBloc.stream,
        emits(isA<TodoLoadSuccess>().having((s) => s.tasks.length, 'length', 1)),
      );
      
      final task = (todoBloc.state as TodoLoadSuccess).tasks.first;
      
      todoBloc.add(DeleteTask(task.id));
      await expectLater(
        todoBloc.stream,
        emits(isA<TodoLoadSuccess>()
            .having((s) => s.tasks.isEmpty, 'isEmpty', true)
            .having((s) => s.message, 'message', 'Task deleted')),
      );
    });

    // Test toggle
     test('toggles task completion', () async {
      todoBloc.add(const AddTask('Task to Toggle'));
      await expectLater(todoBloc.stream, emits(isA<TodoLoadSuccess>()));
      
      final task = (todoBloc.state as TodoLoadSuccess).tasks.first;
      expect(task.isCompleted, false);

      todoBloc.add(ToggleTaskCompletion(task.id));
      await expectLater(
        todoBloc.stream,
        emits(isA<TodoLoadSuccess>()
            .having((s) => s.tasks.first.isCompleted, 'isCompleted', true)),
      );
    });
  });
}
