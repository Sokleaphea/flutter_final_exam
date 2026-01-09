import 'package:flutter/material.dart';

enum RestaurantType {
  streetfood(color: Color.fromARGB(255, 243, 212, 33), name: "Street Food"),
  french(color: Colors.blue, name: "French"),
  italian(color: Color.fromARGB(255, 50, 190, 22), name: "Italian"),
  mexican(color: Color.fromARGB(171, 187, 59, 27), name: "Mexican"),
  khmer(color: Color.fromARGB(255, 58, 206, 193), name: "Khmer");

  final Color color;
  final String name;
  const RestaurantType({required this.color, required this.name});
}
