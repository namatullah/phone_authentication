import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/models/todo_model.dart';
import 'package:flutter_firebase/screens/todo/todo_page.dart';
import 'package:flutter_firebase/services/todo_service.dart';
import 'package:provider/provider.dart';

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);
    final db = Provider.of<TodoService?>(context);

    if (user == null || db == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return StreamProvider<List<TodoModel>>.value(
      value: db.todos,
      initialData: [],
      child: const TodoPage(),
    );
  }
}
