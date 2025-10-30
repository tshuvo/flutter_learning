import 'package:flutter/material.dart';
class LoginPage extends StatelessWidget {

  void Function() onTap;
  LoginPage({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(child: GestureDetector(
          onTap: onTap,
          child: Text("Login page", style: TextStyle(fontSize: 30),)),)),
    );
  }
}
