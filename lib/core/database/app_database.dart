import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'tables/productos_table.dart';
part 'tables/ventas_table.dart';
part 'app_database.g.dart'; // generado con: dart run build_runner build

@DriftDatabase(tables: [ProductosTable, VentasTable, VentaDetallesTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'tienda_local.db'));
      return NativeDatabase.createInBackground(file);
    });
  }
}
