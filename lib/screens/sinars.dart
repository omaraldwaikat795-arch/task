import 'package:flutter/material.dart';

class Sinars extends StatelessWidget {
  const Sinars({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("regester"),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextField(
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),

                  hintText: "please enter your name",
                  label: Text("name"),
                ),

                textAlign: TextAlign.start,
              ),
              SizedBox(height: 25,),

              TextField(
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),

                  hintText: "please enter your pass",
                  label: Text("pass"),
                ),
                textAlign: TextAlign.start,
              ),
              SizedBox(height: 25,),

              TextField(
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),

                  hintText: "please enter your confirmpass",
                  label: Text("confirm"),
                ),
                textAlign: TextAlign.start,
              ),

              SizedBox(height: 25),
              ElevatedButton(onPressed: () {}, child: Text("Regester")),
            ],
          ),
        ),
      ),
    );
  }
}
