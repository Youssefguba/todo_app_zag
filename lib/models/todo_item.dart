class TodoItem {
  final int id;
  final String title;
  bool isChecked;

  TodoItem({required this.title, required  this.id, this.isChecked = false});

  @override
  String toString() {
    return 'Todo title is: $title and id is $id';
  }
}