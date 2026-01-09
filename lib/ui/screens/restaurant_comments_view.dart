import 'package:flutter/material.dart';
import 'package:flutter_final/models/restaurant.dart';
import 'package:flutter_final/models/restaurant_comment.dart';
import 'package:flutter_final/ui/screens/restaurant_comments_form.dart';
import 'package:flutter_final/ui/theme.dart';
import 'package:flutter_final/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:flutter_final/ui/widgets/chip/stars_chip.dart';

class RestaurantCommentView extends StatelessWidget {
  const RestaurantCommentView({
    super.key, 
    required this.restaurant,
  });

  final Restaurant restaurant;
  List<RestaurantComment> get comments => restaurant.comments;

  void addComment(BuildContext context) {
    final comment = showModalBottomSheet<RestaurantComment>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, 
      builder: (_) {
        return RestaurantCommentForm();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: ElevatedButton(
        onPressed: () => addComment(context), 
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: AppColors.main,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Icon(Icons.add),
        )
      ),
      appBar: AppBar(),
      body: Column(
        children: [
          buildRestaurantHeader(),
          SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: comments.length,
              itemBuilder: buildRestaurantComment
            )
          )
        ],
      ),
    );
  }

  Widget buildRestaurantHeader() {
    return Container(
      padding: EdgeInsets.all(18),
      color: AppColors.main,
      child: Column(
        spacing: 16,
        children: [
          Text(restaurant.name, style: TextStyle(fontSize: AppTexts.large)),
          Text(restaurant.address, style: TextStyle(fontSize: AppTexts.normal)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              RestaurantTypeChip(type: restaurant.type),
              StarChip(rating: restaurant.getAverageRate())
            ],
          )
        ],
      ),
    );
  }

  Widget buildRestaurantComment(BuildContext context, int index) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(comments[index].feedback),
          Text(comments[index].stars.toString()),
        ],
      ),
    );
  }
}