import '../entities/base_product.dart';
import '../entities/review.dart';
import '../../../../core/enums.dart';

abstract class BaseRepository {
  Future<List<BaseProduct>> getCatalog();
  Future<List<BaseProduct>> getRecommendations({
    required SkinTone tone,
    required SkinType type,
  });
  Future<void> addReview(Review review);
  Future<List<Review>> getReviewsByProduct(String productId);
}
