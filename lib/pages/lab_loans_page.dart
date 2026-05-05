import 'package:flutter/material.dart';

import '../models/lab_loan_model.dart';
import '../services/lab_loan_repository.dart';
import '../widgets/lab_loan_form_dialog.dart';
import '../widgets/lab_loan_tile.dart';

class LabLoansPage extends StatefulWidget {
  final LabLoanRepository repository;

  const LabLoansPage({
    super.key,
    required this.repository,
  });

  @override
  State<LabLoansPage> createState() => _LabLoansPageState();
}

class _LabLoansPageState extends State<LabLoansPage> {
  late final Stream<List<LabLoanModel>> _loansStream;

  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    _loansStream = widget.repository.watchLoans();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await widget.repository.loadInitialData();
    } catch (e) {
      _errorMessage = 'No se pudieron cargar los préstamos.';
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _addLoan() async {
    final result = await showDialog<LabLoanFormResult>(
      context: context,
      builder: (_) => const LabLoanFormDialog(),
    );

    if (result == null) return;

    try {
      await widget.repository.addLoan(
        studentName: result.studentName,
        itemName: result.itemName,
      );
    } catch (e) {
      _showMessage('No se pudo crear el préstamo.');
    }
  }

  Future<void> _changeStatus(LabLoanModel loan) async {
    try {
      await widget.repository.changeStatus(loan);
    } catch (e) {
      _showMessage('No se pudo cambiar el estado.');
    }
  }

  Future<void> _deleteLoan(LabLoanModel loan) async {
    try {
      await widget.repository.deleteLoan(loan);
    } catch (e) {
      _showMessage('No se pudo eliminar el préstamo.');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Ocurrió un error.'),
          const SizedBox(height: 8),
          Text(_errorMessage ?? 'No se pudo completar la operación.'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _loadInitialData,
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('No hay préstamos registrados.'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _addLoan,
            child: const Text('Crear préstamo'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Préstamos de laboratorio'),
        ),
        body: _buildErrorView(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Préstamos de laboratorio'),
      ),
      body: StreamBuilder<List<LabLoanModel>>(
        stream: _loansStream,
        builder: (context, snapshot) {
          final loans = snapshot.data ?? const [];

          if (snapshot.hasError) {
            return _buildErrorView();
          }

          if (loans.isEmpty) {
            return _buildEmptyView();
          }

          return ListView.builder(
            itemCount: loans.length,
            itemBuilder: (context, index) {
              final loan = loans[index];

              return LabLoanTile(
                loan: loan,
                onChangeStatus: () => _changeStatus(loan),
                onDelete: () => _deleteLoan(loan),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addLoan,
        child: const Icon(Icons.add),
      ),
    );
  }
}