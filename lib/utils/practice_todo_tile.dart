import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class PracticeTodoTile extends StatelessWidget {
  String? taskName;
  bool? isTaskCompleted;
  void Function(bool?)? onChanged;
  void Function(BuildContext)? deleteFunction;

  PracticeTodoTile({
    super.key,
    required this.taskName,
    required this.isTaskCompleted,
    required this.onChanged,
    required this.deleteFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, right: 12, bottom: 12, top: 4),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: CupertinoColors.systemYellow,
          ),
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              Checkbox(value: isTaskCompleted, onChanged: onChanged),
              Expanded(
                child: Text(
                  taskName!,
                  style: TextStyle(
                    fontSize: 18,
                    decoration: isTaskCompleted!
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
