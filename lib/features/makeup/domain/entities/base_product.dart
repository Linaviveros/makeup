import 'package:equatable/equatable.dart';
import '../../../../core/enums.dart';

class BaseProduct extends Equatable {
  final String id;
  final String brand;
  final String name;
  final List<SkinType> forSkinTypes;
  final List<SkinTone> forSkinTones;
  final String finish;  // mate, glow, natural
  final String coverage; // ligera/media/alta
  final String url;     // tienda

  const BaseProduct({
    required this.id,
    required this.brand,
    required this.name,
    required this.forSkinTypes,
    required this.forSkinTones,
    required this.finish,
    required this.coverage,
    required this.url,
  });

  @override
  List<Object?> get props =>
      [id, brand, name, forSkinTypes, forSkinTones, finish, coverage, url];
}
