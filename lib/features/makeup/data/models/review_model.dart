import '../../domain/entities/review.dart';

class ReviewModel extends Review {
  ReviewModel({
    required super.productId,
    required super.userName,
    required super.stars,
    required super.comment,
    required super.date,
  });

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'userName': userName,
        'stars': stars,
        'comment': comment,
        'date': date.toIso8601String(),
      };

  factory ReviewModel.fromMap(Map<String, dynamic> m) => ReviewModel(
        productId: m['productId'],
        userName: m['userName'],
        stars: m['stars'],
        comment: m['comment'],
        date: DateTime.parse(m['date']),
      );
}
