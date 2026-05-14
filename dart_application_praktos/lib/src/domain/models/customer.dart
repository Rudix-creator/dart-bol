import '../identity.dart';

class Customer implements Identity {
  @override
  final String id;
  final String fullName;
  final String phone;
  final String? passportData;

  const Customer({
    required this.id,
    required this.fullName,
    required this.phone,
    this.passportData,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'fullName': fullName,
        'phone': phone,
        'passportData': passportData,
      };

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'] as String,
      fullName: map['fullName'] as String,
      phone: map['phone'] as String,
      passportData: map['passportData'] as String?,
    );
  }

  @override
  String toString() => '$fullName | $phone${passportData != null ? ' | паспорт: $passportData' : ''}';
}
