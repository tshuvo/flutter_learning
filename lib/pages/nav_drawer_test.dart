import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/home_page.dart';
import 'package:flutter_learning/pages/profile_page.dart';
import 'package:flutter_learning/pages/settings_page.dart';

class NavDrawerTest extends StatefulWidget {


   NavDrawerTest({super.key});

  @override
  State<NavDrawerTest> createState() => _NavDrawerTestState();
}

class _NavDrawerTestState extends State<NavDrawerTest> {
  int _currentIndex = 0;

  List pages = [HomePage(), SettingsPage(), ProfilePage()];

  onBottomNavTap(int index){
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow,
      appBar: AppBar( elevation: 0,),
      drawer: Drawer(

        child: Column(
          children: [
            DrawerHeader(child: Text('Taiful Hasan Mahmud')),
            ListTile(title: Text("HOME"), leading: Icon(Icons.home), onTap: (){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));},),
            ListTile(title: Text("Settings"), leading: Icon(Icons.settings), onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()));
            },),
            ListTile(title: Text("Profile"), leading: Icon(Icons.person), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage())),),
          ],
        ),
      ),
      body: pages[_currentIndex],

      /*bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: Colors.blue,
          selectedItemColor: Colors.yellow,
          unselectedItemColor: Colors.white,
          onTap: onBottomNavTap,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home, ), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.settings, ), label: "Settings"),
            BottomNavigationBarItem(icon: Icon(Icons.person, ), label: "Profile"),

      ]),*/
    );
  }
}
