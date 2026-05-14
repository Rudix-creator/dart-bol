/// Возвращает true, если число строго больше нуля.
bool isPositive(num value) => value > 0;

/// Возвращает сообщение об ошибке или null.
String? validatePositive(num value, String fieldName) {
  if (!isPositive(value)) return 'Поле "$fieldName" должно быть больше 0.';
  return null;
}

/// Возвращает true, если строка корректно парсится в DateTime.
bool isValidDate(String value) {
  try {
    DateTime.parse(value.trim());
    return true;
  } catch (_) {
    return false;
  }
}

/// Возвращает сообщение об ошибке или null.
String? validateDate(String value, String fieldName) {
  if (!isValidDate(value)) {
    return 'Поле "$fieldName": введите дату в формате YYYY-MM-DD или YYYY-MM-DDTHH:MM:SS.';
  }
  return null;
}
