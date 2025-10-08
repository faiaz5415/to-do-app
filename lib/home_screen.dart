import 'package:flutter/material.dart';
import 'package:to_do_app/new_todo_screen.dart';
import 'tado_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Todo> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List')),
      body: Expanded(
        child: ListView.builder(
          itemCount: todoList.length,
          itemBuilder: (context, index) {
            Todo todo = todoList[index];
            return ListTile(
              onLongPress: (){
                setState(() {
        
                });
                todoList.remove(todo);
              },
              title: Text(todo.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(todo.description),
                  Text('Created Date: ${todo.createDate}'),
                ],
              ),
              trailing: Text(todo.status),
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Todo todo = Todo(
          //   title: 'Dummy title',
          //   description: 'Attend class',
          //   status: 'pending',
          //   createDate: DateTime.now(),
          // );
          // todoList.add(todo);
          // setState(() {
          // });
          Todo? todo = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return NewTodoScreen();
              },
            ),
          );
          if (todo != null){
            todoList.add(todo);
            setState(() {

            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
