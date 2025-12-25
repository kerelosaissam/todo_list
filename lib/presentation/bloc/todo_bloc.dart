import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TaskRepository repository;

  TodoBloc(this.repository) : super(const TodoInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<ToggleTask>(_onToggleTask);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TodoState> emit) async {
    try {
      emit(const TodoLoading());
      final tasks = await repository.getTasks();
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TodoState> emit) async {
    try {
      final newTask = TaskEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        isCompleted: false,
        createdAt: DateTime.now(),
      );

      await repository.addTask(newTask);
      final tasks = await repository.getTasks();
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> _onToggleTask(ToggleTask event, Emitter<TodoState> emit) async {
    try {
      final updatedTask = TaskEntity(
        id: event.task.id,
        title: event.task.title,
        isCompleted: !event.task.isCompleted,
        createdAt: event.task.createdAt,
      );

      await repository.updateTask(updatedTask);
      final tasks = await repository.getTasks();
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TodoState> emit) async {
    try {
      await repository.deleteTask(event.taskId);
      final tasks = await repository.getTasks();
      emit(TodoLoaded(tasks));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }
}
