import 'package:flutter/material.dart';

class ListViewSeperated extends StatelessWidget {
  const ListViewSeperated({super.key});

  @override
  Widget build(BuildContext context) {
    final myList=List.generate(50, (index) => 'product $index');
    return Scaffold(
      appBar: AppBar(
        title: Text('ListViewSeparated'),
      ),
      body: ListView.separated(itemBuilder: ((context, index) {
        return Card(
            child: ListTile(
              title: Text('This is a listtile $index'),
            ),
        );
      }) ,
       separatorBuilder: (context, index) {
         if(index % 5 == 0){
          return Container(
            child: const Center(
              child: Text('this is a separator'),
            ),
          );
         }
         return const Divider();
       },
        itemCount: myList.length),
    );
  }
}