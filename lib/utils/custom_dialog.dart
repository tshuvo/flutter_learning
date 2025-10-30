import 'package:flutter/material.dart';
import 'package:flutter_learning/utils/custom_button.dart';
class CustomizedDialog extends StatelessWidget {
  VoidCallback onSave;
  VoidCallback onCancel;
  final mController;
  CustomizedDialog({super.key, required this.mController, required this.onSave, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellowAccent,
      content: Container(
        height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: mController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add a new task"
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomButton(onPressed: onSave, buttonText: "Save", mColor: Colors.lightBlue,),
                const SizedBox(width: 8,),
                CustomButton(onPressed: onCancel, buttonText: "Cancel", mColor: Colors.lightBlue,),
              ],

            )
          ],
        ),
      ),
    );
  }
}
