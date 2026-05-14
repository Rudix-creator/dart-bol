import '../database.dart';
import '../../domain/models/transaction.dart';

class TransactionRepository {
  final PawnShopDatabase _db;

  TransactionRepository(this._db);

  void create(Transaction transaction) {
    _db.sqlite.execute(
      'INSERT OR REPLACE INTO transactions (id, dateTime, customerId, itemId, type, quantity, totalAmount) VALUES (?, ?, ?, ?, ?, ?, ?)',
      [
        transaction.id,
        transaction.dateTime.toIso8601String(),
        transaction.customerId,
        transaction.itemId,
        transaction.type,
        transaction.quantity,
        transaction.totalAmount,
      ],
    );
  }

  List<Transaction> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM transactions');
    return rows.map((r) => Transaction.fromMap(r)).toList();
  }

  Transaction? readById(String id) {
    final rows = _db.sqlite.select('SELECT * FROM transactions WHERE id = ?', [id]);
    return rows.isNotEmpty ? Transaction.fromMap(rows.first) : null;
  }

  void update(Transaction transaction) {
    _db.sqlite.execute(
      'UPDATE transactions SET dateTime = ?, customerId = ?, itemId = ?, type = ?, quantity = ?, totalAmount = ? WHERE id = ?',
      [
        transaction.dateTime.toIso8601String(),
        transaction.customerId,
        transaction.itemId,
        transaction.type,
        transaction.quantity,
        transaction.totalAmount,
        transaction.id,
      ],
    );
  }

  void delete(String id) {
    _db.sqlite.execute('DELETE FROM transactions WHERE id = ?', [id]);
  }
}