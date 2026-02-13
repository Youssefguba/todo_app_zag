import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    final todoController = Provider.of<TodoController>(context, listen: false);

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
                    controller: todoController.notesTextEditingController,
                    decoration: InputDecoration(
                      hintText: 'Write your notes here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    todoController.addTodo();
                    todoController.notesTextEditingController.clear();
                  },
                  child: Text('Add +'),
                ),
              ],
            ),
          ),

          Consumer<TodoController>(
            builder: (context, TodoController controller, _) {
              if (controller.todos.isEmpty) {
                return Center(
                  child: Text('Your todos are empty, please add a new one!'),
                );
              }

              return ListView.builder(
                itemCount: controller.todos.length,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final item = controller.todos[index];
                  return Dismissible(
                    key: Key(item.id.toString()),
                    background: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.centerRight,
                      color: Colors.red,
                      child: Icon(Icons.delete_forever, color: Colors.white,),
                    ),
                    onDismissed: (_) {
                      controller.removeTodo(item.id);

                    },
                    child: ListTile(
                      title: Text(item.title),
                      trailing: Checkbox(
                        value: item.isChecked,
                        onChanged: (val) {
                          controller.toggleCompleted(item.id);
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
