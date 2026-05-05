import 'package:flutter/material.dart';

import '../models/lab_loan_model.dart';

class LabLoanTile extends StatelessWidget {
  final LabLoanModel loan;
  final VoidCallback onChangeStatus;
  final VoidCallback onDelete;

  const LabLoanTile({
    super.key,
    required this.loan,
    required this.onChangeStatus,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          loan.itemName,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estudiante: ${loan.studentName}',
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text('Estado: ${loan.status}'),
            const SizedBox(height: 4),
            Text(
              loan.pendingSync
                  ? 'Pendiente de sincronización'
                  : 'Sincronizado',
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'estado') {
              onChangeStatus();
            }

            if (value == 'eliminar') {
              onDelete();
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'estado',
              child: Text('Cambiar estado'),
            ),
            PopupMenuItem(
              value: 'eliminar',
              child: Text('Eliminar'),
            ),
          ],
        ),
      ),
    );
  }
}