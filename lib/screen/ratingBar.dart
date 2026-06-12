import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RatingBarExample extends StatelessWidget {
  const RatingBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RatingBar.builder(
        initialRating: 3,
        minRating: 1,
        itemCount: 5,
        itemBuilder: (context, index) =>
            const Icon(Icons.star, color: Colors.amber),
        onRatingUpdate: (double rating) {
          print(rating);
        },
      ),
    );
  }
}
