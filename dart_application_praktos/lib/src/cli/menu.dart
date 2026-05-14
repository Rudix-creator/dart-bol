import 'dart:io';
import '../data/database.dart';
import '../data/repositories/customer_repository.dart';
import '../data/repositories/item_repository.dart';
import '../data/repositories/transaction_repository.dart';
import '../data/repositories/pawn_contract_repository.dart';
import '../domain/models/customer.dart';
import '../domain/models/item.dart';
import '../domain/models/transaction.dart';
import '../domain/models/pawn_contract.dart';
import 'input_helper.dart';

void runMenu(PawnShopDatabase db) {
  final customers = CustomerRepository(db);
  final items = ItemRepository(db);
  final txns = TransactionRepository(db);
  final contracts = PawnContractRepository(db);

  while (true) {
    stdout.writeln('ЛОМБАРД — МЕНЮ ');
    stdout.writeln('КЛИЕНТЫ');
    stdout.writeln('1 - Список клиентов');
    stdout.writeln('2 -  Добавить клиента');
    stdout.writeln('3 -  Изменить клиента');
    stdout.writeln('4 -  Удалить клиента');
    stdout.writeln('ТОВАРЫ');
    stdout.writeln('5 - Список товаров');
    stdout.writeln('6 - Добавить товар');
    stdout.writeln('7 - Изменить товар');
    stdout.writeln('8 - Удалить товар');
    stdout.writeln('ТРАНЗАКЦИИ');
    stdout.writeln('9 - Список транзакций');
    stdout.writeln('10 - Добавить транзакцию');
    stdout.writeln('11 - Удалить транзакцию');
    stdout.writeln('Договоры залога');
    stdout.writeln('12 - Список договоров');
    stdout.writeln('13 - Добавить договор');
    stdout.writeln('14 - Изменить статус');
    stdout.writeln('15 - Удалить договор');
    stdout.writeln('ДРУГОЕ');
    stdout.writeln('16 - Показать всё из БД');
    stdout.writeln('0 - Выход');
    stdout.write('Ваш выбор: ');

    final choice = stdin.readLineSync()?.trim() ?? '';
    stdout.writeln();

    switch (choice) {
      case '1':
        _listCustomers(customers);
        break;
      case '2':
        _addCustomer(customers);
        break;
      case '3':
        _editCustomer(customers);
        break;
      case '4':
        _deleteCustomer(customers);
        break;
      case '5':
        _listItems(items);
        break;
      case '6':
        _addItem(items);
        break;
      case '7':
        _editItem(items);
        break;
      case '8':
        _deleteItem(items);
        break;
      case '9':
        _listTransactions(txns);
        break;
      case '10':
        _addTransaction(txns, customers, items);
        break;
      case '11':
        _deleteTransaction(txns);
        break;
      case '12':
        _listContracts(contracts);
        break;
      case '13':
        _addContract(contracts, customers, items);
        break;
      case '14':
        _editContractStatus(contracts);
        break;
      case '15':
        _deleteContract(contracts);
        break;
      case '16':
        _showAll(customers, items, txns, contracts);
        break;
      case '0':
        stdout.writeln('До свидания!');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _listCustomers(CustomerRepository repo) {
  final list = repo.readAll();
  if (list.isEmpty) {
    stdout.writeln('Клиентов нет.');
    return;
  }
  stdout.writeln('--- Клиенты ---');
  for (final c in list) {
    stdout.writeln('  [${c.id}] $c');
  }
}

void _addCustomer(CustomerRepository repo) {
  final fullName = askString('ФИО');
  final phone = askString('Телефон');
  final passportData = askOptionalString('Паспортные данные');
  repo.create(Customer(
    id: generateId(),
    fullName: fullName,
    phone: phone,
    passportData: passportData,
  ));
  stdout.writeln('Клиент добавлен.');
}

void _editCustomer(CustomerRepository repo) {
  _listCustomers(repo);
  final id = askString('ID клиента для изменения');
  final existing = repo.readById(id);
  if (existing == null) {
    stdout.writeln('Клиент не найден.');
    return;
  }
  stdout.writeln('Оставьте поле пустым, чтобы не менять.');
  stdout.write('Новое ФИО [${existing.fullName}]: ');
  final fn = stdin.readLineSync()?.trim() ?? '';
  stdout.write('Новый телефон [${existing.phone}]: ');
  final ph = stdin.readLineSync()?.trim() ?? '';
  stdout.write('Новые паспортные данные [${existing.passportData ?? ""}]: ');
  final pp = stdin.readLineSync()?.trim() ?? '';
  repo.update(Customer(
    id: existing.id,
    fullName: fn.isNotEmpty ? fn : existing.fullName,
    phone: ph.isNotEmpty ? ph : existing.phone,
    passportData: pp.isNotEmpty ? pp : existing.passportData,
  ));
  stdout.writeln('Клиент обновлён.');
}

void _deleteCustomer(CustomerRepository repo) {
  _listCustomers(repo);
  final id = askString('ID клиента для удаления');
  repo.delete(id);
  stdout.writeln('Удалено (если ID существовал).');
}

void _listItems(ItemRepository repo) {
  final list = repo.readAll();
  if (list.isEmpty) {
    stdout.writeln('Товаров нет.');
    return;
  }
  stdout.writeln('--- Товары ---');
  for (final i in list) {
    stdout.writeln('  [${i.id}] $i');
  }
}

void _addItem(ItemRepository repo) {
  final title = askString('Название');
  final category = askString('Категория');
  stdout.write('Описание (необязательно): ');
  final desc = stdin.readLineSync()?.trim() ?? '';
  final buyPrice = askPositiveDouble('Цена покупки');
  final sellPrice = askPositiveDouble('Цена продажи');
  final condition = askChoice('Состояние', ['Б/У', 'Новый', 'Хорошее', 'Удовлетворительное']);
  stdout.write('В наличии? (д/н): ');
  final inStock = (stdin.readLineSync()?.trim().toLowerCase() ?? 'д') == 'д';
  repo.create(Item(
    id: generateId(),
    title: title,
    category: category,
    description: desc,
    buyPrice: buyPrice,
    sellPrice: sellPrice,
    condition: condition,
    isInStock: inStock,
  ));
  stdout.writeln('Товар добавлен.');
}

void _editItem(ItemRepository repo) {
  _listItems(repo);
  final id = askString('ID товара для изменения');
  final existing = repo.readById(id);
  if (existing == null) {
    stdout.writeln('Товар не найден.');
    return;
  }
  stdout.writeln('Оставьте поле пустым, чтобы не менять.');
  stdout.write('Новое название [${existing.title}]: ');
  final title = stdin.readLineSync()?.trim() ?? '';
  stdout.write('Новая категория [${existing.category}]: ');
  final cat = stdin.readLineSync()?.trim() ?? '';
  stdout.write('В наличии? (д/н) [${existing.isInStock ? "д" : "н"}]: ');
  final stockRaw = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  repo.update(Item(
    id: existing.id,
    title: title.isNotEmpty ? title : existing.title,
    category: cat.isNotEmpty ? cat : existing.category,
    description: existing.description,
    buyPrice: existing.buyPrice,
    sellPrice: existing.sellPrice,
    condition: existing.condition,
    isInStock: stockRaw.isNotEmpty ? stockRaw == 'д' : existing.isInStock,
  ));
  stdout.writeln('Товар обновлён.');
}

void _deleteItem(ItemRepository repo) {
  _listItems(repo);
  final id = askString('ID товара для удаления');
  repo.delete(id);
  stdout.writeln('Удалено (если ID существовал).');
}

void _listTransactions(TransactionRepository repo) {
  final list = repo.readAll();
  if (list.isEmpty) {
    stdout.writeln('Транзакций нет.');
    return;
  }
  stdout.writeln('--- Транзакции ---');
  for (final t in list) {
    stdout.writeln('  [${t.id}] $t');
  }
}

void _addTransaction(
  TransactionRepository repo,
  CustomerRepository customers,
  ItemRepository items,
) {
  stdout.writeln('Доступные клиенты:');
  _listCustomers(customers);
  final customerId = askString('ID клиента');
  if (customers.readById(customerId) == null) {
    stdout.writeln('Клиент не найден. Транзакция не создана.');
    return;
  }
  stdout.writeln('Доступные товары:');
  _listItems(items);
  final itemId = askString('ID товара');
  if (items.readById(itemId) == null) {
    stdout.writeln('Товар не найден. Транзакция не создана.');
    return;
  }
  final type = askChoice('Тип операции', ['ПОКУПКА', 'ПРОДАЖА']);
  final quantity = askPositiveInt('Количество');
  final amount = askPositiveDouble('Итоговая сумма');
  repo.create(Transaction(
    id: generateId(),
    dateTime: DateTime.now(),
    customerId: customerId,
    itemId: itemId,
    type: type,
    quantity: quantity,
    totalAmount: amount,
  ));
  stdout.writeln('Транзакция добавлена.');
}

void _deleteTransaction(TransactionRepository repo) {
  _listTransactions(repo);
  final id = askString('ID транзакции для удаления');
  repo.delete(id);
  stdout.writeln('Удалено (если ID существовал).');
}

void _listContracts(PawnContractRepository repo) {
  final list = repo.readAll();
  if (list.isEmpty) {
    stdout.writeln('Договоров нет.');
    return;
  }
  stdout.writeln('--- Договоры залога ---');
  for (final c in list) {
    stdout.writeln('  [${c.id}] $c');
  }
}

void _addContract(
  PawnContractRepository repo,
  CustomerRepository customers,
  ItemRepository items,
) {
  stdout.writeln('Доступные клиенты:');
  _listCustomers(customers);
  final customerId = askString('ID клиента');
  if (customers.readById(customerId) == null) {
    stdout.writeln('Клиент не найден. Договор не создан.');
    return;
  }
  stdout.writeln('Доступные товары:');
  _listItems(items);
  final itemId = askString('ID товара');
  if (items.readById(itemId) == null) {
    stdout.writeln('Товар не найден. Договор не создан.');
    return;
  }
  final contractNumber = askString('Номер договора');
  final loanAmount = askPositiveDouble('Сумма займа');
  final interestRate = askPositiveDouble('Процентная ставка (% в месяц)');
  final startDate = askDate('Дата начала');
  final dueDate = askDate('Дата окончания');
  final notes = askOptionalString('Примечание');
  repo.create(PawnContract(
    id: generateId(),
    contractNumber: contractNumber,
    customerId: customerId,
    itemId: itemId,
    loanAmount: loanAmount,
    interestRate: interestRate,
    startDate: startDate,
    dueDate: dueDate,
    status: 'ACTIVE',
    notes: notes,
  ));
  stdout.writeln('Договор добавлен.');
}

void _editContractStatus(PawnContractRepository repo) {
  _listContracts(repo);
  final id = askString('ID договора для изменения статуса');
  final existing = repo.readById(id);
  if (existing == null) {
    stdout.writeln('Договор не найден.');
    return;
  }
  final newStatus = askChoice('Новый статус', ['ACTIVE', 'REDEEMED', 'EXPIRED']);
  repo.update(PawnContract(
    id: existing.id,
    contractNumber: existing.contractNumber,
    customerId: existing.customerId,
    itemId: existing.itemId,
    loanAmount: existing.loanAmount,
    interestRate: existing.interestRate,
    startDate: existing.startDate,
    dueDate: existing.dueDate,
    status: newStatus,
    notes: existing.notes,
  ));
  stdout.writeln('Статус обновлён: $newStatus.');
}

void _deleteContract(PawnContractRepository repo) {
  _listContracts(repo);
  final id = askString('ID договора для удаления');
  repo.delete(id);
  stdout.writeln('Удалено (если ID существовал).');
}

void _showAll(
  CustomerRepository customers,
  ItemRepository items,
  TransactionRepository txns,
  PawnContractRepository contracts,
) {
  stdout.writeln('=== ВСЁ ИЗ БАЗЫ ДАННЫХ ===');
  _listCustomers(customers);
  stdout.writeln();
  _listItems(items);
  stdout.writeln();
  _listTransactions(txns);
  stdout.writeln();
  _listContracts(contracts);
  stdout.writeln('===========================');
}