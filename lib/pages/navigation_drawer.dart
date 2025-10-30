import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/first_one.dart';

class SecondPage extends StatelessWidget {
  SecondPage({super.key});

  List names = ["shuvo", "taiful", "hasan"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Navigation Drawer")),
      drawer: Drawer(
        backgroundColor: Colors.purple[50],
        child: Column(
          children: [
            DrawerHeader(
              child: Icon(Icons.person, color: Colors.white, size: 60),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("HOME"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => FirstOne()));
                // Navigator.pushNamed(context, '/navigationdrawer');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("SETTINGS"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bottomNavigation');
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) => ListTile(
          title: Text(names[index]),
          onTap: () {
            print(names[index]);
          },
        ),
      ),
    );
  }
}
