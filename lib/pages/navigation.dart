import 'package:flutter/material.dart';
import 'package:flutter_learning/pages/first_one.dart';
class Navigation extends StatelessWidget {
  const Navigation({super.key});

  @override
  Widget build(BuildContext mContext) {
    return Scaffold(
      appBar: AppBar(title: Text("Navigation"),),
      body: Container(
        child: ElevatedButton(onPressed: (){
          // Navigator.push(mContext, MaterialPageRoute(builder: (mContext) => FirstOne()));
          Navigator.pushNamed(mContext, '/navigationdrawer');

        }, child: Icon(Icons.arrow_circle_right)),
      ),
    );
  }
}
