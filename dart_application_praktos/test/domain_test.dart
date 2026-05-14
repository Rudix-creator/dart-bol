import 'package:dart_application_praktos/dart_application_praktos.dart';
import 'package:test/test.dart';

void main() {
  group('Customer toMap / fromMap', () {
    test('roundtrip с паспортом', () {
      final c = Customer(
        id: '1',
        fullName: 'Иван Иванов',
        phone: '89001234567',
        passportData: '1234 567890',
      );
      final restored = Customer.fromMap(c.toMap());
      expect(restored.id, c.id);
      expect(restored.fullName, c.fullName);
      expect(restored.phone, c.phone);
      expect(restored.passportData, c.passportData);
    });

    test('roundtrip без паспорта', () {
      final c = Customer(id: '2', fullName: 'Анна', phone: '89009999999');
      final restored = Customer.fromMap(c.toMap());
      expect(restored.passportData, isNull);
    });
  });

  group('Item toMap / fromMap', () {
    test('roundtrip', () {
      final item = Item(
        id: 'i1',
        title: 'Ноутбук',
        category: 'Электроника',
        description: 'HP ProBook',
        buyPrice: 15000.0,
        sellPrice: 22000.0,
      );
      final restored = Item.fromMap(item.toMap());
      expect(restored.id, item.id);
      expect(restored.buyPrice, item.buyPrice);
      expect(restored.isInStock, isTrue);
    });
  });

  group('Transaction toMap / fromMap', () {
    test('roundtrip', () {
      final t = Transaction(
        id: 't1',
        dateTime: DateTime(2026, 5, 14, 12, 0),
        customerId: '1',
        itemId: 'i1',
        type: 'ПРОДАЖА',
        quantity: 1,
        totalAmount: 22000.0,
      );
      final restored = Transaction.fromMap(t.toMap());
      expect(restored.type, 'ПРОДАЖА');
      expect(restored.totalAmount, 22000.0);
      expect(restored.dateTime, t.dateTime);
    });
  });

  group('PawnContract toMap / fromMap', () {
    test('roundtrip со статусом ACTIVE', () {
      final pc = PawnContract(
        id: 'c1',
        contractNumber: 'ПЗ-001',
        customerId: '1',
        itemId: 'i1',
        loanAmount: 10000.0,
        interestRate: 5.0,
        startDate: DateTime(2026, 5, 1),
        dueDate: DateTime(2026, 6, 1),
      );
      final restored = PawnContract.fromMap(pc.toMap());
      expect(restored.status, 'ACTIVE');
      expect(restored.loanAmount, 10000.0);
      expect(restored.interestRate, 5.0);
      expect(restored.notes, isNull);
    });
  });
}
