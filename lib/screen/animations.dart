import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

class AnimationExample extends StatelessWidget {
  const AnimationExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.network("https://lottie.host/d509534f-d969-442e-8e3e-9ef01c433d64/emKnkGIzpQ.json",width: 200,height: 100),
            Lottie.asset("assets/images/598ef5a2-1183-11ee-b7ea-6b3d78d91f5a.json",width: 300,height: 300),
            SvgPicture.asset("assets/images/atlassian.svg")
            
          ],
          
        ),
      ),
    );
  }
}