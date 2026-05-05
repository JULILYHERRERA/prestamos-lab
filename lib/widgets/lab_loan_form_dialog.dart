import 'package:flutter/material.dart';

class LabLoanFormResult {
  final String studentName;
  final String itemName;

  const LabLoanFormResult({
    required this.studentName,
    required this.itemName,
  });
}

class LabLoanFormDialog extends StatefulWidget {
  const LabLoanFormDialog({super.key});

  @override
  State<LabLoanFormDialog> createState() => _LabLoanFormDialogState();
}

class _LabLoanFormDialogState extends State<LabLoanFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _studentController = TextEditingController();
  final _itemController = TextEditingController();

  @override
  void dispose() {
    _studentController.dispose();
    _itemController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      LabLoanFormResult(
        studentName: _studentController.text.trim(),
        itemName: _itemController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nuevo prestamo'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _studentController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingrese el nombre del estudiante';
                }

                if (value.trim().length < 3) {
                  return 'El nombre es demasiado corto';
                }

                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _itemController,
              decoration: const InputDecoration(
                labelText: 'Elemento prestado',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingrese el elemento prestado';
                }

                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}