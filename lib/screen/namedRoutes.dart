import 'package:demo/screen/list2.dart';
import 'package:demo/screen/table2.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/':(context) => TableExample2(),
        '/list':(context) => CustomListView()
      },
    );
  }
}
