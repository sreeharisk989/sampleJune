import 'package:flutter/material.dart';

class DrawerExample extends StatelessWidget {
  const DrawerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.grey, title: Text("APP BAR")),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("Sreehari"),
              accountEmail: Text("sreehari@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/images/car.jpg'),
              ),
            ),
            ListTile(leading: Icon(Icons.alarm_rounded), title: Text("Alarm")),
          ],
        ),
      ),
      body: Container(),
      floatingActionButton:  FloatingActionButton(onPressed: () {
        showModalBottomSheet(context: context, builder: ((context) => Padding(
          
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("name"),
              TextField(),
              Text("email"),
              TextField(),
              MaterialButton(onPressed: (){},
              color: Colors.amber,)
            ],
          ),
        )));
      }),
    );
  }
}
