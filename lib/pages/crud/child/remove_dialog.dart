import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RemoveDialog extends StatelessWidget {
  final DocumentSnapshot doc;
  const RemoveDialog({super.key, required this.doc});

  @override
  Widget build(BuildContext context) {
    final CollectionReference items = FirebaseFirestore.instance.collection(
      "crudItems",
    );

    return AlertDialog(
      title: const Text('Delete item'),
      content: Text(
        "Are you sure you want to delete '${doc['name'] ?? 'this item'}'?",
      ),
      actions: [
        TextButton(
          onPressed: () {
            items.doc(doc.id).delete();
            Navigator.pop(context);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Item deleted")));
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text("Delete"),
        ),
      ],
    );
  }
}
