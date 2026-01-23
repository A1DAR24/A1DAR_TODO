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
        appBar: AppBar(
          title: Text(widget.title),
          centerTitle: true,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(color: Colors.black, height: 1.0),
          ),
        ),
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
                  padding: const EdgeInsets.symmetric(
                    vertical: 6.0,
                    horizontal: 8.0,
                  ),

                  child: Card(
                    color: Colors.blue,
                    elevation: 2.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ListTile(
                      leading: Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: todo.isFinished,
                          onChanged: (bool? newValue) {
                            if (newValue != null) {
                              cubit.toggleTodoStatus(todo.id, newValue);
                            }
                          },

                          fillColor: WidgetStateProperty.all(
                            const Color(0xFFD9D9D9),
                          ),
                          checkColor: Colors.black,
                          side: const BorderSide(
                            color: Colors.black,
                            width: 2.5,
                          ),
                        ),
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            todo.title,
                            style: TextStyle(
                              color: Colors.white,
                              decoration: todo.isFinished
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: Colors.black,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.calendar_month,
                                size: 16,
                                color: Colors.white70,
                              ),
                              Text(
                                todo.date,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddPage()),
                  );
                  cubit.init();
                },
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Добавить задачу',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF007AFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
