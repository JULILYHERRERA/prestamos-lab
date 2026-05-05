import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/lab_loan_model.dart';
import 'app_logger.dart';

enum QaRemoteFailure { none, network, unexpected, toolong, repeat }

class LabLoanRemoteService {
  final CollectionReference<Map<String, dynamic>> _loansRef = FirebaseFirestore
      .instance
      .collection('lab');

  QaRemoteFailure _nextFailure = QaRemoteFailure.none;

  void simulateNetworkErrorOnce() {
    _nextFailure = QaRemoteFailure.network;
  }

  void simulateUnexpectedErrorOnce() {
    _nextFailure = QaRemoteFailure.unexpected;
  }

  //toolong
  void simulateToolongErrorOnce() {
    _nextFailure = QaRemoteFailure.toolong;
  }

  //repeat
  void simulateReapeatErrorOnce() {
    _nextFailure = QaRemoteFailure.repeat;
  }

  void _throwFailureIfNeeded() {
    final failure = _nextFailure;
    _nextFailure = QaRemoteFailure.none;

    if (failure == QaRemoteFailure.network) {
      throw const SocketException('Simulación QA: no hay conexión a internet.');
    }

    if (failure == QaRemoteFailure.unexpected) {
      throw StateError(
        'Simulación QA: error inesperado en el servicio remoto.',
      );
    }

    //toolong
    if (failure == QaRemoteFailure.toolong) {
      throw StateError('Simulación QA: toolong very long do more shorter.');
    }

    //repeat
    if (failure == QaRemoteFailure.repeat) {
      throw StateError('Simulación QA: too repitis do it again');
    }
  }

  Future<void> upsertLoan(LabLoanModel loan) async {
    if (loan.id == null) {
      AppLogger.warning('no se puede sincronizar un item sin id');
      return;
    }

    AppLogger.debug('intentando guardar item en firebase:  ${loan.id}');

    _throwFailureIfNeeded();

    try {
      await _loansRef.doc(loan.id.toString()).set(loan.toFirestore());
      AppLogger.info('item guardada en firebase: ${loan.id}');
    } on FirebaseException catch (error, stackTrace) {
      AppLogger.error(
        'firebaseexception guardando item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } on SocketException catch (error, stackTrace) {
      AppLogger.error(
        'error de red item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } catch (error, stackTrace) {
      AppLogger.error(
        'error inesperado guardando item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> deleteLoan(int id) async {
    AppLogger.debug('Intentando eliminar item en Firebase: $id');

    _throwFailureIfNeeded();

    try {
      
      await _loansRef.doc(id.toString()).delete();

      AppLogger.info('Item eliminada en Firebase: $id');
    } on FirebaseException catch (error, stackTrace) {
      AppLogger.error(
        'FirebaseException eliminando item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } on SocketException catch (error, stackTrace) {
      AppLogger.error(
        'Error de red eliminando item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } catch (error, stackTrace) {
      AppLogger.error(
        'Error inesperado eliminando item remota',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<List<LabLoanModel>> fetchLoans() async {
    AppLogger.debug('Consultando items desde Firebase');
    _throwFailureIfNeeded();

    try {
      final snapshot = await _loansRef.get();

      AppLogger.info(
        'itemns obtenidas desde Firebase: ${snapshot.docs.length}',
      );

      return snapshot.docs.map((doc) {
        return LabLoanModel.fromFirestore(doc.data(), id: int.parse(doc.id));
      }).toList();
    } on FirebaseException catch (error, stackTrace) {
      AppLogger.error(
        'FirebaseException consultando items remotas',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } on SocketException catch (error, stackTrace) {
      AppLogger.error(
        'Error de red consultando items remotas',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } catch (error, stackTrace) {
      AppLogger.error(
        'Error inesperado consultando items remotas',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
