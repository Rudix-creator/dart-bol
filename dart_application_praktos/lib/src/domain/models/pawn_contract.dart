import '../identity.dart';

class PawnContract implements Identity {
  @override
  final String id;
  final String contractNumber;
  final String customerId;
  final String itemId;
  final double loanAmount;
  final double interestRate;
  final DateTime startDate;
  final DateTime dueDate;
  final String status; // 'ACTIVE' | 'REDEEMED' | 'EXPIRED'
  final String? notes;

  const PawnContract({
    required this.id,
    required this.contractNumber,
    required this.customerId,
    required this.itemId,
    required this.loanAmount,
    required this.interestRate,
    required this.startDate,
    required this.dueDate,
    this.status = 'ACTIVE',
    this.notes,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'contractNumber': contractNumber,
        'customerId': customerId,
        'itemId': itemId,
        'loanAmount': loanAmount,
        'interestRate': interestRate,
        'startDate': startDate.toIso8601String(),
        'dueDate': dueDate.toIso8601String(),
        'status': status,
        'notes': notes,
      };

  factory PawnContract.fromMap(Map<String, dynamic> map) {
    return PawnContract(
      id: map['id'] as String,
      contractNumber: map['contractNumber'] as String,
      customerId: map['customerId'] as String,
      itemId: map['itemId'] as String,
      loanAmount: _asDouble(map['loanAmount']),
      interestRate: _asDouble(map['interestRate']),
      startDate: DateTime.parse(map['startDate'] as String),
      dueDate: DateTime.parse(map['dueDate'] as String),
      status: map['status'] as String? ?? 'ACTIVE',
      notes: map['notes'] as String?,
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  @override
  String toString() =>
      '№$contractNumber | клиент: $customerId | товар: $itemId | сумма займа: $loanAmount ₽ | ставка: $interestRate% | до: ${dueDate.toLocal().toString().substring(0, 10)} | статус: $status';
}
