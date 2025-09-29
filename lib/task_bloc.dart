// en este archivo agregue el funcionamento o nucleo del patron bloc
// donde crea emite y borra las tareas con ayuda de Copilot
import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  
  TaskBloc() : super(const TaskState()) {

    
    on<AddTaskEvent>((event, emit) {
      
      final currentState = state.tasks;
      
      final updatedTasks = List<String>.from(currentState)..add(event.task);
      
      emit(TaskState(tasks: updatedTasks));
    });

    
    on<DeleteTaskEvent>((event, emit) {
      
      final currentState = state.tasks;
      
      final updatedTasks = List<String>.from(currentState)..removeAt(event.index);
      
      emit(TaskState(tasks: updatedTasks));
    });
  }
}