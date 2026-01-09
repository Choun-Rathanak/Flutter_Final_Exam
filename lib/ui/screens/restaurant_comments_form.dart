// YOUR CODE
import 'package:flutter/material.dart';

import '../../../models/restuarant_comment.dart';

class AddCommentForm extends StatefulWidget {
  final void Function(Comment) onSubmit;
  const AddCommentForm({super.key, required this.onSubmit});

  @override
  State<AddCommentForm> createState() => _AddCommentFormState();
}

class _AddCommentFormState extends State<AddCommentForm> {
  final _formKey = GlobalKey<FormState>();
  int _rating = 5;
  final _feedbackText = TextEditingController();

  @override
  void dispose() {
    _feedbackText.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final comment = Comment(rating: _rating, feedback: _feedbackText.text.trim());
    widget.onSubmit(comment);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<int>(
              value: _rating,
              decoration: const InputDecoration(labelText: 'Rating (0-5)'),
              items: List.generate(6, (a) => a).map((value) => DropdownMenuItem(value: value, child: Text(value.toString()))).toList(),
              onChanged: (value) => setState(() => _rating = value ?? 0),
            ),
            TextFormField(
              controller: _feedbackText,
              validator: (value){
                if (value == null || value.trim().isEmpty) {
               return 'Pleae Enter your feedback ';
                }
               return null;
              },
              decoration: const InputDecoration(labelText: 'Feedback'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Commentts'),
            ),
          ],
        ),
      ),
    );
  }
}
