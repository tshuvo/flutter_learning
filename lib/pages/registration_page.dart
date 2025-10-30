import 'package:flutter/material.dart';

class RegistrationPage extends StatelessWidget {

  void Function() onTap;

  RegistrationPage({super.key, required this.onTap});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(child: GestureDetector(
          onTap: onTap,
          child: Text("Registration page")),)),
    );
  }
}
