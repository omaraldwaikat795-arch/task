import 'package:flutter/material.dart';
import 'package:untitled17/screens/colors.dart';
import 'package:untitled17/screens/sinars.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(
        title: Text("Login"),
        centerTitle: true,
        backgroundColor: COLORs.primary2,

      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  // prefixIcon: Icon(Icons.email),
                  // suffixIcon: Icon(Icons.email),
                  // suffixText: "qwertyu",
                  icon: Icon(Icons.email),
                  // helperText: "please enter valid email ",
                  hintText: "please enter your email",
                  label: Text("email"),
                  // suffixStyle: TextStyle(
                  //   color: Colors.red
                  // )
                ),
                textAlign:TextAlign.start,
              ),
              SizedBox(height: 25,),
              TextField(
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  // prefixIcon: Icon(Icons.email),
                  // suffixIcon: Icon(Icons.email),
                  // suffixText: "qwertyu",
                  icon: Icon(Icons.password),
                  // helperText: "please enter valid email ",
                  hintText: "please enter your password",
                  label: Text("password"),
                  // suffixStyle: TextStyle(
                  //   color: Colors.red
                  // )
                ),
                textAlign:TextAlign.start,
              ),
              SizedBox(height: 25,),

              ElevatedButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Sinars(),));
              }, child: Text("login"))
            ],
          ),
        ),
      ),

    );
  }
}
