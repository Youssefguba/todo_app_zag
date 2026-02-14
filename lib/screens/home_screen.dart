import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../blocs/todo_cubit/todo_cubit.dart';
import '../controllers/todo_controller.dart';
import '../models/todo_item.dart';

// المحرمات
// // Global Variable
// final TodoController todoController = TodoController();

// 1. Create ChangeNotifier Controller (TodoController)
// 2. Write Logic in TodoController
// 3. Inject TodoController to Widget Tree with ChangeNotifierProvider
// 4. Reuse data inside TodoController with Consumer Widget
// 5. Reuse instance of TodoController -> Provider.of<TodoController>(context, listen: false)

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // final todoCubit = Provider.of<TodoCubit>(context, listen: false);
    final todoCubit = context.read<TodoCubit>();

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
                    controller: todoCubit.notesTextEditingController,
                    decoration: InputDecoration(
                      hintText: 'Write your notes here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    todoCubit.addTodo();
                    todoCubit.notesTextEditingController.clear();

                    // todoController.addTodo();
                    // todoController.notesTextEditingController.clear();
                  },
                  child: Text('Add +'),
                ),
              ],
            ),
          ),

          BlocBuilder<TodoCubit, TodoState>(
            builder: (BuildContext context, TodoState state) {

              if (state is TodoInitial)  {
                return Center(child: Text('Your todos list is empty! $state'));
              }

              if (state is TodoSuccess) {
                return ListView.builder(
                  itemCount: state.todos.length,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final List<TodoItem> list = state.todos;
                    final item = list[index];
                    return Dismissible(
                      key: Key(item.id.toString()),
                      background: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        alignment: Alignment.centerRight,
                        color: Colors.red,
                        child: Icon(Icons.delete_forever, color: Colors.white),
                      ),
                      onDismissed: (_) {
                        todoCubit.removeTodo(item.id);
                      },
                      child: ListTile(
                        title: Text(item.title),
                        trailing: Checkbox(
                          value: item.isChecked,
                          onChanged: (val) {
                            todoCubit.toggleCompleted(item.id);
                          },
                        ),
                      ),
                    );
                  },
                );
              }

              // default widget
              return const Center(child: Text('No State!'));
            },
          ),

          // Consumer<TodoController>(
          //   builder: (context, TodoController controller, _) {
          //     if (controller.todos.isEmpty) {
          //       return Center(
          //         child: Text('Your todos are empty, please add a new one!'),
          //       );
          //     }
          //
          //     return ListView.builder(
          //       itemCount: controller.todos.length,
          //       physics: NeverScrollableScrollPhysics(),
          //       shrinkWrap: true,
          //       itemBuilder: (context, index) {
          //         final item = controller.todos[index];
          //         return Dismissible(
          //           key: Key(item.id.toString()),
          //           background: Container(
          //             padding: EdgeInsets.symmetric(horizontal: 16),
          //             alignment: Alignment.centerRight,
          //             color: Colors.red,
          //             child: Icon(Icons.delete_forever, color: Colors.white,),
          //           ),
          //           onDismissed: (_) {
          //             controller.removeTodo(item.id);
          //
          //           },
          //           child: ListTile(
          //             title: Text(item.title),
          //             trailing: Checkbox(
          //               value: item.isChecked,
          //               onChanged: (val) {
          //                 controller.toggleCompleted(item.id);
          //               },
          //             ),
          //           ),
          //         );
          //       },
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
