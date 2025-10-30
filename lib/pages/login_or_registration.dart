import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/login_page.dart';
import 'package:flutter_learning/pages/registration_page.dart';

class LoginOrRegistration extends StatefulWidget {
  const LoginOrRegistration({super.key});

  @override
  State<LoginOrRegistration> createState() => _LoginOrRegistrationState();
}

class _LoginOrRegistrationState extends State<LoginOrRegistration> {

  bool showLoginPage = true;

  onTap(){
    setState(() {
      showLoginPage =! showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if(showLoginPage){
      return LoginPage(onTap: onTap);
    }else{
      return RegistrationPage(onTap: onTap);
    }

  }
}
