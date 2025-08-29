import 'dart:async';
import '../../../../core/enums.dart';
import '../models/base_product_model.dart';
import '../models/review_model.dart';

abstract class CatalogLocalDataSource {
  Future<List<BaseProductModel>> getCatalog();
  Future<List<BaseProductModel>> getRecommendations({
    required SkinTone tone,
    required SkinType type,
  });
  Future<void> addReview(ReviewModel review);
  Future<List<ReviewModel>> getReviewsByProduct(String productId);
}

class CatalogLocalDataSourceImpl implements CatalogLocalDataSource {
  final _reviews = <ReviewModel>[];
  final _catalog = <BaseProductModel>[
    BaseProductModel(
      id: 'muf_1',
      brand: 'Maybelline',
      name: 'Fit Me Matte + Poreless',
      forSkinTypes: [SkinType.mixta, SkinType.grasa],
      forSkinTones: [SkinTone.clara, SkinTone.media, SkinTone.oliva, SkinTone.morena],
      finish: 'mate',
      coverage: 'media',
      url: 'https://www.maybelline.com/face-makeup/foundation/fit-me-matte-poreless-foundation',
    ),
    BaseProductModel(
      id: 'nar_1',
      brand: 'NARS',
      name: 'Sheer Glow',
      forSkinTypes: [SkinType.seca, SkinType.mixta],
      forSkinTones: [SkinTone.muy_clara, SkinTone.clara, SkinTone.media, SkinTone.oliva],
      finish: 'glow',
      coverage: 'ligera',
      url: 'https://www.narscosmetics.com',
    ),
    BaseProductModel(
      id: 'est_1',
      brand: 'Estée Lauder',
      name: 'Double Wear',
      forSkinTypes: [SkinType.mixta, SkinType.grasa],
      forSkinTones: [SkinTone.clara, SkinTone.media, SkinTone.oliva, SkinTone.morena, SkinTone.muy_morena],
      finish: 'mate',
      coverage: 'alta',
      url: 'https://www.esteelauder.com',
    ),
      BaseProductModel(
    id: 'muf_1',
    brand: 'Maybelline',
    name: 'Fit Me Matte',
      forSkinTypes: [SkinType.seca, SkinType.mixta],
      forSkinTones: [SkinTone.muy_clara, SkinTone.clara, SkinTone.media, SkinTone.oliva],
      finish: 'natural',
      coverage: 'media',
      url: 'https://www.lorealparisusa.com',
    ),
  ];

  @override
  Future<List<BaseProductModel>> getCatalog() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_catalog);
  }

  @override
  Future<List<BaseProductModel>> getRecommendations({
    required SkinTone tone,
    required SkinType type,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _catalog.where((p) =>
      p.forSkinTypes.contains(type) && p.forSkinTones.contains(tone)).toList();
  }

  @override
  Future<void> addReview(ReviewModel review) async {
    _reviews.add(review);
  }

  @override
  Future<List<ReviewModel>> getReviewsByProduct(String productId) async {
    return _reviews.where((r) => r.productId == productId).toList();
  }
}
