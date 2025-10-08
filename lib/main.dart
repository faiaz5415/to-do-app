
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:to_do_app/home_screen.dart';

void main (){
  runApp(TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

