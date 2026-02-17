import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/datasource/local/task_local_datasource.dart';
import 'data/repositories/task_repository_impl.dart';
import 'domain/usecases/add_task_usecase.dart';
import 'domain/usecases/get_tasks_usecase.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/viewmodel/task_viewmodel.dart';

/// Application Entry Point
void main() {
  final datasource = TaskLocalDataSource();
  final repository = TaskRepositoryImpl(datasource);

  runApp(MyApp(repository));
}

class MyApp extends StatelessWidget {
  final TaskRepositoryImpl repository;

  const MyApp(this.repository, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TaskViewModel(
            getTasksUseCase: GetTasksUseCase(repository),
            addTaskUseCase: AddTaskUseCase(repository),
          ),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}