import 'package:bloc_course/ui/views/home_page_API/widgets/todos_widget.dart';
import 'package:bloc_course/ui/views/home_page_freezed_code_generation/todos_v2/todos_v2_bloc.dart';
import 'package:bloc_course/ui/views/home_page_freezed_code_generation/widgets/my_error_freezed_widget.dart';
import 'package:bloc_course/ui/views/home_post_infinite_scroll_list_lazily_load/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageFreezed extends StatelessWidget {
  const HomePageFreezed({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Todo"),
          centerTitle: true,
        ),
        body: BlocBuilder<TodosV2Bloc, TodosV2State>(
          builder: (context, state) {
            // return state.map(
            //   loading: (state) => LoadingWidget(),
            //   loaded: (state) => TodosWidget(todos: state.todos),
            //   error: (state) => MyErrorWidget(message: state.message),
            // );
            return state.when(
              loading: () => LoadingWidget(),
              loaded: (todos) => TodosWidget(todos: todos),
              error: (message) => MyErrorFreezedWidget(message: message),
            );
          },
        ),
        // body: BlocBuilder<TodosBloc, TodosState>(
        // body: BlocBuilder<TodosCubit, TodosState>(
        //   builder: (context, state) {
        //     if (state is LoadedState) {
        //       return TodosWidget(todos: state.todos);
        //     } else if (state is ErrorState) {
        //       return MyErrorWidget(message: state.message);
        //     } else {
        //       return LoadingWidget();
        //     }
        //   },
        // ),
      ),
    );
  }
}
