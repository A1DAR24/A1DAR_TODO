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
          appBar: AppBar(
            title: Text('Новая задача'),
            centerTitle: true,
            elevation: 0,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(color: Colors.black, height: 1.0),
            ),
          ),
          body: Column(
            children: [
              SizedBox(height: 60),
              Padding(
                padding: const EdgeInsets.all(20),
                child: TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    hintText: 'введите название задачи',
                    contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    filled: true,
                    fillColor: const Color(0xFFD9D9D9),
                    
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => onSave(),
                  label: const Text(
                    'Сохранить  ',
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
      ),
    );
  }
}
