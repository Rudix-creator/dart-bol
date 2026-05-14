import '../database.dart';
import '../../domain/models/item.dart';

class ItemRepository {
  final PawnShopDatabase _db;

  ItemRepository(this._db);

  void create(Item item) {
    _db.sqlite.execute(
      'INSERT OR REPLACE INTO items (id, title, category, description, buyPrice, sellPrice, condition, isInStock) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
      [
        item.id,
        item.title,
        item.category,
        item.description,
        item.buyPrice,
        item.sellPrice,
        item.condition,
        item.isInStock ? 1 : 0,
      ],
    );
  }

  List<Item> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM items');
    return rows.map((r) => Item.fromMap(r)).toList();
  }

  Item? readById(String id) {
    final rows = _db.sqlite.select('SELECT * FROM items WHERE id = ?', [id]);
    return rows.isNotEmpty ? Item.fromMap(rows.first) : null;
  }

  void update(Item item) {
    _db.sqlite.execute(
      'UPDATE items SET title = ?, category = ?, description = ?, buyPrice = ?, sellPrice = ?, condition = ?, isInStock = ? WHERE id = ?',
      [
        item.title,
        item.category,
        item.description,
        item.buyPrice,
        item.sellPrice,
        item.condition,
        item.isInStock ? 1 : 0,
        item.id,
      ],
    );
  }

  void delete(String id) {
    _db.sqlite.execute('DELETE FROM items WHERE id = ?', [id]);
  }
}