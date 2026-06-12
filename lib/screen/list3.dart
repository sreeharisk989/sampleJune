import 'package:flutter/material.dart';

class ListViewExample extends StatelessWidget {
  const ListViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView.separated(
        itemCount: 10,
        separatorBuilder: (context, index) {
          return Divider();
        },
        itemBuilder: (context, index) {
          return ListTile(
              title: Text("ITEM $index"),
          );
        },
      ),


      //-------------------------------------------
      // body: ListView.builder(
      //   itemCount: 100,
      //   itemBuilder: (context,index){
      //     return ListTile(
      //         title: Text('Item $index'),
      //     );
      //   },
      // ),
      //------------------------------------------
    );
  }
}