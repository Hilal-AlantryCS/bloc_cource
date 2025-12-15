import 'package:bloc_course/ui/views/home_page_freezed_code_generation/todos_v2/todos_v2_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyErrorFreezedWidget extends StatelessWidget {
  final String message;
  const MyErrorFreezedWidget({super.key, required this.message});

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
              BlocProvider.of<TodosV2Bloc>(context)
                  .add(TodosV2Event.getAllTodos());
            },
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }
}
