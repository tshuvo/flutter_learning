import 'package:flutter/material.dart';
import 'package:flutter_learning/models/list_model.dart';
class TodoMainPage extends StatefulWidget {

  ModelOfList mainData;

  TodoMainPage({super.key, required this.mainData});

  @override
  State<TodoMainPage> createState() => _TodoMainPageState();
}

class _TodoMainPageState extends State<TodoMainPage> {
  List<todoList> todoListData = [
    todoList("make tutorial", false),
    todoList("make tutorials and practice", false),
    todoList("make tutorials and practice 1", false),
    todoList("make tutorials and practice 2", false),

  ];
  
  checkBoxChanged(int index){
    setState(() {
      todoListData[index].isDone = !todoListData[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
          itemCount: todoListData.length,
          itemBuilder: (context, index) {
            /*return PracticeTodoTile(
              isChecked: todoListData[index].isDone,
              onChanged: (bool? value) => checkBoxChanged(index),
              title: todoListData[index].title,);*/

          }),
      floatingActionButton: FloatingActionButton(onPressed: (){}, child: Icon(Icons.add),),
    );
  }
}


class todoList{
  String title;
  bool isDone;

  todoList(this.title, this.isDone);


}
