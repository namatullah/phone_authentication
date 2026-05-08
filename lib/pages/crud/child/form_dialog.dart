import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FormDialog extends StatefulWidget {
  final DocumentSnapshot? doc;
  const FormDialog({super.key, this.doc});

  @override
  State<FormDialog> createState() => _FormDialogState();
}

class _FormDialogState extends State<FormDialog> {
  TextEditingController nameController = TextEditingController();
  TextEditingController positionController = TextEditingController();
  final CollectionReference items = FirebaseFirestore.instance.collection(
    "crudItems",
  );

  @override
  void initState() {
    super.initState();

    if (widget.doc != null) {
      nameController.text = widget.doc!['name'];
      positionController.text = widget.doc!['position'];
    }
  }

  void saveData() {
    if (widget.doc == null) {
      // CREATE
      items.add({
        'name': nameController.text,
        'position': positionController.text,
      });
    } else {
      // UPDATE
      items.doc(widget.doc!.id).update({
        'name': nameController.text,
        'position': positionController.text,
      });
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.doc == null ? "Create Item" : "Update Item",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),

                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.red),
                ),
              ],
            ),

            commonTextField("eg. Nuyan", "Name", nameController),
            commonTextField(
              "eg. Software Developer",
              "Position",
              positionController,
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveData,
              child: Text(widget.doc == null ? "Create" : "Update"),
            ),
          ],
        ),
      ),
    );
  }

  Padding commonTextField(hint, label, controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.black, width: 2),
          ),
        ),
      ),
    );
  }
}
