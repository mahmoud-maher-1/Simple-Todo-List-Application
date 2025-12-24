import 'package:equatable/equatable.dart';
import 'package:todo_list_app/features/todo/domain/entities/task.dart';

abstract class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object?> get props => [];
}

class TodoInitial extends TodoState {}

class TodoLoadSuccess extends TodoState {
  final List<Task> tasks;
  final String? message;

  const TodoLoadSuccess({
    this.tasks = const [],
    this.message,
  });

  @override
  List<Object?> get props => [tasks, message];
}
