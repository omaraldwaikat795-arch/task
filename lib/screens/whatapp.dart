import 'package:flutter/material.dart';
import 'package:untitled17/model/usermodel.dart';

class Whatapp extends StatefulWidget {
  const Whatapp({super.key});

  @override
  State<Whatapp> createState() => _WhatappState();
}

class _WhatappState extends State<Whatapp> {
  List<Usermodel> users = [
    Usermodel(
      id: 1,
      name: "moahmmad",
      email: "mohamaad@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 2,
      name: "ahmad",
      email: "ahmad@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 3,
      name: "amr",
      email: "amr@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 4,
      name: "omar",
      email: "omar@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 5,
      name: "aref",
      email: "aref@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 6,
      name: "yosef",
      email: "yosef@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 7,
      name: "yazan",
      email: "yazan@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
    Usermodel(
      id: 8,
      name: "hamada",
      email: "hamada@gmail.com",
      image: "https://i.pravatar.cc/150g",
    ),
    Usermodel(
      id: 9,
      name: "eyad",
      email: "eyad@gmail.com",
      image: "https://i.pravatar.cc/150",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SizedBox(width: 10),
            Text(
              "WhatsApp",
              style: TextStyle(color: Colors.green, fontSize: 25),
            ),
          ],
        ),
        actions: [
          Icon(Icons.chat_outlined),
          SizedBox(width: 15),
          Icon(Icons.menu),
          SizedBox(width: 15),
        ],
      ),
      body: ListView.separated(
        itemCount: users.length,
        separatorBuilder: (context, index) {
          return Divider();
        },
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(users[index].image ?? ""),
              ),
              title: Text(users[index].name ?? "."),
              subtitle: Text(users[index].email ?? "/"),
            ),
          );
        },
      ),
    );
  }
}
