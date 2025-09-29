// en este apartado se muestra el estado final de nuestra app 
// despues de agregar las tareas 

import 'package:equatable/equatable.dart';

class TaskState extends Equatable {
  final List<String> tasks;

  const TaskState({this.tasks = const []});

  @override
  List<Object> get props => [tasks];
}