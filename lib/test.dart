import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';


class TestAll extends StatelessWidget {
  const TestAll({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('Home'), leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu)), actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.logout))
        ],),
        body: ListView.builder(
            itemCount: 20,
            itemBuilder: (context, index) => ListTile(
          title: Text("Selected Index: $index", style: TextStyle( ),),
        ))
      ),
    );
  }
}
