// YOUR CODE
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<RestaurantCommentsForm> {
  static const defaultRating = Star.one;
  final _feedBackController = TextEditingController();
  Star _star = defaultRating;

  void onAdd() {
    final feedBack = _feedBackController.text;
    final rating = _star;
    if (feedBack.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Invalid Input"),
          content: const Text("Title cannot be empty."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Okay"),
            ),
          ],
        ),
      );
    }
    final star = double.tryParse(_star);
    final newComment = RestaurantComment(stars: _star, feedBack: feedBack);
    Navigator.of(context).pop(newComment);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          DropdownButtonFormField<Star>(
            initialValue: _rating,
            items: Star.values.map((star) {
              return DropdownMenuItem<Star>(
                value: star,
                child: Row(children: [Text(star.displayNumber)]),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _star = value;
                });
              }
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _feedBackController,
            decoration: InputDecoration(label: Text("Any feedback?")),
            maxLength: 50,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: onAdd, child: Text("Comment")),
            ],
          ),
        ],

        // children: [
        //   showModalBottomSheet(
        //     context: context,
        //     builder: builder
        //   )
        // ],
      ),
    );
  }
}
