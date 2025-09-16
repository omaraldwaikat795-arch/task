import 'package:flutter/material.dart';
import 'package:untitled17/screens/drawer_screen.dart';
import 'package:untitled17/screens/gread_view_screen.dart';
import 'package:untitled17/screens/list_view_screen.dart';
import 'package:untitled17/screens/whatapp.dart';

import 'colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  List<Widget> screens = [
    Whatapp(),
    ListViewScreen(),
    DrawerScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      //appBar: AppBar(
        //title: Text("Home screen"),
        //centerTitle: true,
        //backgroundColor: Colors.red,
      //),
      body:Center(
        child:screens [_selectedIndex] ,
      ),
      bottomNavigationBar: BottomNavigationBar(
       // onTap: ,
        backgroundColor: COLORs.primary3,
          selectedItemColor: Colors.amber,
        selectedLabelStyle:   TextStyle(fontWeight:FontWeight.w700 ),
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex = index;
          });

        },

        items:[
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home screen"),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: "search screen"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "profile screen"),
          ],
      ),
    );
  }
}
