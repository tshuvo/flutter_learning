import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FirstOne extends StatelessWidget {
  const FirstOne({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //first widget  scaffold
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // backgroundColor: Colors.lightBlueAccent,
        appBar: AppBar(
          title: Text("Home page", style: TextStyle(color: Colors.white)),
          elevation: 0,
          leading: Icon(Icons.menu, color: Colors.white),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.logout),
            ),
          ],
          backgroundColor: Colors.purple,
        ),

        //second widget container
        // body: Center(
        //   child: Container(
        //     height: 200,
        //     width: 200,
        //     // color: Colors.purple,
        //     // padding: EdgeInsets.all(35),
        //     // padding: EdgeInsets.symmetric(vertical: 25, horizontal: 25),
        //     alignment: Alignment.center,
        //     decoration: BoxDecoration(
        //       color: Colors.purple,
        //       borderRadius: BorderRadius.circular(12)
        //     ),
        //     // padding: EdgeInsets.only(left: 25,top: 30),
        //     // 3rd widget TEXT
        //     // child: Text('data', style: TextStyle(color: Colors.white, fontSize: 32, ),),
        //
        //     //4th widget ICON
        //     child: Icon(Icons.favorite,
        //       size: 34,
        //       color: Colors.white,),
        //
        //     //5th widget CENTER
        //
        //   ),
        // ),

        //6th widget Column
        // body: Column(
        //   // mainAxisAlignment: MainAxisAlignment.center,
        //   // crossAxisAlignment: CrossAxisAlignment.center,
        //   children: [
        //     Container(
        //       height: 200,
        //       color: Colors.purple,
        //     ),
        //     Container(
        //       height: 200,
        //       color: Colors.purple[200],
        //     ),
        //
        //     //7th widget Expanded
        //     // in expanded ... flex is the ratio ...
        //     Expanded(
        //       child: Container(
        //         color: Colors.purple[100],
        //       ),
        //     ),
        //
        //   ],
        //
        // ),

        //8th widget ROW

        //9th widget LIST VIEW
        // body: ListView(
        //   // scrollDirection: Axis.horizontal,
        //   children: [
        //     Container(height: 350,
        //     color: Colors.purpleAccent,),
        //     Container(height: 350,
        //     color: Colors.purple,),
        //     Container(height: 350,
        //     color: Colors.purple[300],)
        //   ],
        // ),

        // //List view expanded
        // body: ListView.builder(
        //   itemCount: 10,
        //   itemBuilder: (context, index) =>
        //       ListTile(title: Text(index.toString())),
        // ),

        //10th widget GridView

        // body: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
        //   itemCount: 64,
        //   itemBuilder: (context,index) => Container(
        //     color: Colors.deepPurple,
        //     margin: EdgeInsets.all(2),
        //   ),
        // ),

        //11th widget Stack

        // body: Stack(
        //   alignment: Alignment.bottomRight,
        //   children: [
        //     Container(height: 300, width: 300, color: Colors.deepPurple,),
        //     Container(height: 200, width: 200, color: Colors.deepPurple[200],),
        //     Container(height: 100, width: 100, color: Colors.deepPurple[300],),
        //   ],
        // ),

        //12th widget gesture detector

        // body: GestureDetector(
        //   onTap: (){
        //     print("tapped");
        //   },
        //   child: Container(
        //     alignment: Alignment.center,
        //     height: 100,
        //     color: Colors.grey,
        //     width: 100,
        //     child: Text('tap me'),
        //   ),
        // ),

        body: ListView.builder(
            itemCount: 32,
            itemBuilder: (context, index) => ListTile(
          title: Container(
              color: CupertinoColors.activeBlue,
              alignment: Alignment.center,
              padding: EdgeInsets.all(10),
              child: Text(index.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 32),)),
        )),
      ),
    );
  }
}
