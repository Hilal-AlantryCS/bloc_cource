import 'package:bloc/bloc.dart';
import 'package:bloc_course/ui/views/home_page_API/api/todo_api.dart';
import 'package:bloc_course/ui/views/home_page_API/model/todo_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'todos_v2_state.dart';
part 'todos_v2_event.dart';
part 'todos_v2_bloc.freezed.dart';

class TodosV2Bloc extends Bloc<TodosV2Event, TodosV2State> {
  final TodosApi todosApi;
  TodosV2Bloc({required this.todosApi}) : super(const TodosV2State.loading()) {
    on<TodosV2Event>((event, emit) async {
      // event.map(
      //   getAllTodos: (state) {},
      //   getTodoDetail: (state) {
      //     print(state.todoId);
      //   },
      // );
      await event.when(
        getAllTodos: () async {
          //Loading State
          emit(TodosV2State.loading());
          //call API
          try {
            //Loaded State
            final todos = await todosApi.getAllTodos();
            emit(TodosV2State.loaded(todos: todos));
          } catch (e) {
            // Error State
            emit(TodosV2State.error(
              message: "Something Went Wrong, Please Try Again Later !",
            ));
          }
        },
        getTodoDetail: (todoId) {},
      );
    });
  }
}
