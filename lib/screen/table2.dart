import 'package:demo/screen/list2.dart';
import 'package:flutter/material.dart';

class TableExample2 extends StatelessWidget {
  const TableExample2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          DataTable(
            columns: <DataColumn>[
              DataColumn(label: Text("name")),
              DataColumn(label: Text("age"))],
            rows: <DataRow>[
              DataRow(cells: <DataCell>[
                  DataCell(Text('Sarah')),
                  DataCell(Text('19')),
                  
          
                ],)
            ],
          ),
          RichText(text: TextSpan(
            style: TextStyle(
              fontWeight: FontWeight.bold
            ),
            children: [
              TextSpan(
                text: "hello\t",style: TextStyle(
                  color: Colors.red,
                  fontSize: 30
                )
                
              ),
              
              TextSpan(
                text: "hello",style: TextStyle(
                  color: const Color.fromARGB(255, 252, 223, 58),
                  fontSize: 30
                )
              )
            ]
          )),
          TextButton(onPressed: (){
            Navigator.pushNamed(context,'/list');
          },style: TextButton.styleFrom(
            backgroundColor: Colors.amber
          ), child: Text("click me"))
        ],
      ),

    );
  }
}
