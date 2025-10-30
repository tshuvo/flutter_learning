import 'package:flutter/material.dart';
class  DialogBox extends StatelessWidget {

  TextEditingController inputTextController = TextEditingController();
  // VoidCallbackAction saveFunction = ;
  // VoidCallbackAction cancelFunction;

  DialogBox({super.key, required inputTextController});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(height: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextField(
            controller: inputTextController,
            decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Task name'),
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              ElevatedButton(onPressed: (){}, child: Text('Save'),),
              ElevatedButton(onPressed: (){
                Navigator.pop(context);
              }, child: Text('Cancel')),
            ],),
          )
        ],
      ),
      ),
      backgroundColor: Colors.yellow,

    );
  }
}
