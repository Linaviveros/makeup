import '../entities/review.dart';
import '../repositories/base_repository.dart';

class AddReview {
  final BaseRepository repo;
  AddReview(this.repo);
  Future<void> call(Review r) => repo.addReview(r);
}
