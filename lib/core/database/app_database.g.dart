// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProductosTableTable extends ProductosTable
    with TableInfo<$ProductosTableTable, ProductosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idNegocioMeta =
      const VerificationMeta('idNegocio');
  @override
  late final GeneratedColumn<String> idNegocio = GeneratedColumn<String>(
      'id_negocio', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoriaIdMeta =
      const VerificationMeta('categoriaId');
  @override
  late final GeneratedColumn<String> categoriaId = GeneratedColumn<String>(
      'categoria_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _precioVentaMeta =
      const VerificationMeta('precioVenta');
  @override
  late final GeneratedColumn<double> precioVenta = GeneratedColumn<double>(
      'precio_venta', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _precioCostoMeta =
      const VerificationMeta('precioCosto');
  @override
  late final GeneratedColumn<double> precioCosto = GeneratedColumn<double>(
      'precio_costo', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _unidadMeta = const VerificationMeta('unidad');
  @override
  late final GeneratedColumn<String> unidad = GeneratedColumn<String>(
      'unidad', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pieza'));
  static const VerificationMeta _stockActualMeta =
      const VerificationMeta('stockActual');
  @override
  late final GeneratedColumn<double> stockActual = GeneratedColumn<double>(
      'stock_actual', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _stockMinimoMeta =
      const VerificationMeta('stockMinimo');
  @override
  late final GeneratedColumn<double> stockMinimo = GeneratedColumn<double>(
      'stock_minimo', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
      'activo', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("activo" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _sincronizadoMeta =
      const VerificationMeta('sincronizado');
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
      'sincronizado', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("sincronizado" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<DateTime> actualizadoEn =
      GeneratedColumn<DateTime>('actualizado_en', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: false,
          defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        idNegocio,
        nombre,
        categoriaId,
        precioVenta,
        precioCosto,
        unidad,
        stockActual,
        stockMinimo,
        activo,
        sincronizado,
        actualizadoEn
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'productos_table';
  @override
  VerificationContext validateIntegrity(Insertable<ProductosTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_negocio')) {
      context.handle(_idNegocioMeta,
          idNegocio.isAcceptableOrUnknown(data['id_negocio']!, _idNegocioMeta));
    } else if (isInserting) {
      context.missing(_idNegocioMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
          _categoriaIdMeta,
          categoriaId.isAcceptableOrUnknown(
              data['categoria_id']!, _categoriaIdMeta));
    }
    if (data.containsKey('precio_venta')) {
      context.handle(
          _precioVentaMeta,
          precioVenta.isAcceptableOrUnknown(
              data['precio_venta']!, _precioVentaMeta));
    } else if (isInserting) {
      context.missing(_precioVentaMeta);
    }
    if (data.containsKey('precio_costo')) {
      context.handle(
          _precioCostoMeta,
          precioCosto.isAcceptableOrUnknown(
              data['precio_costo']!, _precioCostoMeta));
    }
    if (data.containsKey('unidad')) {
      context.handle(_unidadMeta,
          unidad.isAcceptableOrUnknown(data['unidad']!, _unidadMeta));
    }
    if (data.containsKey('stock_actual')) {
      context.handle(
          _stockActualMeta,
          stockActual.isAcceptableOrUnknown(
              data['stock_actual']!, _stockActualMeta));
    }
    if (data.containsKey('stock_minimo')) {
      context.handle(
          _stockMinimoMeta,
          stockMinimo.isAcceptableOrUnknown(
              data['stock_minimo']!, _stockMinimoMeta));
    }
    if (data.containsKey('activo')) {
      context.handle(_activoMeta,
          activo.isAcceptableOrUnknown(data['activo']!, _activoMeta));
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
          _sincronizadoMeta,
          sincronizado.isAcceptableOrUnknown(
              data['sincronizado']!, _sincronizadoMeta));
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductosTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      idNegocio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_negocio'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      categoriaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categoria_id']),
      precioVenta: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}precio_venta'])!,
      precioCosto: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}precio_costo'])!,
      unidad: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unidad'])!,
      stockActual: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stock_actual'])!,
      stockMinimo: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stock_minimo'])!,
      activo: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}activo'])!,
      sincronizado: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sincronizado'])!,
      actualizadoEn: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}actualizado_en'])!,
    );
  }

  @override
  $ProductosTableTable createAlias(String alias) {
    return $ProductosTableTable(attachedDatabase, alias);
  }
}

class ProductosTableData extends DataClass
    implements Insertable<ProductosTableData> {
  final String id;
  final String idNegocio;
  final String nombre;
  final String? categoriaId;
  final double precioVenta;
  final double precioCosto;
  final String unidad;
  final double stockActual;
  final double stockMinimo;
  final bool activo;
  final bool sincronizado;
  final DateTime actualizadoEn;
  const ProductosTableData(
      {required this.id,
      required this.idNegocio,
      required this.nombre,
      this.categoriaId,
      required this.precioVenta,
      required this.precioCosto,
      required this.unidad,
      required this.stockActual,
      required this.stockMinimo,
      required this.activo,
      required this.sincronizado,
      required this.actualizadoEn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_negocio'] = Variable<String>(idNegocio);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || categoriaId != null) {
      map['categoria_id'] = Variable<String>(categoriaId);
    }
    map['precio_venta'] = Variable<double>(precioVenta);
    map['precio_costo'] = Variable<double>(precioCosto);
    map['unidad'] = Variable<String>(unidad);
    map['stock_actual'] = Variable<double>(stockActual);
    map['stock_minimo'] = Variable<double>(stockMinimo);
    map['activo'] = Variable<bool>(activo);
    map['sincronizado'] = Variable<bool>(sincronizado);
    map['actualizado_en'] = Variable<DateTime>(actualizadoEn);
    return map;
  }

  ProductosTableCompanion toCompanion(bool nullToAbsent) {
    return ProductosTableCompanion(
      id: Value(id),
      idNegocio: Value(idNegocio),
      nombre: Value(nombre),
      categoriaId: categoriaId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoriaId),
      precioVenta: Value(precioVenta),
      precioCosto: Value(precioCosto),
      unidad: Value(unidad),
      stockActual: Value(stockActual),
      stockMinimo: Value(stockMinimo),
      activo: Value(activo),
      sincronizado: Value(sincronizado),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory ProductosTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductosTableData(
      id: serializer.fromJson<String>(json['id']),
      idNegocio: serializer.fromJson<String>(json['idNegocio']),
      nombre: serializer.fromJson<String>(json['nombre']),
      categoriaId: serializer.fromJson<String?>(json['categoriaId']),
      precioVenta: serializer.fromJson<double>(json['precioVenta']),
      precioCosto: serializer.fromJson<double>(json['precioCosto']),
      unidad: serializer.fromJson<String>(json['unidad']),
      stockActual: serializer.fromJson<double>(json['stockActual']),
      stockMinimo: serializer.fromJson<double>(json['stockMinimo']),
      activo: serializer.fromJson<bool>(json['activo']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
      actualizadoEn: serializer.fromJson<DateTime>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idNegocio': serializer.toJson<String>(idNegocio),
      'nombre': serializer.toJson<String>(nombre),
      'categoriaId': serializer.toJson<String?>(categoriaId),
      'precioVenta': serializer.toJson<double>(precioVenta),
      'precioCosto': serializer.toJson<double>(precioCosto),
      'unidad': serializer.toJson<String>(unidad),
      'stockActual': serializer.toJson<double>(stockActual),
      'stockMinimo': serializer.toJson<double>(stockMinimo),
      'activo': serializer.toJson<bool>(activo),
      'sincronizado': serializer.toJson<bool>(sincronizado),
      'actualizadoEn': serializer.toJson<DateTime>(actualizadoEn),
    };
  }

  ProductosTableData copyWith(
          {String? id,
          String? idNegocio,
          String? nombre,
          Value<String?> categoriaId = const Value.absent(),
          double? precioVenta,
          double? precioCosto,
          String? unidad,
          double? stockActual,
          double? stockMinimo,
          bool? activo,
          bool? sincronizado,
          DateTime? actualizadoEn}) =>
      ProductosTableData(
        id: id ?? this.id,
        idNegocio: idNegocio ?? this.idNegocio,
        nombre: nombre ?? this.nombre,
        categoriaId: categoriaId.present ? categoriaId.value : this.categoriaId,
        precioVenta: precioVenta ?? this.precioVenta,
        precioCosto: precioCosto ?? this.precioCosto,
        unidad: unidad ?? this.unidad,
        stockActual: stockActual ?? this.stockActual,
        stockMinimo: stockMinimo ?? this.stockMinimo,
        activo: activo ?? this.activo,
        sincronizado: sincronizado ?? this.sincronizado,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      );
  ProductosTableData copyWithCompanion(ProductosTableCompanion data) {
    return ProductosTableData(
      id: data.id.present ? data.id.value : this.id,
      idNegocio: data.idNegocio.present ? data.idNegocio.value : this.idNegocio,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      categoriaId:
          data.categoriaId.present ? data.categoriaId.value : this.categoriaId,
      precioVenta:
          data.precioVenta.present ? data.precioVenta.value : this.precioVenta,
      precioCosto:
          data.precioCosto.present ? data.precioCosto.value : this.precioCosto,
      unidad: data.unidad.present ? data.unidad.value : this.unidad,
      stockActual:
          data.stockActual.present ? data.stockActual.value : this.stockActual,
      stockMinimo:
          data.stockMinimo.present ? data.stockMinimo.value : this.stockMinimo,
      activo: data.activo.present ? data.activo.value : this.activo,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductosTableData(')
          ..write('id: $id, ')
          ..write('idNegocio: $idNegocio, ')
          ..write('nombre: $nombre, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('precioVenta: $precioVenta, ')
          ..write('precioCosto: $precioCosto, ')
          ..write('unidad: $unidad, ')
          ..write('stockActual: $stockActual, ')
          ..write('stockMinimo: $stockMinimo, ')
          ..write('activo: $activo, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      idNegocio,
      nombre,
      categoriaId,
      precioVenta,
      precioCosto,
      unidad,
      stockActual,
      stockMinimo,
      activo,
      sincronizado,
      actualizadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductosTableData &&
          other.id == this.id &&
          other.idNegocio == this.idNegocio &&
          other.nombre == this.nombre &&
          other.categoriaId == this.categoriaId &&
          other.precioVenta == this.precioVenta &&
          other.precioCosto == this.precioCosto &&
          other.unidad == this.unidad &&
          other.stockActual == this.stockActual &&
          other.stockMinimo == this.stockMinimo &&
          other.activo == this.activo &&
          other.sincronizado == this.sincronizado &&
          other.actualizadoEn == this.actualizadoEn);
}

class ProductosTableCompanion extends UpdateCompanion<ProductosTableData> {
  final Value<String> id;
  final Value<String> idNegocio;
  final Value<String> nombre;
  final Value<String?> categoriaId;
  final Value<double> precioVenta;
  final Value<double> precioCosto;
  final Value<String> unidad;
  final Value<double> stockActual;
  final Value<double> stockMinimo;
  final Value<bool> activo;
  final Value<bool> sincronizado;
  final Value<DateTime> actualizadoEn;
  final Value<int> rowid;
  const ProductosTableCompanion({
    this.id = const Value.absent(),
    this.idNegocio = const Value.absent(),
    this.nombre = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.precioVenta = const Value.absent(),
    this.precioCosto = const Value.absent(),
    this.unidad = const Value.absent(),
    this.stockActual = const Value.absent(),
    this.stockMinimo = const Value.absent(),
    this.activo = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductosTableCompanion.insert({
    required String id,
    required String idNegocio,
    required String nombre,
    this.categoriaId = const Value.absent(),
    required double precioVenta,
    this.precioCosto = const Value.absent(),
    this.unidad = const Value.absent(),
    this.stockActual = const Value.absent(),
    this.stockMinimo = const Value.absent(),
    this.activo = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        idNegocio = Value(idNegocio),
        nombre = Value(nombre),
        precioVenta = Value(precioVenta);
  static Insertable<ProductosTableData> custom({
    Expression<String>? id,
    Expression<String>? idNegocio,
    Expression<String>? nombre,
    Expression<String>? categoriaId,
    Expression<double>? precioVenta,
    Expression<double>? precioCosto,
    Expression<String>? unidad,
    Expression<double>? stockActual,
    Expression<double>? stockMinimo,
    Expression<bool>? activo,
    Expression<bool>? sincronizado,
    Expression<DateTime>? actualizadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idNegocio != null) 'id_negocio': idNegocio,
      if (nombre != null) 'nombre': nombre,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (precioVenta != null) 'precio_venta': precioVenta,
      if (precioCosto != null) 'precio_costo': precioCosto,
      if (unidad != null) 'unidad': unidad,
      if (stockActual != null) 'stock_actual': stockActual,
      if (stockMinimo != null) 'stock_minimo': stockMinimo,
      if (activo != null) 'activo': activo,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductosTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? idNegocio,
      Value<String>? nombre,
      Value<String?>? categoriaId,
      Value<double>? precioVenta,
      Value<double>? precioCosto,
      Value<String>? unidad,
      Value<double>? stockActual,
      Value<double>? stockMinimo,
      Value<bool>? activo,
      Value<bool>? sincronizado,
      Value<DateTime>? actualizadoEn,
      Value<int>? rowid}) {
    return ProductosTableCompanion(
      id: id ?? this.id,
      idNegocio: idNegocio ?? this.idNegocio,
      nombre: nombre ?? this.nombre,
      categoriaId: categoriaId ?? this.categoriaId,
      precioVenta: precioVenta ?? this.precioVenta,
      precioCosto: precioCosto ?? this.precioCosto,
      unidad: unidad ?? this.unidad,
      stockActual: stockActual ?? this.stockActual,
      stockMinimo: stockMinimo ?? this.stockMinimo,
      activo: activo ?? this.activo,
      sincronizado: sincronizado ?? this.sincronizado,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idNegocio.present) {
      map['id_negocio'] = Variable<String>(idNegocio.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<String>(categoriaId.value);
    }
    if (precioVenta.present) {
      map['precio_venta'] = Variable<double>(precioVenta.value);
    }
    if (precioCosto.present) {
      map['precio_costo'] = Variable<double>(precioCosto.value);
    }
    if (unidad.present) {
      map['unidad'] = Variable<String>(unidad.value);
    }
    if (stockActual.present) {
      map['stock_actual'] = Variable<double>(stockActual.value);
    }
    if (stockMinimo.present) {
      map['stock_minimo'] = Variable<double>(stockMinimo.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<DateTime>(actualizadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductosTableCompanion(')
          ..write('id: $id, ')
          ..write('idNegocio: $idNegocio, ')
          ..write('nombre: $nombre, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('precioVenta: $precioVenta, ')
          ..write('precioCosto: $precioCosto, ')
          ..write('unidad: $unidad, ')
          ..write('stockActual: $stockActual, ')
          ..write('stockMinimo: $stockMinimo, ')
          ..write('activo: $activo, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VentasTableTable extends VentasTable
    with TableInfo<$VentasTableTable, VentasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VentasTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idNegocioMeta =
      const VerificationMeta('idNegocio');
  @override
  late final GeneratedColumn<String> idNegocio = GeneratedColumn<String>(
      'id_negocio', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clienteIdMeta =
      const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
      'cliente_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
      'total', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _metodoPagoMeta =
      const VerificationMeta('metodoPago');
  @override
  late final GeneratedColumn<String> metodoPago = GeneratedColumn<String>(
      'metodo_pago', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('efectivo'));
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
      'fecha', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _sincronizadoMeta =
      const VerificationMeta('sincronizado');
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
      'sincronizado', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("sincronizado" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, idNegocio, clienteId, total, metodoPago, fecha, sincronizado];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ventas_table';
  @override
  VerificationContext validateIntegrity(Insertable<VentasTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_negocio')) {
      context.handle(_idNegocioMeta,
          idNegocio.isAcceptableOrUnknown(data['id_negocio']!, _idNegocioMeta));
    } else if (isInserting) {
      context.missing(_idNegocioMeta);
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta,
          clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    }
    if (data.containsKey('total')) {
      context.handle(
          _totalMeta, total.isAcceptableOrUnknown(data['total']!, _totalMeta));
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('metodo_pago')) {
      context.handle(
          _metodoPagoMeta,
          metodoPago.isAcceptableOrUnknown(
              data['metodo_pago']!, _metodoPagoMeta));
    }
    if (data.containsKey('fecha')) {
      context.handle(
          _fechaMeta, fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta));
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
          _sincronizadoMeta,
          sincronizado.isAcceptableOrUnknown(
              data['sincronizado']!, _sincronizadoMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VentasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VentasTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      idNegocio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id_negocio'])!,
      clienteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_id']),
      total: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total'])!,
      metodoPago: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metodo_pago'])!,
      fecha: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fecha'])!,
      sincronizado: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sincronizado'])!,
    );
  }

  @override
  $VentasTableTable createAlias(String alias) {
    return $VentasTableTable(attachedDatabase, alias);
  }
}

class VentasTableData extends DataClass implements Insertable<VentasTableData> {
  final String id;
  final String idNegocio;
  final String? clienteId;
  final double total;
  final String metodoPago;
  final DateTime fecha;
  final bool sincronizado;
  const VentasTableData(
      {required this.id,
      required this.idNegocio,
      this.clienteId,
      required this.total,
      required this.metodoPago,
      required this.fecha,
      required this.sincronizado});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_negocio'] = Variable<String>(idNegocio);
    if (!nullToAbsent || clienteId != null) {
      map['cliente_id'] = Variable<String>(clienteId);
    }
    map['total'] = Variable<double>(total);
    map['metodo_pago'] = Variable<String>(metodoPago);
    map['fecha'] = Variable<DateTime>(fecha);
    map['sincronizado'] = Variable<bool>(sincronizado);
    return map;
  }

  VentasTableCompanion toCompanion(bool nullToAbsent) {
    return VentasTableCompanion(
      id: Value(id),
      idNegocio: Value(idNegocio),
      clienteId: clienteId == null && nullToAbsent
          ? const Value.absent()
          : Value(clienteId),
      total: Value(total),
      metodoPago: Value(metodoPago),
      fecha: Value(fecha),
      sincronizado: Value(sincronizado),
    );
  }

  factory VentasTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VentasTableData(
      id: serializer.fromJson<String>(json['id']),
      idNegocio: serializer.fromJson<String>(json['idNegocio']),
      clienteId: serializer.fromJson<String?>(json['clienteId']),
      total: serializer.fromJson<double>(json['total']),
      metodoPago: serializer.fromJson<String>(json['metodoPago']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idNegocio': serializer.toJson<String>(idNegocio),
      'clienteId': serializer.toJson<String?>(clienteId),
      'total': serializer.toJson<double>(total),
      'metodoPago': serializer.toJson<String>(metodoPago),
      'fecha': serializer.toJson<DateTime>(fecha),
      'sincronizado': serializer.toJson<bool>(sincronizado),
    };
  }

  VentasTableData copyWith(
          {String? id,
          String? idNegocio,
          Value<String?> clienteId = const Value.absent(),
          double? total,
          String? metodoPago,
          DateTime? fecha,
          bool? sincronizado}) =>
      VentasTableData(
        id: id ?? this.id,
        idNegocio: idNegocio ?? this.idNegocio,
        clienteId: clienteId.present ? clienteId.value : this.clienteId,
        total: total ?? this.total,
        metodoPago: metodoPago ?? this.metodoPago,
        fecha: fecha ?? this.fecha,
        sincronizado: sincronizado ?? this.sincronizado,
      );
  VentasTableData copyWithCompanion(VentasTableCompanion data) {
    return VentasTableData(
      id: data.id.present ? data.id.value : this.id,
      idNegocio: data.idNegocio.present ? data.idNegocio.value : this.idNegocio,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      total: data.total.present ? data.total.value : this.total,
      metodoPago:
          data.metodoPago.present ? data.metodoPago.value : this.metodoPago,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VentasTableData(')
          ..write('id: $id, ')
          ..write('idNegocio: $idNegocio, ')
          ..write('clienteId: $clienteId, ')
          ..write('total: $total, ')
          ..write('metodoPago: $metodoPago, ')
          ..write('fecha: $fecha, ')
          ..write('sincronizado: $sincronizado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, idNegocio, clienteId, total, metodoPago, fecha, sincronizado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VentasTableData &&
          other.id == this.id &&
          other.idNegocio == this.idNegocio &&
          other.clienteId == this.clienteId &&
          other.total == this.total &&
          other.metodoPago == this.metodoPago &&
          other.fecha == this.fecha &&
          other.sincronizado == this.sincronizado);
}

class VentasTableCompanion extends UpdateCompanion<VentasTableData> {
  final Value<String> id;
  final Value<String> idNegocio;
  final Value<String?> clienteId;
  final Value<double> total;
  final Value<String> metodoPago;
  final Value<DateTime> fecha;
  final Value<bool> sincronizado;
  final Value<int> rowid;
  const VentasTableCompanion({
    this.id = const Value.absent(),
    this.idNegocio = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.total = const Value.absent(),
    this.metodoPago = const Value.absent(),
    this.fecha = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VentasTableCompanion.insert({
    required String id,
    required String idNegocio,
    this.clienteId = const Value.absent(),
    required double total,
    this.metodoPago = const Value.absent(),
    required DateTime fecha,
    this.sincronizado = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        idNegocio = Value(idNegocio),
        total = Value(total),
        fecha = Value(fecha);
  static Insertable<VentasTableData> custom({
    Expression<String>? id,
    Expression<String>? idNegocio,
    Expression<String>? clienteId,
    Expression<double>? total,
    Expression<String>? metodoPago,
    Expression<DateTime>? fecha,
    Expression<bool>? sincronizado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idNegocio != null) 'id_negocio': idNegocio,
      if (clienteId != null) 'cliente_id': clienteId,
      if (total != null) 'total': total,
      if (metodoPago != null) 'metodo_pago': metodoPago,
      if (fecha != null) 'fecha': fecha,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VentasTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? idNegocio,
      Value<String?>? clienteId,
      Value<double>? total,
      Value<String>? metodoPago,
      Value<DateTime>? fecha,
      Value<bool>? sincronizado,
      Value<int>? rowid}) {
    return VentasTableCompanion(
      id: id ?? this.id,
      idNegocio: idNegocio ?? this.idNegocio,
      clienteId: clienteId ?? this.clienteId,
      total: total ?? this.total,
      metodoPago: metodoPago ?? this.metodoPago,
      fecha: fecha ?? this.fecha,
      sincronizado: sincronizado ?? this.sincronizado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idNegocio.present) {
      map['id_negocio'] = Variable<String>(idNegocio.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (metodoPago.present) {
      map['metodo_pago'] = Variable<String>(metodoPago.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VentasTableCompanion(')
          ..write('id: $id, ')
          ..write('idNegocio: $idNegocio, ')
          ..write('clienteId: $clienteId, ')
          ..write('total: $total, ')
          ..write('metodoPago: $metodoPago, ')
          ..write('fecha: $fecha, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VentaDetallesTableTable extends VentaDetallesTable
    with TableInfo<$VentaDetallesTableTable, VentaDetallesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VentaDetallesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ventaIdMeta =
      const VerificationMeta('ventaId');
  @override
  late final GeneratedColumn<String> ventaId = GeneratedColumn<String>(
      'venta_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _productoIdMeta =
      const VerificationMeta('productoId');
  @override
  late final GeneratedColumn<String> productoId = GeneratedColumn<String>(
      'producto_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cantidadMeta =
      const VerificationMeta('cantidad');
  @override
  late final GeneratedColumn<double> cantidad = GeneratedColumn<double>(
      'cantidad', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _precioUnitarioMeta =
      const VerificationMeta('precioUnitario');
  @override
  late final GeneratedColumn<double> precioUnitario = GeneratedColumn<double>(
      'precio_unitario', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _subtotalMeta =
      const VerificationMeta('subtotal');
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
      'subtotal', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, ventaId, productoId, cantidad, precioUnitario, subtotal];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'venta_detalles_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<VentaDetallesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('venta_id')) {
      context.handle(_ventaIdMeta,
          ventaId.isAcceptableOrUnknown(data['venta_id']!, _ventaIdMeta));
    } else if (isInserting) {
      context.missing(_ventaIdMeta);
    }
    if (data.containsKey('producto_id')) {
      context.handle(
          _productoIdMeta,
          productoId.isAcceptableOrUnknown(
              data['producto_id']!, _productoIdMeta));
    } else if (isInserting) {
      context.missing(_productoIdMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(_cantidadMeta,
          cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta));
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('precio_unitario')) {
      context.handle(
          _precioUnitarioMeta,
          precioUnitario.isAcceptableOrUnknown(
              data['precio_unitario']!, _precioUnitarioMeta));
    } else if (isInserting) {
      context.missing(_precioUnitarioMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(_subtotalMeta,
          subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta));
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VentaDetallesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VentaDetallesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ventaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}venta_id'])!,
      productoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}producto_id'])!,
      cantidad: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}cantidad'])!,
      precioUnitario: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}precio_unitario'])!,
      subtotal: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}subtotal'])!,
    );
  }

  @override
  $VentaDetallesTableTable createAlias(String alias) {
    return $VentaDetallesTableTable(attachedDatabase, alias);
  }
}

class VentaDetallesTableData extends DataClass
    implements Insertable<VentaDetallesTableData> {
  final String id;
  final String ventaId;
  final String productoId;
  final double cantidad;
  final double precioUnitario;
  final double subtotal;
  const VentaDetallesTableData(
      {required this.id,
      required this.ventaId,
      required this.productoId,
      required this.cantidad,
      required this.precioUnitario,
      required this.subtotal});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['venta_id'] = Variable<String>(ventaId);
    map['producto_id'] = Variable<String>(productoId);
    map['cantidad'] = Variable<double>(cantidad);
    map['precio_unitario'] = Variable<double>(precioUnitario);
    map['subtotal'] = Variable<double>(subtotal);
    return map;
  }

  VentaDetallesTableCompanion toCompanion(bool nullToAbsent) {
    return VentaDetallesTableCompanion(
      id: Value(id),
      ventaId: Value(ventaId),
      productoId: Value(productoId),
      cantidad: Value(cantidad),
      precioUnitario: Value(precioUnitario),
      subtotal: Value(subtotal),
    );
  }

  factory VentaDetallesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VentaDetallesTableData(
      id: serializer.fromJson<String>(json['id']),
      ventaId: serializer.fromJson<String>(json['ventaId']),
      productoId: serializer.fromJson<String>(json['productoId']),
      cantidad: serializer.fromJson<double>(json['cantidad']),
      precioUnitario: serializer.fromJson<double>(json['precioUnitario']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ventaId': serializer.toJson<String>(ventaId),
      'productoId': serializer.toJson<String>(productoId),
      'cantidad': serializer.toJson<double>(cantidad),
      'precioUnitario': serializer.toJson<double>(precioUnitario),
      'subtotal': serializer.toJson<double>(subtotal),
    };
  }

  VentaDetallesTableData copyWith(
          {String? id,
          String? ventaId,
          String? productoId,
          double? cantidad,
          double? precioUnitario,
          double? subtotal}) =>
      VentaDetallesTableData(
        id: id ?? this.id,
        ventaId: ventaId ?? this.ventaId,
        productoId: productoId ?? this.productoId,
        cantidad: cantidad ?? this.cantidad,
        precioUnitario: precioUnitario ?? this.precioUnitario,
        subtotal: subtotal ?? this.subtotal,
      );
  VentaDetallesTableData copyWithCompanion(VentaDetallesTableCompanion data) {
    return VentaDetallesTableData(
      id: data.id.present ? data.id.value : this.id,
      ventaId: data.ventaId.present ? data.ventaId.value : this.ventaId,
      productoId:
          data.productoId.present ? data.productoId.value : this.productoId,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      precioUnitario: data.precioUnitario.present
          ? data.precioUnitario.value
          : this.precioUnitario,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VentaDetallesTableData(')
          ..write('id: $id, ')
          ..write('ventaId: $ventaId, ')
          ..write('productoId: $productoId, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('subtotal: $subtotal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, ventaId, productoId, cantidad, precioUnitario, subtotal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VentaDetallesTableData &&
          other.id == this.id &&
          other.ventaId == this.ventaId &&
          other.productoId == this.productoId &&
          other.cantidad == this.cantidad &&
          other.precioUnitario == this.precioUnitario &&
          other.subtotal == this.subtotal);
}

class VentaDetallesTableCompanion
    extends UpdateCompanion<VentaDetallesTableData> {
  final Value<String> id;
  final Value<String> ventaId;
  final Value<String> productoId;
  final Value<double> cantidad;
  final Value<double> precioUnitario;
  final Value<double> subtotal;
  final Value<int> rowid;
  const VentaDetallesTableCompanion({
    this.id = const Value.absent(),
    this.ventaId = const Value.absent(),
    this.productoId = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.precioUnitario = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VentaDetallesTableCompanion.insert({
    required String id,
    required String ventaId,
    required String productoId,
    required double cantidad,
    required double precioUnitario,
    required double subtotal,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        ventaId = Value(ventaId),
        productoId = Value(productoId),
        cantidad = Value(cantidad),
        precioUnitario = Value(precioUnitario),
        subtotal = Value(subtotal);
  static Insertable<VentaDetallesTableData> custom({
    Expression<String>? id,
    Expression<String>? ventaId,
    Expression<String>? productoId,
    Expression<double>? cantidad,
    Expression<double>? precioUnitario,
    Expression<double>? subtotal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ventaId != null) 'venta_id': ventaId,
      if (productoId != null) 'producto_id': productoId,
      if (cantidad != null) 'cantidad': cantidad,
      if (precioUnitario != null) 'precio_unitario': precioUnitario,
      if (subtotal != null) 'subtotal': subtotal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VentaDetallesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? ventaId,
      Value<String>? productoId,
      Value<double>? cantidad,
      Value<double>? precioUnitario,
      Value<double>? subtotal,
      Value<int>? rowid}) {
    return VentaDetallesTableCompanion(
      id: id ?? this.id,
      ventaId: ventaId ?? this.ventaId,
      productoId: productoId ?? this.productoId,
      cantidad: cantidad ?? this.cantidad,
      precioUnitario: precioUnitario ?? this.precioUnitario,
      subtotal: subtotal ?? this.subtotal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ventaId.present) {
      map['venta_id'] = Variable<String>(ventaId.value);
    }
    if (productoId.present) {
      map['producto_id'] = Variable<String>(productoId.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<double>(cantidad.value);
    }
    if (precioUnitario.present) {
      map['precio_unitario'] = Variable<double>(precioUnitario.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VentaDetallesTableCompanion(')
          ..write('id: $id, ')
          ..write('ventaId: $ventaId, ')
          ..write('productoId: $productoId, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('subtotal: $subtotal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductosTableTable productosTable = $ProductosTableTable(this);
  late final $VentasTableTable ventasTable = $VentasTableTable(this);
  late final $VentaDetallesTableTable ventaDetallesTable =
      $VentaDetallesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [productosTable, ventasTable, ventaDetallesTable];
}

typedef $$ProductosTableTableCreateCompanionBuilder = ProductosTableCompanion
    Function({
  required String id,
  required String idNegocio,
  required String nombre,
  Value<String?> categoriaId,
  required double precioVenta,
  Value<double> precioCosto,
  Value<String> unidad,
  Value<double> stockActual,
  Value<double> stockMinimo,
  Value<bool> activo,
  Value<bool> sincronizado,
  Value<DateTime> actualizadoEn,
  Value<int> rowid,
});
typedef $$ProductosTableTableUpdateCompanionBuilder = ProductosTableCompanion
    Function({
  Value<String> id,
  Value<String> idNegocio,
  Value<String> nombre,
  Value<String?> categoriaId,
  Value<double> precioVenta,
  Value<double> precioCosto,
  Value<String> unidad,
  Value<double> stockActual,
  Value<double> stockMinimo,
  Value<bool> activo,
  Value<bool> sincronizado,
  Value<DateTime> actualizadoEn,
  Value<int> rowid,
});

class $$ProductosTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idNegocio => $composableBuilder(
      column: $table.idNegocio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoriaId => $composableBuilder(
      column: $table.categoriaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precioVenta => $composableBuilder(
      column: $table.precioVenta, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precioCosto => $composableBuilder(
      column: $table.precioCosto, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unidad => $composableBuilder(
      column: $table.unidad, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stockActual => $composableBuilder(
      column: $table.stockActual, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stockMinimo => $composableBuilder(
      column: $table.stockMinimo, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get activo => $composableBuilder(
      column: $table.activo, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));
}

class $$ProductosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idNegocio => $composableBuilder(
      column: $table.idNegocio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoriaId => $composableBuilder(
      column: $table.categoriaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precioVenta => $composableBuilder(
      column: $table.precioVenta, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precioCosto => $composableBuilder(
      column: $table.precioCosto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unidad => $composableBuilder(
      column: $table.unidad, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stockActual => $composableBuilder(
      column: $table.stockActual, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stockMinimo => $composableBuilder(
      column: $table.stockMinimo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get activo => $composableBuilder(
      column: $table.activo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));
}

class $$ProductosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idNegocio =>
      $composableBuilder(column: $table.idNegocio, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get categoriaId => $composableBuilder(
      column: $table.categoriaId, builder: (column) => column);

  GeneratedColumn<double> get precioVenta => $composableBuilder(
      column: $table.precioVenta, builder: (column) => column);

  GeneratedColumn<double> get precioCosto => $composableBuilder(
      column: $table.precioCosto, builder: (column) => column);

  GeneratedColumn<String> get unidad =>
      $composableBuilder(column: $table.unidad, builder: (column) => column);

  GeneratedColumn<double> get stockActual => $composableBuilder(
      column: $table.stockActual, builder: (column) => column);

  GeneratedColumn<double> get stockMinimo => $composableBuilder(
      column: $table.stockMinimo, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => column);

  GeneratedColumn<DateTime> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);
}

class $$ProductosTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProductosTableTable,
    ProductosTableData,
    $$ProductosTableTableFilterComposer,
    $$ProductosTableTableOrderingComposer,
    $$ProductosTableTableAnnotationComposer,
    $$ProductosTableTableCreateCompanionBuilder,
    $$ProductosTableTableUpdateCompanionBuilder,
    (
      ProductosTableData,
      BaseReferences<_$AppDatabase, $ProductosTableTable, ProductosTableData>
    ),
    ProductosTableData,
    PrefetchHooks Function()> {
  $$ProductosTableTableTableManager(
      _$AppDatabase db, $ProductosTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> idNegocio = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String?> categoriaId = const Value.absent(),
            Value<double> precioVenta = const Value.absent(),
            Value<double> precioCosto = const Value.absent(),
            Value<String> unidad = const Value.absent(),
            Value<double> stockActual = const Value.absent(),
            Value<double> stockMinimo = const Value.absent(),
            Value<bool> activo = const Value.absent(),
            Value<bool> sincronizado = const Value.absent(),
            Value<DateTime> actualizadoEn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProductosTableCompanion(
            id: id,
            idNegocio: idNegocio,
            nombre: nombre,
            categoriaId: categoriaId,
            precioVenta: precioVenta,
            precioCosto: precioCosto,
            unidad: unidad,
            stockActual: stockActual,
            stockMinimo: stockMinimo,
            activo: activo,
            sincronizado: sincronizado,
            actualizadoEn: actualizadoEn,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String idNegocio,
            required String nombre,
            Value<String?> categoriaId = const Value.absent(),
            required double precioVenta,
            Value<double> precioCosto = const Value.absent(),
            Value<String> unidad = const Value.absent(),
            Value<double> stockActual = const Value.absent(),
            Value<double> stockMinimo = const Value.absent(),
            Value<bool> activo = const Value.absent(),
            Value<bool> sincronizado = const Value.absent(),
            Value<DateTime> actualizadoEn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProductosTableCompanion.insert(
            id: id,
            idNegocio: idNegocio,
            nombre: nombre,
            categoriaId: categoriaId,
            precioVenta: precioVenta,
            precioCosto: precioCosto,
            unidad: unidad,
            stockActual: stockActual,
            stockMinimo: stockMinimo,
            activo: activo,
            sincronizado: sincronizado,
            actualizadoEn: actualizadoEn,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProductosTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProductosTableTable,
    ProductosTableData,
    $$ProductosTableTableFilterComposer,
    $$ProductosTableTableOrderingComposer,
    $$ProductosTableTableAnnotationComposer,
    $$ProductosTableTableCreateCompanionBuilder,
    $$ProductosTableTableUpdateCompanionBuilder,
    (
      ProductosTableData,
      BaseReferences<_$AppDatabase, $ProductosTableTable, ProductosTableData>
    ),
    ProductosTableData,
    PrefetchHooks Function()>;
typedef $$VentasTableTableCreateCompanionBuilder = VentasTableCompanion
    Function({
  required String id,
  required String idNegocio,
  Value<String?> clienteId,
  required double total,
  Value<String> metodoPago,
  required DateTime fecha,
  Value<bool> sincronizado,
  Value<int> rowid,
});
typedef $$VentasTableTableUpdateCompanionBuilder = VentasTableCompanion
    Function({
  Value<String> id,
  Value<String> idNegocio,
  Value<String?> clienteId,
  Value<double> total,
  Value<String> metodoPago,
  Value<DateTime> fecha,
  Value<bool> sincronizado,
  Value<int> rowid,
});

class $$VentasTableTableFilterComposer
    extends Composer<_$AppDatabase, $VentasTableTable> {
  $$VentasTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idNegocio => $composableBuilder(
      column: $table.idNegocio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clienteId => $composableBuilder(
      column: $table.clienteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metodoPago => $composableBuilder(
      column: $table.metodoPago, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => ColumnFilters(column));
}

class $$VentasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VentasTableTable> {
  $$VentasTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idNegocio => $composableBuilder(
      column: $table.idNegocio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clienteId => $composableBuilder(
      column: $table.clienteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metodoPago => $composableBuilder(
      column: $table.metodoPago, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado,
      builder: (column) => ColumnOrderings(column));
}

class $$VentasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VentasTableTable> {
  $$VentasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idNegocio =>
      $composableBuilder(column: $table.idNegocio, builder: (column) => column);

  GeneratedColumn<String> get clienteId =>
      $composableBuilder(column: $table.clienteId, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get metodoPago => $composableBuilder(
      column: $table.metodoPago, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
      column: $table.sincronizado, builder: (column) => column);
}

class $$VentasTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VentasTableTable,
    VentasTableData,
    $$VentasTableTableFilterComposer,
    $$VentasTableTableOrderingComposer,
    $$VentasTableTableAnnotationComposer,
    $$VentasTableTableCreateCompanionBuilder,
    $$VentasTableTableUpdateCompanionBuilder,
    (
      VentasTableData,
      BaseReferences<_$AppDatabase, $VentasTableTable, VentasTableData>
    ),
    VentasTableData,
    PrefetchHooks Function()> {
  $$VentasTableTableTableManager(_$AppDatabase db, $VentasTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VentasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VentasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VentasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> idNegocio = const Value.absent(),
            Value<String?> clienteId = const Value.absent(),
            Value<double> total = const Value.absent(),
            Value<String> metodoPago = const Value.absent(),
            Value<DateTime> fecha = const Value.absent(),
            Value<bool> sincronizado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VentasTableCompanion(
            id: id,
            idNegocio: idNegocio,
            clienteId: clienteId,
            total: total,
            metodoPago: metodoPago,
            fecha: fecha,
            sincronizado: sincronizado,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String idNegocio,
            Value<String?> clienteId = const Value.absent(),
            required double total,
            Value<String> metodoPago = const Value.absent(),
            required DateTime fecha,
            Value<bool> sincronizado = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VentasTableCompanion.insert(
            id: id,
            idNegocio: idNegocio,
            clienteId: clienteId,
            total: total,
            metodoPago: metodoPago,
            fecha: fecha,
            sincronizado: sincronizado,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$VentasTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VentasTableTable,
    VentasTableData,
    $$VentasTableTableFilterComposer,
    $$VentasTableTableOrderingComposer,
    $$VentasTableTableAnnotationComposer,
    $$VentasTableTableCreateCompanionBuilder,
    $$VentasTableTableUpdateCompanionBuilder,
    (
      VentasTableData,
      BaseReferences<_$AppDatabase, $VentasTableTable, VentasTableData>
    ),
    VentasTableData,
    PrefetchHooks Function()>;
typedef $$VentaDetallesTableTableCreateCompanionBuilder
    = VentaDetallesTableCompanion Function({
  required String id,
  required String ventaId,
  required String productoId,
  required double cantidad,
  required double precioUnitario,
  required double subtotal,
  Value<int> rowid,
});
typedef $$VentaDetallesTableTableUpdateCompanionBuilder
    = VentaDetallesTableCompanion Function({
  Value<String> id,
  Value<String> ventaId,
  Value<String> productoId,
  Value<double> cantidad,
  Value<double> precioUnitario,
  Value<double> subtotal,
  Value<int> rowid,
});

class $$VentaDetallesTableTableFilterComposer
    extends Composer<_$AppDatabase, $VentaDetallesTableTable> {
  $$VentaDetallesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ventaId => $composableBuilder(
      column: $table.ventaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productoId => $composableBuilder(
      column: $table.productoId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get cantidad => $composableBuilder(
      column: $table.cantidad, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precioUnitario => $composableBuilder(
      column: $table.precioUnitario,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get subtotal => $composableBuilder(
      column: $table.subtotal, builder: (column) => ColumnFilters(column));
}

class $$VentaDetallesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VentaDetallesTableTable> {
  $$VentaDetallesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ventaId => $composableBuilder(
      column: $table.ventaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productoId => $composableBuilder(
      column: $table.productoId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get cantidad => $composableBuilder(
      column: $table.cantidad, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precioUnitario => $composableBuilder(
      column: $table.precioUnitario,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get subtotal => $composableBuilder(
      column: $table.subtotal, builder: (column) => ColumnOrderings(column));
}

class $$VentaDetallesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VentaDetallesTableTable> {
  $$VentaDetallesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ventaId =>
      $composableBuilder(column: $table.ventaId, builder: (column) => column);

  GeneratedColumn<String> get productoId => $composableBuilder(
      column: $table.productoId, builder: (column) => column);

  GeneratedColumn<double> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<double> get precioUnitario => $composableBuilder(
      column: $table.precioUnitario, builder: (column) => column);

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);
}

class $$VentaDetallesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VentaDetallesTableTable,
    VentaDetallesTableData,
    $$VentaDetallesTableTableFilterComposer,
    $$VentaDetallesTableTableOrderingComposer,
    $$VentaDetallesTableTableAnnotationComposer,
    $$VentaDetallesTableTableCreateCompanionBuilder,
    $$VentaDetallesTableTableUpdateCompanionBuilder,
    (
      VentaDetallesTableData,
      BaseReferences<_$AppDatabase, $VentaDetallesTableTable,
          VentaDetallesTableData>
    ),
    VentaDetallesTableData,
    PrefetchHooks Function()> {
  $$VentaDetallesTableTableTableManager(
      _$AppDatabase db, $VentaDetallesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VentaDetallesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VentaDetallesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VentaDetallesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> ventaId = const Value.absent(),
            Value<String> productoId = const Value.absent(),
            Value<double> cantidad = const Value.absent(),
            Value<double> precioUnitario = const Value.absent(),
            Value<double> subtotal = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VentaDetallesTableCompanion(
            id: id,
            ventaId: ventaId,
            productoId: productoId,
            cantidad: cantidad,
            precioUnitario: precioUnitario,
            subtotal: subtotal,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String ventaId,
            required String productoId,
            required double cantidad,
            required double precioUnitario,
            required double subtotal,
            Value<int> rowid = const Value.absent(),
          }) =>
              VentaDetallesTableCompanion.insert(
            id: id,
            ventaId: ventaId,
            productoId: productoId,
            cantidad: cantidad,
            precioUnitario: precioUnitario,
            subtotal: subtotal,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$VentaDetallesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VentaDetallesTableTable,
    VentaDetallesTableData,
    $$VentaDetallesTableTableFilterComposer,
    $$VentaDetallesTableTableOrderingComposer,
    $$VentaDetallesTableTableAnnotationComposer,
    $$VentaDetallesTableTableCreateCompanionBuilder,
    $$VentaDetallesTableTableUpdateCompanionBuilder,
    (
      VentaDetallesTableData,
      BaseReferences<_$AppDatabase, $VentaDetallesTableTable,
          VentaDetallesTableData>
    ),
    VentaDetallesTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductosTableTableTableManager get productosTable =>
      $$ProductosTableTableTableManager(_db, _db.productosTable);
  $$VentasTableTableTableManager get ventasTable =>
      $$VentasTableTableTableManager(_db, _db.ventasTable);
  $$VentaDetallesTableTableTableManager get ventaDetallesTable =>
      $$VentaDetallesTableTableTableManager(_db, _db.ventaDetallesTable);
}
