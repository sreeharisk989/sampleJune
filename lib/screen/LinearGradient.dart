import 'package:demo/screen/list2.dart';
import 'package:flutter/material.dart';
import 'package:splashscreen/splashscreen.dart';


class LinearGradientExample extends StatelessWidget {
  const LinearGradientExample({super.key});

  @override
  Widget build(BuildContext context) {
    return SplashScreen(
      useLoader: true,
      loadingTextPadding: EdgeInsets.all(7),
      styleTextUnderTheLoader: TextStyle(
        fontSize: 20
      ),
      backgroundColor: Colors.white,
      seconds: 5,
      navigateAfterSeconds: CustomListView(),
      title: const Text(
        "Sample App",
        style: TextStyle(fontSize: 30),
      ),
      image: Image.asset("assets/images/teddy.jpg"),
      loaderColor: Colors.amberAccent,
      loadingText: const Text('Please Wait.......'),
      photoSize: 40,
      gradientBackground: const LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topRight,
          colors: [
            Colors.green,
            Colors.yellow,
            Colors.pink,
            Colors.blue
          ]),
    );
  }
}