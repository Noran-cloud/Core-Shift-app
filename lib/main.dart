import 'package:flutter/material.dart';
import 'package:newcoreshift/CompleteProfile.dart';
import 'package:newcoreshift/HomePage.dart';
import 'package:newcoreshift/Login.dart';
import 'package:newcoreshift/Register.dart';
//import 'package:newcoreshift/EnterPage1.dart';
import 'package:newcoreshift/StartPage.dart';
import 'package:newcoreshift/WelcomePage.dart';


void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness 3 in 1',
      debugShowCheckedModeBanner: false,
      // theme: ThemeData(
      //   //primaryColor: TColor.primaryColor1,
      //   //fontFamily: "Poppins" 
      // ),
      home: Home()  //StartPage(),
    );
  }
}