import 'package:lesson_3/mock_datadase.dart';
import 'package:lesson_3/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> fetchList();
  Future<Todo> addTodo({required String title, required String date});
  
  Future<void> updateStatus(int id, bool isFinished); 
}

class TodoRepositoryImpl implements TodoRepository {
  final MockDatadase db;

  TodoRepositoryImpl(this.db);

  @override
  Future<Todo> addTodo({required String title, required String date}) => db.add(title, date);

  @override
  Future<List<Todo>> fetchList() => db.getList();

  
  Future<void> updateStatus(int id, bool isFinished) => db.updateStatus(id, isFinished);

}