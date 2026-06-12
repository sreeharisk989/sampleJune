import 'package:flutter/material.dart';

class SnackBarExample extends StatelessWidget {
  const SnackBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: MaterialButton(
          onPressed: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("hello",style: TextStyle(color: Colors.blue),),
            action: SnackBarAction(label: 'undo', onPressed: (){}),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height - 55,
              left: 16,
              right: 16
            ),
            
            )
            
            );
          },
          child: Text("Button"),
          minWidth: 100,
          height: 30,
          color: Colors.blue,
          shape: StadiumBorder(),
          clipBehavior: Clip.hardEdge,
        ),
      ),
    );
  }
}
