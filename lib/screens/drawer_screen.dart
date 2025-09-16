import 'package:flutter/material.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("drawer"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Column(
                children: [CircleAvatar(
                  backgroundImage: NetworkImage("https://images.unsplash.com/photo-1757492166964-518d2c8b9f41?q=80&w=765&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                ),
                  Text("data"),
                ],
              )),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("home"),
                onTap: (){},
              ),
              ListTile(leading: Icon(Icons.search),title: Text("search")),
              ExpansionTile(
                title: const Text('Expandable Category'),
                children: <Widget>[
                  ListTile(
                    title: const Text('Sub-item 1'),
                    onTap: () {
                      // Handle tap for Sub-item 1
                    },
                  ),
                  ListTile(
                    title: const Text('Sub-item 2'),
                    onTap: () {
                      // Handle tap for Sub-item 2
                    },
                  ),
                ],
              ),
            ],
          ),
      
        ),
      ),
    );
  }
}
