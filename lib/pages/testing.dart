import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/item_list.dart';
class Testing extends StatelessWidget {
  const Testing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: Text("Testing", style: TextStyle(color: Colors.white),), leading: Icon(Icons.menu, color: Colors.white,),
        actions: [Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Icon(Icons.logout, color: Colors.white,),
      ),], backgroundColor: Colors.red,),
      /*body: ListView(
        children: [
          Container(height: 300, color: Colors.redAccent,),
          Container(height: 300, color: Colors.red[100],),
          Container(height: 300, color: Colors.red[50],),
        ],
      )*/
      // body: ListView.builder(
      //     itemCount: 32,
      //
      //     // itemBuilder: (context, index) => ListTile(title: Text(index.toString()),)),
      //     itemBuilder: (context, index) => ItemList(text: index.toString()))
      
      body: GridView.builder(
          itemCount: 26,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemBuilder: (context, index) => ItemList(text: index.toString())),
    );
  }
}
