import 'package:flutter/material.dart';
import 'package:lesson_3/add_page/add_page_state.dart';
import 'package:lesson_3/add_page/add_page_view_model.dart';
import 'package:lesson_3/mock_datadase.dart';
import 'package:lesson_3/todo_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPage extends StatefulWidget {
  AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  late AddPageCubit cubit;
  final titleController = TextEditingController();
  final date = DateTime.now().toString();

  @override
  void initState() {
    super.initState();
    final db = MockDatadase();
    final repo = TodoRepositoryImpl(db);
    final vm = AddPageViewModel(repo: repo);
    cubit = AddPageCubit(vm: vm);
  }

  @override
  void dispose() {
    titleController.dispose();
    cubit.close();
    super.dispose();
  }

  void onSave() {
    cubit.saveTask(titleController.text, date);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocListener<AddPageCubit, AddPageState>(
        listener: (context, state) {
          if (state.save) {
            Navigator.pop(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(title: Text('Title'), centerTitle: true),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'Введите задачу',
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              SizedBox(height: 12),

              ElevatedButton(
                onPressed: onSave,
                child: const Text(
                  "Сохранить",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
