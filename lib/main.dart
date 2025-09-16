import 'package:flutter/material.dart';
import 'package:untitled17/screens/cost.dart';
import 'package:untitled17/screens/drawer_screen.dart';
import 'package:untitled17/screens/gread_view_screen.dart';
import 'package:untitled17/screens/home.dart';
import 'package:untitled17/screens/home_screen.dart';
import 'package:untitled17/screens/image.dart';
import 'package:untitled17/screens/list_view_screen.dart';
import 'package:untitled17/screens/login.dart';
import 'package:untitled17/screens/loginscreen.dart';
import 'package:untitled17/screens/signup.dart';
import 'package:untitled17/screens/sinars.dart';
import 'package:untitled17/screens/whatapp.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:HomeScreen(),


      );
  }
}
