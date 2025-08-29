import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/enums.dart';
import '../../domain/entities/base_product.dart';
import '../../domain/entities/review.dart';
import '../../domain/usecases/get_recommendations.dart';
import '../../domain/usecases/add_review.dart';
import '../../domain/usecases/get_reviews_by_product.dart';

part 'makeup_event.dart';
part 'makeup_state.dart';

class MakeupBloc extends Bloc<MakeupEvent, MakeupState> {
  final GetRecommendations getRecs;
  final AddReview addReview;
  final GetReviewsByProduct getReviews;

  MakeupBloc({required this.getRecs, required this.addReview, required this.getReviews})
      : super(MakeupInitial()) {
    on<BuscarRecs>(_onBuscar);
    on<AgregarResena>(_onResena);
    on<CargarResenas>(_onCargarResenas);
  }

  Future<void> _onBuscar(BuscarRecs e, Emitter<MakeupState> emit) async {
    emit(MakeupLoading());
    final list = await getRecs(e.tone, e.type);
    emit(MakeupResultados(list));
  }

  Future<void> _onResena(AgregarResena e, Emitter<MakeupState> emit) async {
    await addReview(e.review);
  }

  Future<void> _onCargarResenas(CargarResenas e, Emitter<MakeupState> emit) async {
    final rs = await getReviews(e.productId);
    emit(MakeupResenasCargadas(rs));
  }
}
