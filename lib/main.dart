import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'core/database/app_database.dart';
import 'core/api/api_client.dart';
import 'core/sync/sync_service.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerSingleton<AppDatabase>(AppDatabase());
  getIt.registerSingleton<ApiClient>(ApiClient());
  getIt.registerSingleton<SyncService>(
    SyncService(getIt<AppDatabase>(), getIt<ApiClient>()),
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const TiendaLocalApp());
}

class TiendaLocalApp extends StatelessWidget {
  const TiendaLocalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tienda Local',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D6A4F),
        ),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(child: Text('Tienda Local — Fase 1')),
      ),
    );
  }
}
