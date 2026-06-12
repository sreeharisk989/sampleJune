import 'package:flutter/material.dart';

class AppbarExample extends StatelessWidget {
  const AppbarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        leading: Icon(Icons.arrow_back),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,

        title: Text("AppBar"),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 10,),
          Icon(Icons.shop_2_rounded)
        ],
      ),
    );
  }
}