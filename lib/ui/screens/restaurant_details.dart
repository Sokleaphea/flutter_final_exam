import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

class RestaurantDetails extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantDetails({super.key, required this.restaurant});

  void _openCommendModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return RestaurantCommentsForm();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text(
          'Details',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(color: restaurant.type.color),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(restaurant.name, style: TextStyle(fontSize: 26)),
                Text(restaurant.address),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RestaurantTypeChip(restaurant: restaurant),
                    SizedBox(width: 10),
                    StarsChip(restaurantComment: restaurant.comment.first),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: restaurant.comment.length,
              itemBuilder: (context, index) {
                final comment = restaurant.comment[index];
                return Column(
                  children: [CommentTile(restaurantComment: comment)],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(onPressed: () => _openCommendModal(context), child: Icon(Icons.add)),
            ],
          ),
        ],
      ),
    );
  }
}

class CommentTile extends StatelessWidget {
  final RestaurantComment restaurantComment;
  const CommentTile({super.key, required this.restaurantComment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          leading: Text(restaurantComment.feedBack),
          trailing: Text(restaurantComment.stars.toString()),
        ),
      ),
    );
  }
}
