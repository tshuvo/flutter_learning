import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/home_page.dart';
class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {

  int _counter = 0;
  _incrementCounter(){
    setState(() {
      _counter++;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter"),),

    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Push to update as a counter!!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(_counter.toString(), style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
          ),
          ElevatedButton(onPressed: (){
            _incrementCounter();
          }, child: Text("push me"))
        ],
      ),
    )
    );

  }
}
