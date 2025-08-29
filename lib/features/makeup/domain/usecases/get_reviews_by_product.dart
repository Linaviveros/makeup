import '../entities/review.dart';
import '../repositories/base_repository.dart';

class GetReviewsByProduct {
  final BaseRepository repo;
  GetReviewsByProduct(this.repo);
  Future<List<Review>> call(String productId) =>
      repo.getReviewsByProduct(productId);
}
