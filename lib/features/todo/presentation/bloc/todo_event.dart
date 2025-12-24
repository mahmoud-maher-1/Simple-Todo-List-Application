import 'package:equatable/equatable.dart';


abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class AddTask extends TodoEvent {
  final String title;

  const AddTask(this.title);

  @override
  List<Object> get props => [title];
}

class DeleteTask extends TodoEvent {
  final String id;

  const DeleteTask(this.id);

  @override
  List<Object> get props => [id];
}

class ToggleTaskCompletion extends TodoEvent {
  final String id;

  const ToggleTaskCompletion(this.id);

  @override
  List<Object> get props => [id];
}
