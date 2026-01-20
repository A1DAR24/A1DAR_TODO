import 'package:lesson_3/add_page/add_page_state.dart';
import 'package:lesson_3/todo.dart';
import 'package:lesson_3/todo_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPageViewModel {
  final TodoRepository repo;

  AddPageViewModel({required this.repo});

  Future<Todo> addTodo({required String title, required String date}) { 
    return repo.addTodo(title: title, date: date,);
  }
  
}

class AddPageCubit extends Cubit<AddPageState>{
  final AddPageViewModel vm;

  AddPageCubit({required this.vm}) : super(AddPageState.initial());

  Future<void> saveTask(String title, String date) async {
    try{
      await vm.addTodo(title: title, date: date);
      emit(state.copyWith(save: true));
    } catch(e){
      emit(state.copyWith(save: false));
    }
  }
}