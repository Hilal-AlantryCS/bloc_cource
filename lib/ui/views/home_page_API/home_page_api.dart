// import 'package:bloc_course/ui/views/home_page_API/bloc/todos_bloc.dart';

import 'package:bloc_course/ui/views/home_page_API/todos_cubit/todos_cubit.dart';
import 'package:bloc_course/ui/views/home_page_API/widgets/loading_widget.dart';
import 'package:bloc_course/ui/views/home_page_API/widgets/todos_widget.dart';
import 'package:bloc_course/ui/views/home_page_API/widgets/my_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageAPI extends StatelessWidget {
  const HomePageAPI({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Todo"),
          centerTitle: true,
        ),
        // body: BlocBuilder<TodosBloc, TodosState>(
        body: BlocBuilder<TodosCubit, TodosState>(
          builder: (context, state) {
            if (state is LoadedState) {
              return TodosWidget(todos: state.todos);
            } else if (state is ErrorState) {
              return MyErrorWidget(message: state.message);
            } else {
              return LoadingWidget();
            }
          },
        ),
      ),
    );
  }
}
