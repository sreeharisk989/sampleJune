import 'package:flutter/material.dart';

class StackWidgetExample extends StatelessWidget {
  const StackWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        height: 250,
        width: 250,
        color: Colors.amber,
        child: Align(
          alignment: Alignment.topRight,
          child: Container(
                width: 50,
                height: 50,
                color: const Color.fromARGB(255, 216, 52, 52),
              ),
      ),
      )
      // body: Center(
      //   child: Stack(
      //     children: [
      //       Container(
      //       width: 200,
      //       height: 300,
      //       color: Colors.amberAccent
      //       ),
      //        Positioned(
      //         top: 10,
      //         left: 20,
      //         child: Container(
      //           width: 50,
      //           height: 50,
      //           color: const Color.fromARGB(255, 216, 52, 52),
      //         ),
      //       ),
          
      //   ]),
      // ),
    );
  }
}