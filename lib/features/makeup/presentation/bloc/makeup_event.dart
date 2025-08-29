part of 'makeup_bloc.dart';

abstract class MakeupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class BuscarRecs extends MakeupEvent {
  final SkinTone tone;
  final SkinType type;
  BuscarRecs(this.tone, this.type);
  @override
  List<Object?> get props => [tone, type];
}

class AgregarResena extends MakeupEvent {
  final Review review;
  AgregarResena(this.review);
  @override
  List<Object?> get props => [review];
}

class CargarResenas extends MakeupEvent {
  final String productId;
  CargarResenas(this.productId);
  @override
  List<Object?> get props => [productId];
}
