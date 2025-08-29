import 'package:get_it/get_it.dart';
import 'features/makeup/data/datasources/catalog_local_ds.dart';
import 'features/makeup/data/repositories/base_repository_impl.dart';
import 'features/makeup/domain/repositories/base_repository.dart';
import 'features/makeup/domain/usecases/get_catalog.dart';
import 'features/makeup/domain/usecases/get_recommendations.dart';
import 'features/makeup/domain/usecases/add_review.dart';
import 'features/makeup/domain/usecases/get_reviews_by_product.dart';

final sl = GetIt.instance;

Future<void> initLocator() async {
  // DS
  sl.registerLazySingleton<CatalogLocalDataSource>(() => CatalogLocalDataSourceImpl());

  // Repo
  sl.registerLazySingleton<BaseRepository>(() => BaseRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCatalog(sl()));
  sl.registerLazySingleton(() => GetRecommendations(sl()));
  sl.registerLazySingleton(() => AddReview(sl()));
  sl.registerLazySingleton(() => GetReviewsByProduct(sl()));
}
