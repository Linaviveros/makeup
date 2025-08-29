import '../../domain/entities/base_product.dart';
import '../../../../core/enums.dart';

class BaseProductModel extends BaseProduct {
  const BaseProductModel({
    required super.id,
    required super.brand,
    required super.name,
    required super.forSkinTypes,
    required super.forSkinTones,
    required super.finish,
    required super.coverage,
    required super.url,
  });

  factory BaseProductModel.fromMap(Map<String, dynamic> m) {
    List<SkinType> parseTypes(List l) =>
        l.map((e) => SkinType.values.firstWhere((t) => t.name == e)).toList();
    List<SkinTone> parseTones(List l) =>
        l.map((e) => SkinTone.values.firstWhere((t) => t.name == e)).toList();

    return BaseProductModel(
      id: m['id'],
      brand: m['brand'],
      name: m['name'],
      forSkinTypes: parseTypes(List<String>.from(m['types'])),
      forSkinTones: parseTones(List<String>.from(m['tones'])),
      finish: m['finish'],
      coverage: m['coverage'],
      url: m['url'],
    );
  }
}
