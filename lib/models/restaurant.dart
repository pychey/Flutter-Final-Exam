import 'restaurant_comment.dart';
import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;
 
  Restaurant({required this.name, required this.address, required this.type, List<RestaurantComment>? comments}): comments = comments ?? [];

  double getAverageRate() {
    int total = 0;

    for (var comment in comments) {
      total += comment.stars;
    }

    return total / comments.length;
  }
}
