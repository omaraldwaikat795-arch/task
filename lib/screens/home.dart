import 'package:flutter/material.dart';
import 'package:untitled17/screens/login.dart';

import 'colors.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("home"),
          backgroundColor: COLORs.primary2,
          centerTitle: true,
      ),

      bottomNavigationBar:BottomNavigationBar(
        items:
        [BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label: "home screen"),
        BottomNavigationBarItem(icon: Icon(Icons.percent),label: "profile screen"),
        ],
    ),
    );
  }
}
