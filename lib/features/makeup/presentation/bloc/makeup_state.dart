part of 'makeup_bloc.dart';

abstract class MakeupState extends Equatable {
  @override
  List<Object?> get props => [];
}
class MakeupInitial extends MakeupState {}
class MakeupLoading extends MakeupState {}
class MakeupResultados extends MakeupState {
  final List<BaseProduct> productos;
  MakeupResultados(this.productos);
  @override
  List<Object?> get props => [productos];
}
class MakeupResenasCargadas extends MakeupState {
  final List<Review> reviews;
  MakeupResenasCargadas(this.reviews);
  @override
  List<Object?> get props => [reviews];
}
