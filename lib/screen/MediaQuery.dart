import 'package:demo/screen/components/containerrr.dart';
import 'package:flutter/material.dart';

class MediaQueryExample extends StatelessWidget {
  const MediaQueryExample({super.key});

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: screenwidth * 0.3,
            height: screenheight * 0.3,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors:[Colors.blue,Colors.red],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight)
            ),
          ),
          Mycontainer(color: Colors.black,width: 100,height: 100,onTap: () => print("box 1 tapped")),
          Mycontainer(color: Colors.red,width: 200,height: 100,onTap: () => print("box 2 tapped"))
        ],
      ),
      
    );
  }
}

