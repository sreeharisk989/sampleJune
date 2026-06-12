import 'package:flutter/material.dart';

class ListViewExample2 extends StatelessWidget {
  const ListViewExample2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView'),
        centerTitle: true,
      ),
      body: ListView.builder(itemBuilder: (context, index) {
        
        return Column(
          children: [
            Container( 
              height: 60,
              width: double.infinity,
              child: Text("Text 1"),
              decoration: BoxDecoration(
                border: BoxBorder.all()
              ),
            ),
             Row(
               children: [
                 Container(
                  height: 60,
                  width: 140,
                  child: Text("Text 2"),
                  decoration: BoxDecoration(
                    border: Border.all()
                  ),
                             ),
                 Container(
                  height: 60,
                  width: 140,
                  child: Text("Text 3"),
                  decoration: BoxDecoration(
                    border: Border.all()
                  ),
                             ),            
               ],
             ),
            
          ],
        );
      },
      itemCount: 1,
      ),
      
    );
  }
}