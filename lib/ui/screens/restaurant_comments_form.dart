import 'package:flutter/material.dart';

enum StarRating {
  zero(0),
  one(1),
  two(2),
  three(3),
  four(4),
  five(5);

  final int ratingNumber;

  const StarRating(this.ratingNumber);
}

class RestaurantCommentForm extends StatelessWidget {
  final TextEditingController _feedbackController = TextEditingController();
  StarRating _selectedRating = StarRating.zero;

  RestaurantCommentForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('How Was Your Dinner?'),
            TextField(
              controller: _feedbackController,
              decoration: InputDecoration(
                hintText: 'Any Feedback?',
              ),
            ),
            ElevatedButton(onPressed: () {}, child: Text('Comment'))
          ],
        )
      ),
    );
  }
}