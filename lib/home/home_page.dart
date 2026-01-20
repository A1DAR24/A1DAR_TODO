import 'package:flutter/material.dart';
import 'package:lesson_3/add_page/add_page.dart';
import 'package:lesson_3/home/home_state.dart';
import 'package:lesson_3/home/home_view_model.dart';
import 'package:lesson_3/mock_datadase.dart';
import 'package:lesson_3/todo_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final HomeCubit cubit;

  @override
  void initState() {
    super.initState();
    final db = MockDatadase();
    final repo = TodoRepositoryImpl(db);
    final vm = HomeViewModel(repo: repo);
    cubit = HomeCubit(vm: vm)..init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title), centerTitle: true,),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.isLoading) {
              print('Показываете лоудер');
            }

            if (state.error != null) {
              print("Показываете ошибку");
            }

            if (state.items.isEmpty) {
              return Text('Список пуст');
            }

            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, indext) {
                final todo = state.items[indext];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                  child: Card(
                    color: const Color(0xFFE0F7FA),
                    elevation: 2.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ListTile(
                      title: Text(todo.title),
                      subtitle: Text(todo.date),
                      leading: Checkbox(
                        value: todo.isFinished,
                        onChanged: (bool? newValue) {
                          if(newValue != null){
                          cubit.toggleTodoStatus(todo.id, newValue);
                        }
                        },
                        activeColor: Colors.blueAccent,
                      ),
                    ),
                  ),
                );
              },
              
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => AddPage())
              );
              cubit.init();
            
          },
          backgroundColor: Colors.redAccent,
          child: Icon(Icons.add, color: Colors.white,),
          
          ),
      ),
    );
  }
}
