# dart_application_20 — Ломбард (модульное CLI-приложение)

Консольное Dart-приложение для учёта клиентов, товаров, транзакций и договоров залога с хранением данных в SQLite.

## Предметная область

**Ломбард** — система, где клиенты сдают вещи под залог или продают их.

Сущности:
- `Customer` — клиент (ФИО, телефон, паспорт);
- `Item` — товар (название, категория, цена покупки/продажи, состояние, наличие);
- `Transaction` — транзакция покупки/продажи (связана с клиентом и товаром);
- `PawnContract` — договор залога (сумма займа, ставка, сроки, статус).

## Структура папок

```
dart_application_20/
├── pubspec.yaml
├── bin/
│   └── dart_application_20.dart     # Точка входа: main()
├── lib/
│   └── dart_application_20.dart     # Публичный экспорт
│   └── src/
│       ├── domain/
│       │   ├── identity.dart        # Абстрактный интерфейс Identity
│       │   ├── models/
│       │   │   ├── customer.dart
│       │   │   ├── item.dart
│       │   │   ├── transaction.dart
│       │   │   └── pawn_contract.dart
│       │   └── validators/
│       │       ├── text_validator.dart
│       │       └── number_validator.dart
│       ├── data/
│       │   ├── database.dart        # Открытие SQLite, создание таблиц
│       │   └── repositories/
│       │       ├── customer_repository.dart
│       │       ├── item_repository.dart
│       │       ├── transaction_repository.dart
│       │       └── pawn_contract_repository.dart
│       └── cli/
│           ├── menu.dart            # Главное меню
│           └── input_helper.dart    # Ввод с валидацией
└── test/
    ├── domain_test.dart
    ├── data_test.dart
    └── validation_test.dart
```

## Что вынесено в каждый слой и почему

| Слой | Содержимое | Зависимости |
|------|-----------|-------------|
| `domain` | Модели (`toMap`/`fromMap`) и чистые функции-валидаторы | Никаких — не знает о SQL и консоли |
| `data` | `PawnShopDatabase` + репозитории (CRUD) | Импортирует `domain` |
| `cli` | Меню, ввод/вывод | Импортирует `domain` и `data` |
| `bin` | Только `main()` — создаёт БД и запускает меню | Импортирует через публичный экспорт |

## Валидации

### Текстовые поля (`text_validator.dart`)
- `isNotBlank(value)` — строка не пустая после `trim()`
- Применяется в `askString()` для всех обязательных полей: ФИО, телефон, название товара и т.д.

### Числовые поля (`number_validator.dart`)
- `isPositive(value)` — число строго больше 0
- Применяется в `askPositiveDouble()` и `askPositiveInt()` для: цен, суммы займа, процентной ставки, количества
- `isValidDate(value)` — строка парсится в `DateTime`
- Применяется в `askDate()` для полей дат договора

## Перечень тестов

### `domain_test.dart` — сериализация моделей
- `Customer`: roundtrip с паспортом и без
- `Item`: roundtrip, проверка полей по умолчанию
- `Transaction`: roundtrip, тип и сумма
- `PawnContract`: roundtrip, статус по умолчанию, notes = null

### `data_test.dart` — операции с in-memory SQLite
- `CustomerRepository`: create/readAll, readById null, update, delete
- `ItemRepository`: create/readAll
- `TransactionRepository`: create/readAll, readById
- `PawnContractRepository`: create со статусом ACTIVE, update статуса на REDEEMED

### `validation_test.dart` — валидаторы
- `isNotBlank`: валидные строки, пустые строки, строки из пробелов
- `validateNotBlank`: null для валидного, сообщение для пустого
- `isPositive`: положительные числа, ноль, отрицательные
- `validatePositive`: null для > 0, сообщение для 0
- `isValidDate`: корректные ISO-даты, некорректные строки
- `validateDate`: null для правильной даты, сообщение для `"abc"`

## Запуск

```bash
dart pub get
dart run
```

## Тесты

```bash
dart test
```
