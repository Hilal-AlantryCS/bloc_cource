import 'package:bloc_course/ui/views/home_page_API/api/todo_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_course/ui/views/home_page_API/model/todo_model.dart';
import 'package:equatable/equatable.dart';

part 'todos_event.dart';
part 'todos_state.dart';

class TodosBloc extends Bloc<TodosEvent, TodosState> {
  final TodosApi todosApi;
  TodosBloc({required this.todosApi}) : super(LoadingState()) {
    on<TodosEvent>((event, emit) async {
      if (event is GetAllTodosEvent) {
        //Loading State
        emit(LoadingState());
        //call API
        try {
          //Loaded State
          final todos = await todosApi.getAllTodos();
          emit(LoadedState(todos: todos));
        } catch (e) {
          // Error State
          emit(ErrorState(
            message: "Something Went Wrong, Please Try Again Later !",
          ));
        }
      }
    });
  }
}
