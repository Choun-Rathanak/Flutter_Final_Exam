import 'package:flutter/material.dart';

import '../../../models/restuarant_comment.dart';
import '../widgets/chip/stars_chip.dart';
import '../theme.dart';

class CommentView extends StatelessWidget {
  final Comment comment;
  const CommentView({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comment'), 
        backgroundColor: AppColors.main,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                StarsChip(ratingStar: comment.rating.toDouble()),
              ],
            ),
             const SizedBox(height: 8),
            Text(comment.feedback),
            const SizedBox(height: 16),
            const Text('Feedback:', style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
