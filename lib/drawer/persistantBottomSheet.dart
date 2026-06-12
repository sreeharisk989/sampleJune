import 'package:flutter/material.dart';

class PersistantExample extends StatelessWidget {
  PersistantExample({super.key});

  @override
  final gkey = new GlobalKey<ScaffoldState>();
  Widget build(BuildContext context) {
    return Scaffold(
      key: gkey,
      body: Center(
        child: MaterialButton(
          onPressed: () {
            displayButtonSheet(context);
          },

          color: Colors.amberAccent,
        ),
      ),
    );
  }

  void displayButtonSheet(BuildContext context) {
    gkey.currentState?.showBottomSheet((context) {
      return Container(
        height: 200,
        width: double.infinity,
        color: Colors.grey,
        alignment: Alignment.center,
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("close button sheet"),
        ),
      );
    });
  }
}
