import 'package:flutter/material.dart';

import '../../../models/restuarant_comment.dart';
import '../../screens/restaurant_comments_view.dart';
import '../chip/stars_chip.dart';

class CommentTile extends StatelessWidget {
  final Comment comment;
  const CommentTile({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: StarsChip(ratingStar: comment.rating.toDouble()),
      title: Text(comment.feedback),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CommentView(comment: comment)),
      ),
    );
  }
}
