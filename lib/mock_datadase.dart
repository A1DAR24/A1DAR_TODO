import 'package:lesson_3/todo.dart';

class MockDatadase {
  static final List<Todo> _items = [
    Todo(id: 1, title: 'Купить продукты', isFinished: false, date: DateTime.now().toString()),
    Todo(id: 2, title: 'Сделать домашнее задание', isFinished: false, date: DateTime.now().toString()),
    Todo(id: 3, title: 'Прочитать книгу', isFinished: false, date: DateTime.now().toString())
  ];

  static int _nextId = 4;

  Future<Todo> add(String title, String date) async {
    final todo = Todo(id: _nextId++, title: title, isFinished: false, date: date);
    _items.add(todo);
    return todo;
  }

  Future<List<Todo>> getList() async{
    return List.unmodifiable(_items);
  }

  Future<void> updateStatus(int id, bool isFinished) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index] = _items[index].copyWith(isFinished: isFinished); 
    }
  }
}