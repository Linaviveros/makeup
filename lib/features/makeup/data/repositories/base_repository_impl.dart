import '../../domain/entities/base_product.dart';
import '../../domain/entities/review.dart';
import '../../domain/repositories/base_repository.dart';
import '../../../../core/enums.dart';
import '../datasources/catalog_local_ds.dart';
import '../models/review_model.dart';

class BaseRepositoryImpl implements BaseRepository {
  final CatalogLocalDataSource ds;
  BaseRepositoryImpl(this.ds);

  @override
  Future<List<BaseProduct>> getCatalog() => ds.getCatalog();

  @override
  Future<List<BaseProduct>> getRecommendations({required SkinTone tone, required SkinType type}) =>
      ds.getRecommendations(tone: tone, type: type);

  @override
  Future<void> addReview(Review review) =>
      ds.addReview(ReviewModel(
        productId: review.productId,
        userName: review.userName,
        stars: review.stars,
        comment: review.comment,
        date: review.date,
      ));

  @override
  Future<List<Review>> getReviewsByProduct(String productId) =>
      ds.getReviewsByProduct(productId);
}
