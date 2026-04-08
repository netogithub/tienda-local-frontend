import 'package:connectivity_plus/connectivity_plus.dart';
import '../database/app_database.dart';
import '../api/api_client.dart';
import 'package:drift/drift.dart';

class SyncService {
  final AppDatabase _db;
  final ApiClient _api;

  SyncService(this._db, this._api) {
    Connectivity().onConnectivityChanged.listen((result) {
      if (result != ConnectivityResult.none) {
        syncPendientes();
      }
    });
  }

  Future<void> syncPendientes() async {
    try {
      final ventasPendientes = await (_db.select(_db.ventasTable)
            ..where((v) => v.sincronizado.equals(false)))
          .get();

      if (ventasPendientes.isEmpty) return;

      final payload = {
        'ventas': ventasPendientes
            .map((v) => {
                  'id_local': v.id,
                  'total': v.total,
                  'metodo_pago': v.metodoPago,
                  'fecha': v.fecha.toIso8601String(),
                })
            .toList(),
      };

      final response = await _api.post('/sync/ventas/', data: payload);
      final confirmados = List<String>.from(response.data['confirmados']);

      for (final id in confirmados) {
        await (_db.update(_db.ventasTable)
              ..where((v) => v.id.equals(id)))
            .write(VentasTableCompanion(sincronizado: Value(true)));
      }
    } catch (e) {
      // Sin internet: reintenta en la próxima conexión
    }
  }
}
