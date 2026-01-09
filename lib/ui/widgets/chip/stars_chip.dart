import 'package:flutter/material.dart';

class StarChip extends StatelessWidget {
  const StarChip({
    super.key,
    required this.rating,
  });

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.star, color: Colors.deepPurple),
      label: Text(rating.toStringAsFixed(1)),
    );
  }
}