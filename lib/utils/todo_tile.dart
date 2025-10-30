import 'package:flutter/material.dart';

class TodoTile extends StatelessWidget {
  final String taskName;
  final bool isTaskCompleted;
  final Function(bool?)? onChanged;

  TodoTile({super.key, required this.taskName, required this.isTaskCompleted, required this.onChanged});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, top: 25),
      child: Container(
        padding: EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.yellow,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          children: [
            Checkbox(value: isTaskCompleted, onChanged: onChanged, activeColor: Colors.black,),
            Text(taskName, style: TextStyle(decoration: isTaskCompleted? TextDecoration.lineThrough: TextDecoration.none),),
          ],
        ),
      ),
    );
  }
}
