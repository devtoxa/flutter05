import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Todo());
}

class TodoItem {
  String title;
  bool isDone;
  TodoItem({required this.title, this.isDone = false});
}

class Todo extends StatelessWidget {
  const Todo({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Todo App",
      debugShowCheckedModeBanner: false,
      home: const MyTodo(),
    );
  }
}

class MyTodo extends StatefulWidget {
  const MyTodo({super.key});
  @override
  State<MyTodo> createState() => MyTodoState();
}

class MyTodoState extends State<MyTodo> {
  final TextEditingController _textController = TextEditingController();
  final List<TodoItem> _todos = [
    TodoItem(title: "FloatingActionButton으로 팝업 띄우기", isDone: true),
    TodoItem(title: "오늘의 Todo"),
  ];

  void addTodo(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _todos.add(TodoItem(title: text.trim()));
    });
  }

  void _deleteTodo(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  void _toggleTodo(int index) {
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;
    });
  }

  void _showDialog(int? index) {
    final bool isEdit = (index != null);
    isEdit
        ? _textController.text = _todos[index].title
        : _textController.clear();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: isEdit ? const Text('할 일 수정') : const Text('할 일 추가'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _textController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '할 일',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                _textController.clear();
                Navigator.of(dialogContext).pop();
              },
              child: const Text('취소'),
            ),
            ElevatedButton(
              onPressed: () {
                isEdit
                    ? setState(() {
                        _todos[index].title = _textController.text;
                      })
                    : addTodo(_textController.text);
                _textController.clear();
                Navigator.of(dialogContext).pop();
              },
              child: isEdit ? const Text('수정') : const Text('추가'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('오늘의 할 일'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      body: _todos.isEmpty
          ? Center(child: Text('우측 하단에 있는 + 버튼을 눌러주세요'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _todos.length,
                    itemBuilder: (context, index) {
                      final todo = _todos[index];
                      return ListTile(
                        onTap: todo.isDone
                            ? () => {}
                            : () => _showDialog(index),
                        leading: Checkbox(
                          value: todo.isDone,
                          onChanged: (_) => {_toggleTodo(index)},
                        ),
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        trailing: IconButton(
                          onPressed: () => {_deleteTodo(index)},
                          icon: const Icon(
                            Icons.delete_outlined,
                            color: Colors.red,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showDialog(null),
        child: const Icon(Icons.add),
      ),
    );
  }
  @override
  void dispose(){
    _textController.dispose();
    super.dispose();
  }
}
