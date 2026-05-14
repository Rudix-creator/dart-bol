import 'package:dart_application_praktos/dart_application_praktos.dart';

void main(List<String> arguments) {
  final db = PawnShopDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}