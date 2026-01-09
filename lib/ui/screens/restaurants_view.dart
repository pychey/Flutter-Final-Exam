import 'package:flutter/material.dart';
import 'package:flutter_final/models/restaurant_type.dart';
import 'package:flutter_final/ui/screens/restaurant_comments_view.dart';
import 'package:flutter_final/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:flutter_final/ui/widgets/chip/stars_chip.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;
  List<Restaurant> get restaurants => widget.restaurants;
  List<Restaurant> get filteredRestaurants => isChecked
    ? restaurants.where((restaurant) => restaurant.type == RestaurantType.khmer).toList()
    : restaurants;

  void onCheck(bool? value) {
    setState(() {
      isChecked = value!;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox( value: isChecked, onChanged: onCheck),
                Text('Show Only Khmer Restautrants')
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredRestaurants.length, 
                itemBuilder: buildRestaurantTile
              ),
            )
          ],
        ),
      )
    );
  }

  Widget buildRestaurantTile (BuildContext context, int index) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RestaurantCommentView(restaurant: filteredRestaurants[index]))),
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(filteredRestaurants[index].name, style: TextStyle(fontSize: AppTexts.normal)),
              Row(
                spacing: 16,
                children: [
                  StarChip(rating: filteredRestaurants[index].getAverageRate()),
                  RestaurantTypeChip(type: filteredRestaurants[index].type)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
 