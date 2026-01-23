import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_3/home/home_state.dart';
import 'package:lesson_3/todo.dart';
import 'package:lesson_3/todo_repository.dart';

class HomeViewModel {
  final TodoRepository repo;

  HomeViewModel({required this.repo});

  Future<List<Todo>> loadList() => repo.fetchList();

  Future<void> updateStatus(int id, bool isFinished) => repo.updateStatus(id, isFinished);
  

}

class HomeCubit extends Cubit<HomeState>{
  final HomeViewModel vm;

  HomeCubit({required this.vm}) : super(HomeState.initial());

  Future<void> init() async{
    emit(state.copyWith(isLoading: true, error: null));

    try{
      final items = await vm.loadList();
      final filteredItems = _filterByDate(items);
      emit(state.copyWith(isLoading: false, items: filteredItems));
    }catch(e){
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> toggleTodoStatus(int id, bool isFinished) async {
    try {
      await vm.updateStatus(id, isFinished);
      await init(); 
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  List<Todo> _filterByDate(List<Todo> items){
    return [...items]..sort((a, b) => b.date.compareTo(a.date),);
  }
  
}