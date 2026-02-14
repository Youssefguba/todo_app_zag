import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controllers/todo_controller.dart';
import '../controllers/todo_state.dart';

// 1. Create Cubit (TodoCubit)
// 2. Write Logic in TodoCubit
// 3. Inject TodoCubit to Widget Tree with BlocProvider
// 4. Reuse data inside TodoCubit with BlocBuilder Widget
// 5. Reuse instance of TodoCubit -> context.read<TodoCubit>()

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final notesTextEditingController = TextEditingController();

  @override
  void dispose() {
    notesTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo App')),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: notesTextEditingController,
                    decoration: InputDecoration(
                      hintText: 'Write your notes here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.read<TodoCubit>().addTodo(notesTextEditingController.text);
                    notesTextEditingController.clear();
                  },
                  child: Text('Add +'),
                ),
              ],
            ),
          ),

          BlocBuilder<TodoCubit, TodoState>(
            builder: (context, state) {
              if (state.todos.isEmpty) {
                return Center(
                  child: Text('Your todos are empty, please add a new one!'),
                );
              }

              return ListView.builder(
                itemCount: state.todos.length,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final item = state.todos[index];
                  return Dismissible(
                    key: Key(item.id.toString()),
                    background: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.centerRight,
                      color: Colors.red,
                      child: Icon(Icons.delete_forever, color: Colors.white,),
                    ),
                    onDismissed: (_) {
                      context.read<TodoCubit>().removeTodo(item.id);
                    },
                    child: ListTile(
                      title: Text(item.title),
                      trailing: Checkbox(
                        value: item.isChecked,
                        onChanged: (val) {
                          context.read<TodoCubit>().toggleCompleted(item.id);
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
