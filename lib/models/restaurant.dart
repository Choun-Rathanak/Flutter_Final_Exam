import 'restaurant_type.dart';
import 'restuarant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<Comment> comments;

  Restaurant({required this.name, required this.address, required this.type, List<Comment>? comments}) : comments = comments ?? [];

  double get averageRating {
    if (comments.isEmpty) return 0.0;
    final total = comments.fold<int>(0, (acc, s) => acc + s.rating);
    return total / comments.length;
  }
}

