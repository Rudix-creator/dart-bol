import '../database.dart';
import '../../domain/models/customer.dart';

class CustomerRepository {
  final PawnShopDatabase _db;

  CustomerRepository(this._db);

  void create(Customer customer) {
    _db.sqlite.execute(
      'INSERT OR REPLACE INTO customers (id, fullName, phone, passportData) VALUES (?, ?, ?, ?)',
      [customer.id, customer.fullName, customer.phone, customer.passportData],
    );
  }

  List<Customer> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM customers');
    return rows.map((r) => Customer.fromMap(r)).toList();
  }

  Customer? readById(String id) {
    final rows = _db.sqlite.select('SELECT * FROM customers WHERE id = ?', [id]);
    return rows.isNotEmpty ? Customer.fromMap(rows.first) : null;
  }

  void update(Customer customer) {
    _db.sqlite.execute(
      'UPDATE customers SET fullName = ?, phone = ?, passportData = ? WHERE id = ?',
      [customer.fullName, customer.phone, customer.passportData, customer.id],
    );
  }

  void delete(String id) {
    _db.sqlite.execute('DELETE FROM customers WHERE id = ?', [id]);
  }
}