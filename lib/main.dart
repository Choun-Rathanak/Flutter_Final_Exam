import 'package:flutter/material.dart';

import 'models/restuarant_comment.dart';
import 'models/restaurant.dart';
import 'models/restaurant_type.dart';
import 'ui/screens/restaurants_view.dart';
import 'ui/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: AppColors.main,
      debugShowCheckedModeBanner: false,
      home: RestaurantsView(restaurants: allRestaurants),
    );
  }

  List<Restaurant> get allRestaurants {
    List<Restaurant> result = [
       Restaurant(
        name: 'Tacos Spicy Chicken',
        address: 'Street way, Phnom Penh',
        type: RestaurantType.mexican,
        comments: [
          Comment(rating: 1, feedback: 'Spicy'),
          Comment(rating: 2, feedback: 'Too salt'),
          Comment(rating: 4, feedback: 'Nice'),
        ],
      ),
      Restaurant(
        name: ' Burger King',
        address: 'Street 168, Phnom Penh',
        type: RestaurantType.khmer,
        comments: [
          Comment(rating: 4, feedback: 'Tasty'),
          Comment(rating: 4, feedback: 'Good'),
          Comment(rating: 4, feedback: 'Nice'),
          Comment(rating: 4, feedback: 'Decent'),
        ],
      ),
      
      Restaurant(
        name: 'Les croissants Shop',
        address: 'Sisowath Route, Phnom Penh',
        type: RestaurantType.french,
        comments: [
          Comment(rating: 4, feedback: 'Fresh'),
          Comment(rating: 3, feedback: 'Acceptable'),
           Comment(rating: 5, feedback: 'Super Yummmy'),
        ],
      ),
      
      Restaurant(
        name: 'Pizza Corner is the best',
        address: 'BKK1, Phnom Penh',
        type: RestaurantType.italian,
        comments: [
          Comment(rating: 4, feedback: 'So amazon'),
          Comment(rating: 5, feedback: 'Perfect'),
          Comment(rating: 3, feedback: 'Acceptable'),
          Comment(rating: 4, feedback: 'Yummy'),
        ],
      ),
      
      Restaurant(
        name: ' Bok Lhong',
        address: 'Street 18, Phnom Penh',
        type: RestaurantType.khmer,
        comments: [
          Comment(rating: 4, feedback: 'Tasty'),
          Comment(rating: 4, feedback: 'Good'),
          Comment(rating: 4, feedback: 'Nice'),
          Comment(rating: 3, feedback: 'A Little Sweet'),
          Comment(rating: 1, feedback: 'Too spicy'),
        ],
      ),
      

       Restaurant(
        name: 'Ronan is the delicious',
        address: 'IDT, Phnom Penh',
        type: RestaurantType.khmer,
        comments: [
          Comment(rating: 5, feedback: 'Amazing'),
          Comment(rating: 5, feedback: 'Top'),
        ],
      ),
      Restaurant(
        name: 'GO and GET',
        address: 'BK1, Phnom Penh ',
        type: RestaurantType.streetfood,
        comments: [
          Comment(rating: 3, feedback: 'Cheap and good'),
        ],
      ),
       
    ];
    return result;
  }
}
