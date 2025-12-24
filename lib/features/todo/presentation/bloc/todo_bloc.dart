import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/task.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoLoadSuccess()) {
    on<AddTask>(_onAddTask);
    on<DeleteTask>(_onDeleteTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
  }

  void _onAddTask(AddTask event, Emitter<TodoState> emit) {
    if (state is TodoLoadSuccess) {
      final currentState = state as TodoLoadSuccess;
      final newTask = Task(
        id: const Uuid().v4(),
        title: event.title,
      );
      emit(TodoLoadSuccess(
        tasks: List.from(currentState.tasks)..add(newTask),
        message: 'Task "${event.title}" added',
      ));
    }
  }

  void _onDeleteTask(DeleteTask event, Emitter<TodoState> emit) {
    if (state is TodoLoadSuccess) {
      final currentState = state as TodoLoadSuccess;
      final updatedTasks =
          currentState.tasks.where((task) => task.id != event.id).toList();
      emit(TodoLoadSuccess(
        tasks: updatedTasks,
        message: 'Task deleted',
      ));
    }
  }

  void _onToggleTaskCompletion(
      ToggleTaskCompletion event, Emitter<TodoState> emit) {
    if (state is TodoLoadSuccess) {
      final currentState = state as TodoLoadSuccess;
      final updatedTasks = currentState.tasks.map((task) {
        if (task.id == event.id) {
          return task.copyWith(isCompleted: !task.isCompleted);
        }
        return task;
      }).toList();
      emit(TodoLoadSuccess(
        tasks: updatedTasks,
        // No message for toggle, or maybe clear it? 
        // Best to null it out to avoid showing old message if anything triggers rebuild?
        // Actually locally in bloc, emit creates new instance. Default message is null in constructor if not passed?
        // Wait, TodoLoadSuccess({this.tasks, this.message}). Default message is null.
        // So here I am NOT passing message, so it will be null. That's good.
      ));
    }
  }
}
