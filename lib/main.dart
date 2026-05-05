import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'data/app_database.dart';
import 'firebase_options.dart';
import 'pages/lab_loans_page.dart';
import 'services/lab_loan_remote_service.dart';
import 'services/lab_loan_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Base de datos local (Drift / SQLite)
  final database = AppDatabase();

  // Servicio remoto (Firestore)
  final remoteService = LabLoanRemoteService();

  // Repositorio que conecta SQLite local + Firebase
  final repository = LabLoanRepository(
    localDb: database,
    remoteService: remoteService,
  );

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final LabLoanRepository repository;

  const MyApp({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Préstamos de laboratorio',
      home: LabLoansPage(repository: repository),
    );
  }
}