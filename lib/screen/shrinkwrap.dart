import 'package:flutter/material.dart';

class ShrinkWrapExample extends StatelessWidget {
  const ShrinkWrapExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
  child: Column(
    children: [
      Text("Header"),
      ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text("Item $index"),
          );
        },
      ),
    ],
  ),
)
    );
  }
}
