import 'package:bloc_course/ui/views/home_page_API/model/todo_model.dart';
import 'package:flutter/material.dart';

class TodosWidget extends StatelessWidget {
  final List<Todo> todos;
  const TodosWidget({super.key, required this.todos});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Text(todos[index].id.toString()),
            ),
            title: Text(todos[index].title!),
            trailing: (todos[index].completed!)
                ? const Icon(Icons.done, color: Colors.green)
                : null,
          ),
        );
      },
    );
  }
}
