import '../entities/base_product.dart';
import '../repositories/base_repository.dart';

class GetCatalog {
  final BaseRepository repo;
  GetCatalog(this.repo);
  Future<List<BaseProduct>> call() => repo.getCatalog();
}
