import 'package:flutter/material.dart';

class ListViewExample6 extends StatelessWidget {
  const ListViewExample6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView'),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: 2,

        itemBuilder: (context, index) {

          // FIRST ITEM
          if (index == 0) {
            return Container(
              margin: EdgeInsets.all(10),
              height: 120,
              color: Colors.orange,

              child: Center(
                child: Text(
                  'Container 1',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            );
          }

          // SECOND ITEM -> ROW WITH 2 CONTAINERS
          return Row(
            children: [

              Expanded(
                child: Container(
                  margin: EdgeInsets.all(10),
                  height: 120,
                  color: Colors.blue,

                  child: Center(
                    child: Text(
                      'Container 2',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: Container(
                  margin: EdgeInsets.all(10),
                  height: 120,
                  color: Colors.green,

                  child: Center(
                    child: Text(
                      'Container 3',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}