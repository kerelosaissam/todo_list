import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasks extends TodoEvent {
  const LoadTasks();
}

class AddTask extends TodoEvent {
  final String title;

  const AddTask(this.title);

  @override
  List<Object?> get props => [title];
}

class ToggleTask extends TodoEvent {
  final TaskEntity task;

  const ToggleTask(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTask extends TodoEvent {
  final String taskId;

  const DeleteTask(this.taskId);

  @override
  List<Object?> get props => [taskId];
}
