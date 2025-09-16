import 'package:flutter/material.dart';
import 'package:untitled17/model/usermodel.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  List<Usermodel> users = [
    Usermodel(
      id: 1,
      name: "moahmmad",
      email: "mohamaad@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),
    Usermodel(
      id: 2,
      name: "ahmad",
      email: "ahmad@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),
    Usermodel(
      id: 3,
      name: "amr",
      email: "amr@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),
    Usermodel(
      id: 4,
      name: "omar",
      email: "omar@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),Usermodel(
      id: 5,
      name: "aref",
      email: "aref@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),Usermodel(
      id: 6,
      name: "yosef",
      email: "yosef@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),Usermodel(
      id: 7,
      name: "yazan",
      email: "yazan@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),Usermodel(
      id: 8,
      name: "hamada",
      email: "hamada@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),Usermodel(
      id: 9,
      name: "eyad",
      email: "eyad@gmail.com",
      image: "photo-1526779259212-939e64788e3c.jpeg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listview"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView.separated(
        itemCount: users.length,
      separatorBuilder: (context,index){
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
