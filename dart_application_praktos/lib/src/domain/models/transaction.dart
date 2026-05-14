import '../identity.dart';

class Transaction implements Identity {
  @override
  final String id;
  final DateTime dateTime;
  final String customerId;
  final String itemId;
  final String type; // 'ПОКУПКА' | 'ПРОДАЖА'
  final int quantity;
  final double totalAmount;

  const Transaction({
    required this.id,
    required this.dateTime,
    required this.customerId,
    required this.itemId,
    required this.type,
    this.quantity = 1,
    required this.totalAmount,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'dateTime': dateTime.toIso8601String(),
        'customerId': customerId,
        'itemId': itemId,
        'type': type,
        'quantity': quantity,
        'totalAmount': totalAmount,
      };

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as String,
      dateTime: DateTime.parse(map['dateTime'] as String),
      customerId: map['customerId'] as String,
      itemId: map['itemId'] as String,
      type: map['type'] as String,
      quantity: _asInt(map['quantity']),
      totalAmount: _asDouble(map['totalAmount']),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 1;
    return 1;
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  @override
  String toString() =>
      '$type | клиент: $customerId | товар: $itemId | кол-во: $quantity | сумма: $totalAmount ₽ | ${dateTime.toLocal()}';
}
