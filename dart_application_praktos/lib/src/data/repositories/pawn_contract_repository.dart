import '../database.dart';
import '../../domain/models/pawn_contract.dart';

class PawnContractRepository {
  final PawnShopDatabase _db;

  PawnContractRepository(this._db);

  void create(PawnContract contract) {
    _db.sqlite.execute(
      'INSERT OR REPLACE INTO pawn_contracts (id, contractNumber, customerId, itemId, loanAmount, interestRate, startDate, dueDate, status, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [
        contract.id,
        contract.contractNumber,
        contract.customerId,
        contract.itemId,
        contract.loanAmount,
        contract.interestRate,
        contract.startDate.toIso8601String(),
        contract.dueDate.toIso8601String(),
        contract.status,
        contract.notes,
      ],
    );
  }

  List<PawnContract> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM pawn_contracts');
    return rows.map((r) => PawnContract.fromMap(r)).toList();
  }

  PawnContract? readById(String id) {
    final rows = _db.sqlite.select('SELECT * FROM pawn_contracts WHERE id = ?', [id]);
    return rows.isNotEmpty ? PawnContract.fromMap(rows.first) : null;
  }

  void update(PawnContract contract) {
    _db.sqlite.execute(
      'UPDATE pawn_contracts SET contractNumber = ?, customerId = ?, itemId = ?, loanAmount = ?, interestRate = ?, startDate = ?, dueDate = ?, status = ?, notes = ? WHERE id = ?',
      [
        contract.contractNumber,
        contract.customerId,
        contract.itemId,
        contract.loanAmount,
        contract.interestRate,
        contract.startDate.toIso8601String(),
        contract.dueDate.toIso8601String(),
        contract.status,
        contract.notes,
        contract.id,
      ],
    );
  }

  void delete(String id) {
    _db.sqlite.execute('DELETE FROM pawn_contracts WHERE id = ?', [id]);
  }
}