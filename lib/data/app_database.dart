import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../models/lab_loan_model.dart';

part 'app_database.g.dart';

class LabLoans extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get studentName => text()();

  TextColumn get itemName => text()();

  TextColumn get status => text().withDefault(const Constant('pendiente'))();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  BoolColumn get pendingSync => boolean().withDefault(const Constant(true))();
}

@DriftDatabase(tables: [LabLoans])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'lab_loans_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.dart.js'),
      ),
    );
  }

  LabLoanModel _mapToModel(LabLoan row) {
    return LabLoanModel(
      id: row.id,
      studentName: row.studentName,
      itemName: row.itemName,
      status: row.status,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      pendingSync: row.pendingSync,
    );
  }

  Stream<List<LabLoanModel>> watchLoans() {
    final query = select(labLoans)
      ..orderBy([
        (l) => OrderingTerm.desc(l.updatedAt),
      ]);

    return query.watch().map(
          (rows) => rows.map(_mapToModel).toList(),
        );
  }

  Future<LabLoanModel> insertLoan(LabLoanModel loan) async {
    final insertedId = await into(labLoans).insert(
      LabLoansCompanion.insert(
        studentName: loan.studentName,
        itemName: loan.itemName,
        status: Value(loan.status),
        createdAt: loan.createdAt,
        updatedAt: loan.updatedAt,
        pendingSync: Value(loan.pendingSync),
      ),
    );

    return loan.copyWith(id: insertedId);
  }

  Future<void> updateLoan(LabLoanModel loan) async {
    if (loan.id == null) return;

    await update(labLoans).replace(
      LabLoan(
        id: loan.id!,
        studentName: loan.studentName,
        itemName: loan.itemName,
        status: loan.status,
        createdAt: loan.createdAt,
        updatedAt: loan.updatedAt,
        pendingSync: loan.pendingSync,
      ),
    );
  }

  Future<void> deleteLoan(int id) async {
    await (delete(labLoans)..where((l) => l.id.equals(id))).go();
  }

  Future<List<LabLoanModel>> getPendingLoans() async {
    final rows = await (select(labLoans)
          ..where((l) => l.pendingSync.equals(true)))
        .get();

    return rows.map(_mapToModel).toList();
  }

  Future<void> markAsSynced(int id) async {
    await (update(labLoans)..where((l) => l.id.equals(id))).write(
      const LabLoansCompanion(
        pendingSync: Value(false),
      ),
    );
  }

  Future<void> upsertFromRemote(LabLoanModel loan) async {
    if (loan.id == null) return;

    await into(labLoans).insertOnConflictUpdate(
      LabLoansCompanion(
        id: Value(loan.id!),
        studentName: Value(loan.studentName),
        itemName: Value(loan.itemName),
        status: Value(loan.status),
        createdAt: Value(loan.createdAt),
        updatedAt: Value(loan.updatedAt),
        pendingSync: const Value(false),
      ),
    );
  }
}