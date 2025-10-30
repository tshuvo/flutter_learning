import 'package:flutter/material.dart';
import 'package:flutter_learning/database/database_helper.dart';
import 'package:flutter_learning/pages/itemList.dart';
import 'package:flutter_learning/pages/item_list.dart';
import 'package:flutter_learning/utils/custom_dialog.dart';
import 'package:flutter_learning/utils/dialog_box.dart';
import 'package:flutter_learning/utils/practice_todo_tile.dart';

class PracticeTodoList extends StatefulWidget {
  const PracticeTodoList({super.key});

  @override
  State<PracticeTodoList> createState() => _PracticeTodoListState();
}

class _PracticeTodoListState extends State<PracticeTodoList> {
  final _controller = TextEditingController();
  DatabaseHelper dbHelper = new DatabaseHelper();

  List<ItemToDoList> datas = [
    // new ItemToDoList("Need to go university", false),
    // new ItemToDoList("Need to complete class", false),
    // new ItemToDoList("Need to go uncle house", false),
  ];

  void getData() async {
    List<ItemToDoList> dbData = await dbHelper.getAllData();
    setState(() {
      datas = dbData;
    });
  }

  checkBoxValueChanged(bool value, int index) {
    setState(() {

      datas[index].isCompleted = value;
      dbHelper.updateTask(datas[index]);
    });
  }

  onSave() {
    setState(() {
      datas.add(new ItemToDoList(_controller.text, false));
      dbHelper.insertTask(new ItemToDoList(_controller.text, false));
      print("should save successfully");
      _controller.clear();
      Navigator.of(context).pop();
    });
  }

  createNewTask() {
    // CustomDialog();
    showDialog(
      context: context,
      builder: (context) {
        // return AlertDialog();
        return CustomizedDialog(
          mController: _controller,
          onSave: onSave,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  deleteFunction(int index, int id) {
    setState(() {
      datas.removeAt(index);
      dbHelper.deleteTask(id);
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellowAccent,
      appBar: AppBar(
        title: Center(
          child: Text("To Do", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),

      // body: ListView(
      //   children: [
      //     PracticeTodoTile(taskName: "Ready to Go", isTaskCompleted: true, onChanged: (value)=>{},),
      //     PracticeTodoTile(taskName: "Ready to Continue", isTaskCompleted: false, onChanged: (value)=>{},),
      //     PracticeTodoTile(taskName: "Ready to Complete", isTaskCompleted: false, onChanged: (value)=>{},),
      //   ],
      // ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: Colors.yellowAccent,
        onPressed: () => createNewTask(),
      ),
      body: ListView.builder(
        itemCount: datas.length,
        itemBuilder: (context, index) {
          return PracticeTodoTile(
            taskName: datas[index].taskName,
            isTaskCompleted: datas[index].isCompleted,
            onChanged: (value) => checkBoxValueChanged(value!, index),
            deleteFunction: (context) => deleteFunction(index, datas[index].id!),
          );
        },
      ),
    );
  }
}
