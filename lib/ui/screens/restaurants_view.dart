import 'package:flutter/material.dart';
// import 'package:last_quiz_w12/models/comment.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import 'restaurant_detail.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool _isKhmerOnly = false;

  List<Restaurant> get _filtered => _isKhmerOnly
      ? widget.restaurants.where((res) => res.type == RestaurantType.khmer).toList()
      : widget.restaurants;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Checkbox(
                  value: _isKhmerOnly,
                  onChanged: (bool? value) =>
                 setState(() {
                _isKhmerOnly = value! ;
                 }
                  )
                ),
                
                const SizedBox(width: 10),
                const Text('Khmer only'),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final content = _filtered[index];
                return Card(
                  color: Colors.blue,
                  margin: const EdgeInsets.all(16.0),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            content.name,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),

                        const SizedBox(width: 9),
                        StarsChip(ratingStar: content.averageRating),
                        const SizedBox(width: 9),
                        RestaurantTypeChip(type: content.type),
                      ],
                    ),
                    subtitle: Text(content.address),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context)=> RestaurantDetail(restaurant: content))
                      );
                      
                    },
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  ),
                );
             },

          ),
            ),
        ],
      ),
    );
  }
}
