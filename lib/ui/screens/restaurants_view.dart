import 'package:final_exam/ui/screens/restaurant_details.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';

class RestaurantsView extends StatefulWidget {
  // final RestaurantTypeChip restaurantTypeChip;
  // final StarsChip starsChip;
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Checkbox(
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue!;
                  });
                },
              ),
              Text("Show only Khmer food"),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = widget.restaurants[index];
                return Column(
                  children: [
                    Padding(padding: EdgeInsetsGeometry.all(5)),
                    RestaurantTile(restaurant: restaurant),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class RestaurantTile extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantTile({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RestaurantDetails(restaurant: restaurant)),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(restaurant.name),
            Row(
              children: [
                StarsChip(restaurantComment: restaurant.comment.first),
                SizedBox(width: 10),
                RestaurantTypeChip(restaurant: restaurant),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
