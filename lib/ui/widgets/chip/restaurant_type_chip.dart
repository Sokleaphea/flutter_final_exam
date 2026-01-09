// Widget to disaply a restaurant type chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantTypeChip({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(restaurant.type.name),
      backgroundColor: restaurant.type.color,
    );
  }
}
