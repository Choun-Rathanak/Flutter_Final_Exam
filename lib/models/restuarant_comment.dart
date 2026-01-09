class Comment {
  final String feedback;
  final DateTime date;
  final int rating; 
  Comment({
    required this.feedback,
    required this.rating, 
    DateTime? date}) : date = date ?? DateTime.now();
}
