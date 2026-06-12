//import 'package:demo/screen/list.dart';
//import 'package:demo/screen/list2.dart';
//import 'package:demo/screen/list3.dart';
//import 'package:demo/screen/list4.dart';
//import 'package:demo/screen/list5.dart';
//import 'package:demo/screen/MediaQuery.dart';
//import 'package:demo/screen/bottombar.dart';
//import 'package:demo/screen/listscroll.dart';
//import 'package:demo/screen/staggered.dart';
//import 'package:demo/screen/staggeredgridExample.dart';
//import 'package:demo/screen/staggeredGridView.dart';
//import 'package:demo/screen/stackwidget.dart';
//import 'package:demo/screen/whatsappScreen.dart';
//import 'package:demo/screen/list6.dart';
//import 'package:demo/screen/appbar.dart';
//import 'package:demo/screen/login.dart';
//import 'package:demo/screen/gridview.dart';
//import 'package:demo/screen/gridviewExample.dart';
import 'package:demo/drawer/drawerExample.dart';
import 'package:demo/drawer/persistantBottomSheet.dart';
import 'package:demo/screen/LinearGradient.dart';
import 'package:demo/screen/MediaQuery.dart';
import 'package:demo/screen/alertCustom.dart';
import 'package:demo/screen/animations.dart';
import 'package:demo/screen/expanded.dart';
import 'package:demo/screen/facebook.dart';
import 'package:demo/screen/flex.dart';
import 'package:demo/screen/flipkart.dart';
import 'package:demo/screen/gridview.dart';
import 'package:demo/screen/list5.dart';
import 'package:demo/screen/list6.dart';
import 'package:demo/screen/listscroll.dart';
import 'package:demo/screen/ratingBar.dart';
import 'package:demo/screen/shrinkwrap.dart';
import 'package:demo/screen/singleChild.dart';
import 'package:demo/screen/sliverAppBarExample.dart';
import 'package:demo/screen/table2.dart';
import 'package:demo/screen/tableExample.dart';
import 'package:demo/screen/wrapExample.dart';
//import 'package:demo/screen/snackbarExample.dart';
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
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  MediaQueryExample()
    );
  }
}

