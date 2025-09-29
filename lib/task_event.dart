// aqui se agreva lo que pasa al crear o borrar una tarea

import 'package:equatable/equatable.dart';


abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object> get props => [];
}


class AddTaskEvent extends TaskEvent {
  final String task;

  const AddTaskEvent(this.task);

  @override
  List<Object> get props => [task];
}


class DeleteTaskEvent extends TaskEvent {
  final int index;

  const DeleteTaskEvent(this.index);

  @override
  List<Object> get props => [index];
}