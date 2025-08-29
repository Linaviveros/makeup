import '../../../../core/enums.dart';
import '../entities/base_product.dart';
import '../repositories/base_repository.dart';

class GetRecommendations {
  final BaseRepository repo;
  GetRecommendations(this.repo);

  Future<List<BaseProduct>> call(SkinTone tone, SkinType type) =>
      repo.getRecommendations(tone: tone, type: type);
}
