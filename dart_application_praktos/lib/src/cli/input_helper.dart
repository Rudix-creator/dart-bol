import 'dart:io';

import '../domain/validators/text_validator.dart';
import '../domain/validators/number_validator.dart';

/// Запрашивает строку повторно, пока не получит непустой ввод.
String askString(String label) {
  while (true) {
    stdout.write('$label: ');
    final value = stdin.readLineSync()?.trim() ?? '';
    final error = validateNotBlank(value, label);
    if (error == null) return value;
    stdout.writeln('  ⚠ $error');
  }
}

/// Запрашивает необязательную строку (может быть пустой).
String? askOptionalString(String label) {
  stdout.write('$label (необязательно): ');
  final value = stdin.readLineSync()?.trim() ?? '';
  return value.isEmpty ? null : value;
}

/// Запрашивает дробное число > 0.
double askPositiveDouble(String label) {
  while (true) {
    stdout.write('$label (число > 0): ');
    final raw = stdin.readLineSync()?.trim().replaceAll(',', '.') ?? '';
    final parsed = double.tryParse(raw);
    if (parsed == null) {
      stdout.writeln('  ⚠ Введите корректное число.');
      continue;
    }
    final error = validatePositive(parsed, label);
    if (error == null) return parsed;
    stdout.writeln('  ⚠ $error');
  }
}

/// Запрашивает целое число > 0.
int askPositiveInt(String label) {
  while (true) {
    stdout.write('$label (целое > 0): ');
    final raw = stdin.readLineSync()?.trim() ?? '';
    final parsed = int.tryParse(raw);
    if (parsed == null) {
      stdout.writeln('  ⚠ Введите целое число.');
      continue;
    }
    final error = validatePositive(parsed, label);
    if (error == null) return parsed;
    stdout.writeln('  ⚠ $error');
  }
}

/// Запрашивает дату в формате YYYY-MM-DD.
DateTime askDate(String label) {
  while (true) {
    stdout.write('$label (YYYY-MM-DD): ');
    final raw = stdin.readLineSync()?.trim() ?? '';
    final error = validateDate(raw, label);
    if (error == null) return DateTime.parse(raw);
    stdout.writeln('  ⚠ $error');
  }
}

/// Запрашивает выбор из списка вариантов.
String askChoice(String label, List<String> options) {
  while (true) {
    stdout.writeln('$label:');
    for (var i = 0; i < options.length; i++) {
      stdout.writeln('  ${i + 1}) ${options[i]}');
    }
    stdout.write('Выберите номер: ');
    final raw = stdin.readLineSync()?.trim() ?? '';
    final index = int.tryParse(raw);
    if (index != null && index >= 1 && index <= options.length) {
      return options[index - 1];
    }
    stdout.writeln('  ⚠ Введите номер от 1 до ${options.length}.');
  }
}

/// Генерирует простой уникальный ID на основе времени.
String generateId() => DateTime.now().millisecondsSinceEpoch.toString();
