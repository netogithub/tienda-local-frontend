part of '../app_database.dart';

class ProductosTable extends Table {
  TextColumn get id => text()();
  TextColumn get idNegocio => text()();
  TextColumn get nombre => text()();
  TextColumn get categoriaId => text().nullable()();
  RealColumn get precioVenta => real()();
  RealColumn get precioCosto => real().withDefault(const Constant(0))();
  TextColumn get unidad => text().withDefault(const Constant('pieza'))();
  RealColumn get stockActual => real().withDefault(const Constant(0))();
  RealColumn get stockMinimo => real().withDefault(const Constant(0))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  BoolColumn get sincronizado => boolean().withDefault(const Constant(false))();
  DateTimeColumn get actualizadoEn =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
