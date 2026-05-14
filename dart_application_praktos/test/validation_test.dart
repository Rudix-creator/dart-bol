import 'package:dart_application_praktos/src/domain/validators/text_validator.dart';
import 'package:dart_application_praktos/src/domain/validators/number_validator.dart';
import 'package:test/test.dart' hide isPositive;

void main() {
  group('TextValidator — isNotBlank', () {
    test('непустая строка валидна', () {
      expect(isNotBlank('Иван'), isTrue);
      expect(isNotBlank('  hello  '), isTrue);
    });

    test('пустая строка невалидна', () {
      expect(isNotBlank(''), isFalse);
      expect(isNotBlank('   '), isFalse);
    });

    test('validateNotBlank возвращает null для валидного значения', () {
      expect(validateNotBlank('Иван', 'ФИО'), isNull);
    });

    test('validateNotBlank возвращает ошибку для пустого значения', () {
      expect(validateNotBlank('', 'ФИО'), isNotNull);
    });
  });

  group('NumberValidator — isPositive', () {
    test('положительные числа валидны', () {
      expect(isPositive(1), isTrue);
      expect(isPositive(0.01), isTrue);
      expect(isPositive(100.0), isTrue);
    });

    test('ноль и отрицательные невалидны', () {
      expect(isPositive(0), isFalse);
      expect(isPositive(-1), isFalse);
      expect(isPositive(-0.5), isFalse);
    });

    test('validatePositive возвращает null для > 0', () {
      expect(validatePositive(15000.0, 'Цена'), isNull);
    });

    test('validatePositive возвращает ошибку для 0', () {
      expect(validatePositive(0, 'Цена'), isNotNull);
    });
  });

  group('NumberValidator — isValidDate', () {
    test('корректные даты принимаются', () {
      expect(isValidDate('2026-05-14'), isTrue);
      expect(isValidDate('2026-05-14T12:30:00'), isTrue);
    });

    test('некорректные строки отклоняются', () {
      expect(isValidDate('не-дата'), isFalse);
      expect(isValidDate(''), isFalse);
      expect(isValidDate('32-13-2026'), isFalse);
    });

    test('validateDate возвращает null для правильной даты', () {
      expect(validateDate('2026-05-14', 'Дата'), isNull);
    });

    test('validateDate возвращает ошибку для неверной строки', () {
      expect(validateDate('abc', 'Дата'), isNotNull);
    });
  });
}