import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/home.dart' show HomeScreen;

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
   Future.delayed(Duration(seconds: 3),(){
     Navigator.push(context,
         MaterialPageRoute(builder: (context)=>HomeScreen()));
   });
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('images/Quiz Logo.PNG'),
         CircularProgressIndicator(
           color: Colors.white,
         ),




        ],
      ),
    );
  }

}