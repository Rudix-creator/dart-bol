/// Возвращает true, если строка не пустая после trim().
bool isNotBlank(String value) => value.trim().isNotEmpty;

/// Возвращает сообщение об ошибке или null, если строка валидна.
String? validateNotBlank(String value, String fieldName) {
  if (!isNotBlank(value)) return 'Поле "$fieldName" не может быть пустым.';
  return null;
}
