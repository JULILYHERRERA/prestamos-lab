import '../data/app_database.dart';
import '../models/lab_loan_model.dart';
import 'lab_loan_remote_service.dart';

class LabLoanRepository {
  final AppDatabase localDb;
  final LabLoanRemoteService remoteService;

  LabLoanRepository({
    required this.localDb,
    required this.remoteService,
  });

  Stream<List<LabLoanModel>> watchLoans() {
    return localDb.watchLoans();
  }

  Future<void> addLoan({
    required String studentName,
    required String itemName,
  }) async {
    final now = DateTime.now();

    final loan = LabLoanModel(
      studentName: studentName,
      itemName: itemName,
      status: 'pendiente',
      createdAt: now,
      updatedAt: now,
      pendingSync: true,
    );

    final savedLoan = await localDb.insertLoan(loan);

    await remoteService.upsertLoan(savedLoan);

    if (savedLoan.id != null) {
      await localDb.markAsSynced(savedLoan.id!);
    }
  }

  Future<void> changeStatus(LabLoanModel loan) async {
    final newStatus = loan.status == 'pendiente' ? 'devuelto' : 'pendiente';

    final updatedLoan = loan.copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
      pendingSync: true,
    );

    await localDb.updateLoan(updatedLoan);
    await remoteService.upsertLoan(updatedLoan);

    if (updatedLoan.id != null) {
      await localDb.markAsSynced(updatedLoan.id!);
    }
  }

  Future<void> deleteLoan(LabLoanModel loan) async {
    if (loan.id == null) return;

    await localDb.deleteLoan(loan.id!);
    await remoteService.deleteLoan(loan.id!);
  }

  Future<void> syncPendingLoans() async {
    final pendingLoans = await localDb.getPendingLoans();

    for (final loan in pendingLoans) {
      await remoteService.upsertLoan(loan);

      if (loan.id != null) {
        await localDb.markAsSynced(loan.id!);
      }
    }
  }

  Future<void> refreshFromRemote() async {
    final remoteLoans = await remoteService.fetchLoans();

    for (final loan in remoteLoans) {
      await localDb.upsertFromRemote(loan);
    }
  }

  Future<void> loadInitialData() async {
    await refreshFromRemote();
    await syncPendingLoans();
  }
}