import '../identity.dart';

class Item implements Identity {
  @override
  final String id;
  final String title;
  final String category;
  final String description;
  final double buyPrice;
  final double sellPrice;
  final String condition;
  final bool isInStock;

  const Item({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.buyPrice,
    required this.sellPrice,
    this.condition = 'Б/У',
    this.isInStock = true,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'category': category,
        'description': description,
        'buyPrice': buyPrice,
        'sellPrice': sellPrice,
        'condition': condition,
        'isInStock': isInStock ? 1 : 0,
      };

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'] as String,
      title: map['title'] as String,
      category: map['category'] as String,
      description: map['description'] as String? ?? '',
      buyPrice: _asDouble(map['buyPrice']),
      sellPrice: _asDouble(map['sellPrice']),
      condition: map['condition'] as String? ?? 'Б/У',
      isInStock: (map['isInStock'] as int?) == 1,
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  @override
  String toString() =>
      '$title [$category] | куплено: $buyPrice ₽ | продажа: $sellPrice ₽ | $condition | ${isInStock ? "в наличии" : "нет в наличии"}';
}
