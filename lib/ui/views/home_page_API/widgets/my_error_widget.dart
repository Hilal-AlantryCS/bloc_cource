import 'package:bloc_course/ui/views/home_page_API/todos_cubit/todos_cubit.dart';
// import 'package:bloc_course/ui/views/home_page_API/todos_bloc/todos_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyErrorWidget extends StatelessWidget {
  final String message;
  const MyErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
            child: Text(
              message,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // BlocProvider.of<TodosBloc>(context).add(GetAllTodosEvent());
              BlocProvider.of<TodosCubit>(context).getAllTodos();
            },
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }
}
