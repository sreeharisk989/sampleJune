import 'package:flutter/material.dart';

class ListExample extends StatelessWidget {
   ListExample({super.key});

  final mylist = List.generate(50, (index) => 'Product $index');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("List 2"),
        ),
          body: ListView.builder(
        itemCount: mylist.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile( 
              title: Text("this is a list tile $index"),
            ),
          );
        },
      ),
    );
  }
}