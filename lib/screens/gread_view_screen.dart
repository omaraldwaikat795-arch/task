import 'package:flutter/material.dart';

import '../model/usermodel.dart';
import 'colors.dart';

class GreadViewScreen extends StatefulWidget {
  const GreadViewScreen({super.key});

  @override
  State<GreadViewScreen> createState() => _GreadViewScreenState();
}

class _GreadViewScreenState extends State<GreadViewScreen> {
  List<Usermodel> user = [
    Usermodel(id: 1, name: "ahmad", email: "ahmad@gmail.com", image: "Iamge"),
    Usermodel(id: 1, name: "ahmad", email: "ahmad@gmail.com", image: "Iamge"),
    Usermodel(id: 1, name: "ahmad", email: "ahmad@gmail.com", image: "Iamge"),
    Usermodel(id: 1, name: "ahmad", email: "ahmad@gmail.com", image: "Iamge"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("grid view"),
        centerTitle: true,
        backgroundColor: COLORs.primary,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: user.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(child: Column(
            children: [
              Text('index: ${user[index].id}'),
              Text('index: ${user[index].image}'),
              Text('index: ${user[index].name}'),
              Text('index: ${user[index].email}'),
            ],
          ),);
       },
      ),
    );
  }
}
