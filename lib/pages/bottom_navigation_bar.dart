import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/home_page.dart';
import 'package:flutter_learning/pages/profile_page.dart';
import 'package:flutter_learning/pages/settings_page.dart';

class BottomNavigation extends StatefulWidget {
   BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
   int _selectedPage = 0;

  List pages = [
    HomePage(),
    ProfilePage(),
    SettingsPage()
  ];

  void _updateBottombarIndex(int index){
      setState(() {
        _selectedPage = index;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: pages[_selectedPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPage,
        onTap: _updateBottombarIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
