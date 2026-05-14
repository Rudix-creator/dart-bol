import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class PawnShopDatabase {
  final Database sqlite;

  PawnShopDatabase(String filePath) : sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  factory PawnShopDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'pawnshop.db');
    return PawnShopDatabase(filePath);
  }

  /// Конструктор для тестов — создаёт БД в памяти.
  factory PawnShopDatabase.inMemory() {
    return PawnShopDatabase(':memory:');
  }

  void _createTables() {
    sqlite.execute('PRAGMA foreign_keys = ON;');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS customers (
        id           TEXT PRIMARY KEY,
        fullName     TEXT NOT NULL,
        phone        TEXT NOT NULL,
        passportData TEXT
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS items (
        id          TEXT PRIMARY KEY,
        title       TEXT NOT NULL,
        category    TEXT NOT NULL,
        description TEXT,
        buyPrice    REAL NOT NULL,
        sellPrice   REAL NOT NULL,
        condition   TEXT DEFAULT 'Б/У',
        isInStock   INTEGER DEFAULT 1
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS transactions (
        id          TEXT PRIMARY KEY,
        dateTime    TEXT NOT NULL,
        customerId  TEXT NOT NULL,
        itemId      TEXT NOT NULL,
        type        TEXT NOT NULL,
        quantity    INTEGER DEFAULT 1,
        totalAmount REAL NOT NULL,
        FOREIGN KEY (customerId) REFERENCES customers(id) ON DELETE CASCADE,
        FOREIGN KEY (itemId)     REFERENCES items(id)     ON DELETE CASCADE
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS pawn_contracts (
        id             TEXT PRIMARY KEY,
        contractNumber TEXT UNIQUE NOT NULL,
        customerId     TEXT NOT NULL,
        itemId         TEXT NOT NULL,
        loanAmount     REAL NOT NULL,
        interestRate   REAL DEFAULT 0.0,
        startDate      TEXT NOT NULL,
        dueDate        TEXT NOT NULL,
        status         TEXT DEFAULT 'ACTIVE',
        notes          TEXT,
        FOREIGN KEY (customerId) REFERENCES customers(id) ON DELETE CASCADE,
        FOREIGN KEY (itemId)     REFERENCES items(id)     ON DELETE CASCADE
      );
    ''');
  }

  void close() => sqlite.dispose();
}
