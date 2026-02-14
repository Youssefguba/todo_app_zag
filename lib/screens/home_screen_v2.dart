import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_zag/blocs/todo_cubit_new_version/todo_new_version_cubit.dart';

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

class HomeScreenV2 extends StatefulWidget {
  const HomeScreenV2({super.key});

  @override
  State<HomeScreenV2> createState() => _HomeScreenV2State();
}

class _HomeScreenV2State extends State<HomeScreenV2> {
  @override
  Widget build(BuildContext context) {
    // final todoCubitV2 = Provider.of<TodoCubit>(context, listen: false);
    final todoCubitV2 = context.read<TodoNewVersionCubit>();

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
                    controller: todoCubitV2.notesTextEditingController,
                    decoration: InputDecoration(
                      hintText: 'Write your notes here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    todoCubitV2.addTodo();
                    todoCubitV2.notesTextEditingController.clear();

                    // todoController.addTodo();
                    // todoController.notesTextEditingController.clear();
                  },
                  child: Text('Add +'),
                ),
              ],
            ),
          ),

          BlocBuilder<TodoNewVersionCubit, List<TodoItem>>(
            builder: (BuildContext context, List<TodoItem> todos) {
              print('GUBA :: my state $todos');
              if(todos.isEmpty) {
                return Center(child: Text('List is Empty, try to add new todo!'));
              } else {
                return ListView.builder(
                  itemCount: todos.length,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final List<TodoItem> list = todos;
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
                        todoCubitV2.removeTodo(item.id);
                      },
                      child: ListTile(
                        title: Text(item.title),
                        trailing: Checkbox(
                          value: item.isChecked,
                          onChanged: (val) {
                            todoCubitV2.toggleCompleted(item.id);
                          },
                        ),
                      ),
                    );
                  },
                );

              }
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
