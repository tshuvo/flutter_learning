import 'package:flutter/material.dart';
import 'package:flutter_learning/models/list_model.dart';
import 'package:flutter_learning/pages/bottom_navigation_bar.dart';
import 'package:flutter_learning/pages/counter_app.dart';
import 'package:flutter_learning/pages/first_one.dart';
import 'package:flutter_learning/pages/login_or_registration.dart';
import 'package:flutter_learning/pages/nab_drawer.dart';
import 'package:flutter_learning/pages/nav_drawer_test.dart';
import 'package:flutter_learning/pages/navigation_drawer.dart';
import 'package:flutter_learning/pages/practice.dart';
import 'package:flutter_learning/pages/practice_todo_list.dart';
import 'package:flutter_learning/pages/testing.dart';
import 'package:flutter_learning/pages/todo_main_page.dart';
import 'package:flutter_learning/utils/item_list.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  List names = ["Taiful", "Shuvo", "Parash"];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: TodoMainPage(mainData: new ModelOfList("name", "id", "sreni")),
      home: LoginOrRegistration(),
      routes: {
        '/navigationdrawer' : (context) => FirstOne(),
        '/bottomNavigation' : (context) => BottomNavigation(),
      },
     theme: ThemeData(appBarTheme: AppBarTheme(backgroundColor: Colors.yellow, foregroundColor: Colors.green,)),
    );
  }
}
