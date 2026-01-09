// Widget to disaply a restaurant stars chip
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final RestaurantComment restaurantComment;
  const StarsChip({super.key, required this.restaurantComment});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(restaurantComment.stars.toString()), avatar: Icon(Icons.star, size: 18));
  }
}
