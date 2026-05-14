import 'package:dart_application_praktos/dart_application_praktos.dart';
import 'package:test/test.dart';

void main() {
  late PawnShopDatabase db;
  late CustomerRepository customerRepo;
  late ItemRepository itemRepo;
  late TransactionRepository txnRepo;
  late PawnContractRepository contractRepo;

  setUp(() {
    db = PawnShopDatabase.inMemory();
    customerRepo = CustomerRepository(db);
    itemRepo = ItemRepository(db);
    txnRepo = TransactionRepository(db);
    contractRepo = PawnContractRepository(db);
  });

  tearDown(() => db.close());

  group('CustomerRepository', () {
    test('create и readAll', () {
      customerRepo.create(Customer(id: '1', fullName: 'Иван', phone: '89001234567'));
      final list = customerRepo.readAll();
      expect(list.length, 1);
      expect(list.first.fullName, 'Иван');
    });

    test('readById возвращает null если нет', () {
      expect(customerRepo.readById('999'), isNull);
    });

    test('update меняет данные', () {
      customerRepo.create(Customer(id: '1', fullName: 'Иван', phone: '89001111111'));
      customerRepo.update(Customer(id: '1', fullName: 'Пётр', phone: '89002222222'));
      expect(customerRepo.readById('1')!.fullName, 'Пётр');
    });

    test('delete удаляет запись', () {
      customerRepo.create(Customer(id: '1', fullName: 'Иван', phone: '89001234567'));
      customerRepo.delete('1');
      expect(customerRepo.readAll(), isEmpty);
    });
  });

  group('ItemRepository', () {
    test('create и readAll', () {
      itemRepo.create(Item(
        id: 'i1', title: 'Ноутбук', category: 'Электроника',
        description: '', buyPrice: 15000, sellPrice: 22000,
      ));
      expect(itemRepo.readAll().length, 1);
      expect(itemRepo.readById('i1')!.title, 'Ноутбук');
    });
  });

  group('TransactionRepository', () {
    setUp(() {
      customerRepo.create(Customer(id: 'c1', fullName: 'Иван', phone: '89001234567'));
      itemRepo.create(Item(
        id: 'i1', title: 'Ноутбук', category: 'Электроника',
        description: '', buyPrice: 15000, sellPrice: 22000,
      ));
    });

    test('create и readAll', () {
      txnRepo.create(Transaction(
        id: 't1',
        dateTime: DateTime(2026, 5, 14),
        customerId: 'c1',
        itemId: 'i1',
        type: 'ПРОДАЖА',
        totalAmount: 22000,
      ));
      expect(txnRepo.readAll().length, 1);
      expect(txnRepo.readById('t1')!.type, 'ПРОДАЖА');
    });
  });

  group('PawnContractRepository', () {
    setUp(() {
      customerRepo.create(Customer(id: 'c1', fullName: 'Иван', phone: '89001234567'));
      itemRepo.create(Item(
        id: 'i1', title: 'Ноутбук', category: 'Электроника',
        description: '', buyPrice: 15000, sellPrice: 22000,
      ));
    });

    test('create и статус ACTIVE по умолчанию', () {
      contractRepo.create(PawnContract(
        id: 'pc1',
        contractNumber: 'ПЗ-001',
        customerId: 'c1',
        itemId: 'i1',
        loanAmount: 10000,
        interestRate: 5.0,
        startDate: DateTime(2026, 5, 1),
        dueDate: DateTime(2026, 6, 1),
      ));
      final c = contractRepo.readById('pc1')!;
      expect(c.status, 'ACTIVE');
      expect(c.loanAmount, 10000.0);
    });

    test('update меняет статус', () {
      final original = PawnContract(
        id: 'pc1', contractNumber: 'ПЗ-001',
        customerId: 'c1', itemId: 'i1',
        loanAmount: 10000, interestRate: 5.0,
        startDate: DateTime(2026, 5, 1), dueDate: DateTime(2026, 6, 1),
      );
      contractRepo.create(original);
      contractRepo.update(PawnContract(
        id: original.id, contractNumber: original.contractNumber,
        customerId: original.customerId, itemId: original.itemId,
        loanAmount: original.loanAmount, interestRate: original.interestRate,
        startDate: original.startDate, dueDate: original.dueDate,
        status: 'REDEEMED',
      ));
      expect(contractRepo.readById('pc1')!.status, 'REDEEMED');
    });
  });
}
