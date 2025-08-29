class Review {
  final String productId;
  final String userName;
  final int stars; // 1..5
  final String comment;
  final DateTime date;

  Review({
    required this.productId,
    required this.userName,
    required this.stars,
    required this.comment,
    required this.date,
  });
}
