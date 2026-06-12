

import 'package:flutter/material.dart';

class Mycontainer extends StatelessWidget {
  Color color ;
  double? width;
  double? height;
  VoidCallback? onTap;
   Mycontainer({
    required this.color,
    this.width,
    this.height,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        color: color
      ),
    );
  }
}