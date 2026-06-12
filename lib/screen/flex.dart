import 'package:flutter/material.dart';

class FlexExample extends StatelessWidget {
  const FlexExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Flexible(
              //fit: FlexFit.tight,
              //flex: 2,
              child: Container(
                height: 200,
                width: 150,
                color: Colors.amber,
              ),
            ),
            Flexible(
              fit: FlexFit.loose,
              flex: 3,
              child: Container(
                height: 200,
                width: 150,
                color: Colors.purple,
              ),
            ),
            Container(
              height: 200,
              width: 150,
              color: Colors.blue,
            )
          ],
        ),
      ),
    );
  }
}