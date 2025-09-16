
import 'package:flutter/material.dart';

class Images extends StatelessWidget {
  const Images({super.key});

@override
  Widget build(BuildContext context) {
    var w = MediaQuery.of(context).size.width;
    var h = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Images"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center ,

          children: [
            Image.network("https://images.unsplash.com/photo-1526779259212-939e64788e3c?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8ZnJlZSUyMGltYWdlc3xlbnwwfHwwfHx8MA%3D%3D",
            width:w*0.9,
            height:h*0.2,
              fit: BoxFit.cover,
            ),
           // Image.asset(
             // "assest/images/photo-1526779259212-939e64788e3c.jpeg",
              //width:w*0.9,
              //height:h*0.2,
              //fit: BoxFit.cover,

         // ),
          ],
        ),
      ),
    );
  }
}
