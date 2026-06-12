import 'package:flutter/material.dart';

class ExpandedExample extends StatelessWidget {
  const ExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: 200,
                  height: 100,
                  color: Colors.amber,
                ),
              ),
              Expanded(
                child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.orange,
                ),
              ),
              Container(
                width: 200,
                height: 100,
                color: Colors.red,
              )
            ],
          ),
        ),
      ),
    );
  }
}