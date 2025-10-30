import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
class ItemList extends StatelessWidget {
  String text;

  ItemList({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>tapped(text),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          color: Colors.blueGrey
        ),
        margin: EdgeInsets.all(10),
        child: Center(child: Text(text, style: TextStyle(color: Colors.lightGreenAccent, fontSize: 30, fontWeight: FontWeight.bold),)),
      ),
    );
  }

  tapped(text){
    Fluttertoast.showToast(msg: text,toastLength: Toast.LENGTH_SHORT);
  }

}
