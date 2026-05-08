import 'package:flutter/material.dart';
import 'package:flutter_firebase/configs/app_color.dart';
import 'package:flutter_firebase/models/todo_model.dart';
import 'package:flutter_firebase/screens/todo/empty_state_widget.dart';
import 'package:flutter_firebase/screens/todo/section_header_widget.dart';
import 'package:flutter_firebase/screens/todo/todo_dialog_widget.dart';
import 'package:flutter_firebase/screens/todo/todo_item_widget.dart';
import 'package:flutter_firebase/services/todo_service.dart';
import 'package:flutter_firebase/utils/todo_sort_utils.dart';
import 'package:provider/provider.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = Provider.of<List<TodoModel>>(context);
    final databaseService = Provider.of<TodoService>(context, listen: false);

    // Filter and sort todos
    final pendingTodos = TodoSortUtils.sortPendingTodos(
      todos.where((todo) => !todo.isDone).toList(),
    );
    final completedTodos = todos.where((todo) => todo.isDone).toList();

    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(
        context,
        todos,
        pendingTodos,
        completedTodos,
        databaseService,
      ),
      floatingActionButton: _buildFloatingActionButton(
        context,
        databaseService,
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text(
        'My Todos',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    List<TodoModel> todos,
    List<TodoModel> pendingTodos,
    List<TodoModel> completedTodos,
    TodoService databaseService,
  ) {
    if (todos.isEmpty) {
      return const EmptyStateWidget();
    }

    return ListView(
      children: [
        if (pendingTodos.isNotEmpty) ...[
          SectionHeaderWidget(title: 'Pending Tasks (${pendingTodos.length})'),
          ...pendingTodos.map(
            (todo) => TodoItemWidget(
              todo: todo,
              databaseService: databaseService,
              onEdit: (editedTodo) {
                showTodoDialog(context, databaseService, todo: editedTodo);
              },
            ),
          ),
        ],
        if (completedTodos.isNotEmpty) ...[
          SectionHeaderWidget(
            title: 'Completed Tasks (${completedTodos.length})',
          ),
          ...completedTodos.map(
            (todo) => TodoItemWidget(
              todo: todo,
              databaseService: databaseService,
              onEdit: (editedTodo) {
                showTodoDialog(context, databaseService, todo: editedTodo);
              },
            ),
          ),
        ],
      ],
    );
  }

  FloatingActionButton _buildFloatingActionButton(
    BuildContext context,
    TodoService databaseService,
  ) {
    return FloatingActionButton(
      onPressed: () {
        showTodoDialog(context, databaseService);
      },
      backgroundColor: AppColors.primary,
      child: const Icon(Icons.add, color: Colors.white),
    );
  }
}
