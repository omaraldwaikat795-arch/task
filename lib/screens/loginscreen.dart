import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:untitled17/screens/signup.dart';

class Loginscreen extends StatefulWidget {
   Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool ispassword = true;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loginscreen'),
        centerTitle: true,
      ),
      body: Center(
        child:SingleChildScrollView(
          child: Column(
            children: [
              Image.network("https://images.unsplash.com/photo-1526779259212-939e64788e3c?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8ZnJlZSUyMGltYWdlc3xlbnwwfHwwfHx8MA%3D%3D",
                width:width*0.8,
                height:height*0.3,
                fit: BoxFit.contain,
              ),
              SizedBox(height: height*0.02,),
              Text("welcomback !",style: TextStyle(
                color: Colors.amber,
                fontSize: 25,),
              ),
              SizedBox(height: height*0.02,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                    controller: emailController,
                  decoration:InputDecoration(
                    label: Text("Email"),
                    hintText: "pleas enter text",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        )
                  ),
                ),
              ),
              SizedBox(height: height*0.02,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  obscureText: ispassword,
                  controller: passwordController,
                  decoration:InputDecoration(
                    suffixIcon: IconButton(onPressed:(){
                      setState(() {
                        ispassword = ! ispassword;
          
                      });
                    } ,icon: Icon(Icons.remove_red_eye),),
                      label: Text("password"),
                      hintText: "pleas enter text",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                  ),
                ),
              ),
              SizedBox(height: height*0.02,),
              InkWell(
               onTap: (){
                 print("login");
                 print("email is : ${emailController.text}");
                 print("password is: ${passwordController.text}");
               },
                child: Container(
                  height: height*0.05,
                  width: width*0.88,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(child: Text("login")),
                ),
              ),
            Row(
          mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("dont have an account ?"),
                TextButton(
                  onPressed: () {
                    print("sign up");
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));
                  },
                  child: Text("sign up"),
                ),
              ],
            )
          
            ],
          ),
        ),
      ),
    );
  }
}
