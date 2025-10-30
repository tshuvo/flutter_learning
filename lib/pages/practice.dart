import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  int _calculateData = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text("Calculator"), backgroundColor: Colors.grey, elevation: 0,),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(

            flex: 1,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(2),border: Border.all(style: BorderStyle.solid, width: 2, color: CupertinoColors.inactiveGray)),
              child: Text(
                _calculateData.toString(),
                style: TextStyle(fontSize: 50),
              ),
            ),
          ),

          Expanded(
            flex: 1,
            child: Row(children: [
              buildButton("1", Colors.black),
              buildButton("2", Colors.black),
              buildButton("3", Colors.black),
              buildButton("/", Colors.purple),

            ]),
          ),

          Expanded(

            flex: 1,
            child: Row(
              children: [
                buildButton("4", Colors.black),
                buildButton("5", Colors.black),
                buildButton("6", Colors.black),
                buildButton("+", Colors.purple),
              ],
            ),
          ),
          Expanded(

            flex: 1,
            child: Row(
              children: [
                buildButton("7", Colors.black),
                buildButton("8", Colors.black),
                buildButton("9", Colors.black),
                buildButton("-", Colors.purple),
              ],
            ),
          ),
          Expanded(

            flex: 1,
            child: Row(
              children: [
                buildButton("0", Colors.black),
                buildButton("00", Colors.black),
                buildButton("*", Color(0xFF27B080)),
                buildButton("=", Colors.purple),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildButton(String text, Color color) {
  return Expanded(
    flex: 3,
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          print(text);
        },
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 24)),

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: EdgeInsets.all(8),
          minimumSize: Size(double.infinity, double.infinity)
        ),
      ),
    ),
  );
}
