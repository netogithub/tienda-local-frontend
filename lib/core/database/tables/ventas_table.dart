part of '../app_database.dart';

class VentasTable extends Table {
  TextColumn get id => text()(); // UUID generado localmente
  TextColumn get idNegocio => text()();
  TextColumn get clienteId => text().nullable()();
  RealColumn get total => real()();
  TextColumn get metodoPago =>
      text().withDefault(const Constant('efectivo'))();
  DateTimeColumn get fecha => dateTime()();
  BoolColumn get sincronizado => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class VentaDetallesTable extends Table {
  TextColumn get id => text()();
  TextColumn get ventaId => text()();
  TextColumn get productoId => text()();
  RealColumn get cantidad => real()();
  RealColumn get precioUnitario => real()();
  RealColumn get subtotal => real()();

  @override
  Set<Column> get primaryKey => {id};
}
