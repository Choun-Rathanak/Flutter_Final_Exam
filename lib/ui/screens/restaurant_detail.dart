import 'package:flutter/material.dart';
import '../widgets/comments/comment_tile.dart';

import '../../models/restaurant.dart';
import './restaurant_comments_form.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../theme.dart';

class RestaurantDetail extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantDetail({super.key, required this.restaurant});

  @override
  State<RestaurantDetail> createState() => _RestaurantDetailState();
}

class _RestaurantDetailState extends State<RestaurantDetail> {
  void _addComment() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: 12,
          ),
          child: AddCommentForm(
            onSubmit: (sb) {
              setState(() {
                widget.restaurant.comments.add(sb);
              });
              Navigator.of(context).pop();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final res = widget.restaurant;
    return Scaffold(
      appBar: AppBar(title: Text(res.name), backgroundColor: AppColors.main),
      floatingActionButton: FloatingActionButton(
        onPressed: _addComment,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text(
            res.name,
             style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
            
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              StarsChip(ratingStar: res.averageRating),
              const SizedBox(width: 8),
              RestaurantTypeChip(type: res.type),
            ],
          ),
          const SizedBox(height: 14),
          Text('Address', style: TextStyle()),
          const SizedBox(height: 3),
          Text(res.address),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),
          const Text('Comments',style: TextStyle(fontWeight: FontWeight.w600),),
          const SizedBox(height: 8),
          if (res.comments.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(child: Text('No comments yet')),
            )
          else ...res.comments.map((com) => CommentTile(comment: com)),
        ],
      ),
    );
  }
}