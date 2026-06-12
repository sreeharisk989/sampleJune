import 'package:flutter/material.dart';

class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.extent(
          maxCrossAxisExtent: 120,
          //shrinkWrap: true,
          //physics: const NeverScrollableScrollPhysics(),
          children: List.generate(
            10,
            (index) => Container(
              color: Colors.amber,
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      "assets/images/car.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Text("Hello"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
