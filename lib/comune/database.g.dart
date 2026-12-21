// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SchedeTable extends Schede with TableInfo<$SchedeTable, RigaScheda> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> dataInizio =
      GeneratedColumn<String>('data_inizio', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($SchedeTable.$converterdataInizio);
  static const VerificationMeta _durataSettimaneMeta =
      const VerificationMeta('durataSettimane');
  @override
  late final GeneratedColumn<int> durataSettimane = GeneratedColumn<int>(
      'durata_settimane', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> inizioScarico =
      GeneratedColumn<String>('inizio_scarico', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<DateTime?>($SchedeTable.$converterinizioScaricon);
  static const VerificationMeta _scaricoRifiutatoMeta =
      const VerificationMeta('scaricoRifiutato');
  @override
  late final GeneratedColumn<bool> scaricoRifiutato = GeneratedColumn<bool>(
      'scarico_rifiutato', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("scarico_rifiutato" IN (0, 1))'));
  static const VerificationMeta _muscoloScaricoMeta =
      const VerificationMeta('muscoloScarico');
  @override
  late final GeneratedColumn<String> muscoloScarico = GeneratedColumn<String>(
      'muscolo_scarico', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> giorniDal =
      GeneratedColumn<String>('giorni_dal', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<DateTime?>($SchedeTable.$convertergiorniDaln);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
      recuperoRifiutato = GeneratedColumn<String>(
              'recupero_rifiutato', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<DateTime?>($SchedeTable.$converterrecuperoRifiutaton);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> cambioData =
      GeneratedColumn<String>('cambio_data', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<DateTime?>($SchedeTable.$convertercambioDatan);
  static const VerificationMeta _cambioMeta = const VerificationMeta('cambio');
  @override
  late final GeneratedColumn<String> cambio = GeneratedColumn<String>(
      'cambio', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dataInizio,
        durataSettimane,
        inizioScarico,
        scaricoRifiutato,
        muscoloScarico,
        giorniDal,
        recuperoRifiutato,
        cambioData,
        cambio
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schede';
  @override
  VerificationContext validateIntegrity(Insertable<RigaScheda> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('durata_settimane')) {
      context.handle(
          _durataSettimaneMeta,
          durataSettimane.isAcceptableOrUnknown(
              data['durata_settimane']!, _durataSettimaneMeta));
    } else if (isInserting) {
      context.missing(_durataSettimaneMeta);
    }
    if (data.containsKey('scarico_rifiutato')) {
      context.handle(
          _scaricoRifiutatoMeta,
          scaricoRifiutato.isAcceptableOrUnknown(
              data['scarico_rifiutato']!, _scaricoRifiutatoMeta));
    } else if (isInserting) {
      context.missing(_scaricoRifiutatoMeta);
    }
    if (data.containsKey('muscolo_scarico')) {
      context.handle(
          _muscoloScaricoMeta,
          muscoloScarico.isAcceptableOrUnknown(
              data['muscolo_scarico']!, _muscoloScaricoMeta));
    }
    if (data.containsKey('cambio')) {
      context.handle(_cambioMeta,
          cambio.isAcceptableOrUnknown(data['cambio']!, _cambioMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaScheda map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaScheda(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dataInizio: $SchedeTable.$converterdataInizio.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_inizio'])!),
      durataSettimane: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}durata_settimane'])!,
      inizioScarico: $SchedeTable.$converterinizioScaricon.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}inizio_scarico'])),
      scaricoRifiutato: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}scarico_rifiutato'])!,
      muscoloScarico: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}muscolo_scarico']),
      giorniDal: $SchedeTable.$convertergiorniDaln.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}giorni_dal'])),
      recuperoRifiutato: $SchedeTable.$converterrecuperoRifiutaton.fromSql(
          attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}recupero_rifiutato'])),
      cambioData: $SchedeTable.$convertercambioDatan.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cambio_data'])),
      cambio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cambio']),
    );
  }

  @override
  $SchedeTable createAlias(String alias) {
    return $SchedeTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdataInizio = const DataIso();
  static TypeConverter<DateTime, String> $converterinizioScarico =
      const DataIso();
  static TypeConverter<DateTime?, String?> $converterinizioScaricon =
      NullAwareTypeConverter.wrap($converterinizioScarico);
  static TypeConverter<DateTime, String> $convertergiorniDal = const DataIso();
  static TypeConverter<DateTime?, String?> $convertergiorniDaln =
      NullAwareTypeConverter.wrap($convertergiorniDal);
  static TypeConverter<DateTime, String> $converterrecuperoRifiutato =
      const DataIso();
  static TypeConverter<DateTime?, String?> $converterrecuperoRifiutaton =
      NullAwareTypeConverter.wrap($converterrecuperoRifiutato);
  static TypeConverter<DateTime, String> $convertercambioData = const DataIso();
  static TypeConverter<DateTime?, String?> $convertercambioDatan =
      NullAwareTypeConverter.wrap($convertercambioData);
}

class RigaScheda extends DataClass implements Insertable<RigaScheda> {
  final int id;
  final DateTime dataInizio;
  final int durataSettimane;
  final DateTime? inizioScarico;
  final bool scaricoRifiutato;
  final String? muscoloScarico;
  final DateTime? giorniDal;
  final DateTime? recuperoRifiutato;
  final DateTime? cambioData;
  final String? cambio;
  const RigaScheda(
      {required this.id,
      required this.dataInizio,
      required this.durataSettimane,
      this.inizioScarico,
      required this.scaricoRifiutato,
      this.muscoloScarico,
      this.giorniDal,
      this.recuperoRifiutato,
      this.cambioData,
      this.cambio});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['data_inizio'] =
          Variable<String>($SchedeTable.$converterdataInizio.toSql(dataInizio));
    }
    map['durata_settimane'] = Variable<int>(durataSettimane);
    if (!nullToAbsent || inizioScarico != null) {
      map['inizio_scarico'] = Variable<String>(
          $SchedeTable.$converterinizioScaricon.toSql(inizioScarico));
    }
    map['scarico_rifiutato'] = Variable<bool>(scaricoRifiutato);
    if (!nullToAbsent || muscoloScarico != null) {
      map['muscolo_scarico'] = Variable<String>(muscoloScarico);
    }
    if (!nullToAbsent || giorniDal != null) {
      map['giorni_dal'] =
          Variable<String>($SchedeTable.$convertergiorniDaln.toSql(giorniDal));
    }
    if (!nullToAbsent || recuperoRifiutato != null) {
      map['recupero_rifiutato'] = Variable<String>(
          $SchedeTable.$converterrecuperoRifiutaton.toSql(recuperoRifiutato));
    }
    if (!nullToAbsent || cambioData != null) {
      map['cambio_data'] = Variable<String>(
          $SchedeTable.$convertercambioDatan.toSql(cambioData));
    }
    if (!nullToAbsent || cambio != null) {
      map['cambio'] = Variable<String>(cambio);
    }
    return map;
  }

  SchedeCompanion toCompanion(bool nullToAbsent) {
    return SchedeCompanion(
      id: Value(id),
      dataInizio: Value(dataInizio),
      durataSettimane: Value(durataSettimane),
      inizioScarico: inizioScarico == null && nullToAbsent
          ? const Value.absent()
          : Value(inizioScarico),
      scaricoRifiutato: Value(scaricoRifiutato),
      muscoloScarico: muscoloScarico == null && nullToAbsent
          ? const Value.absent()
          : Value(muscoloScarico),
      giorniDal: giorniDal == null && nullToAbsent
          ? const Value.absent()
          : Value(giorniDal),
      recuperoRifiutato: recuperoRifiutato == null && nullToAbsent
          ? const Value.absent()
          : Value(recuperoRifiutato),
      cambioData: cambioData == null && nullToAbsent
          ? const Value.absent()
          : Value(cambioData),
      cambio:
          cambio == null && nullToAbsent ? const Value.absent() : Value(cambio),
    );
  }

  factory RigaScheda.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaScheda(
      id: serializer.fromJson<int>(json['id']),
      dataInizio: serializer.fromJson<DateTime>(json['dataInizio']),
      durataSettimane: serializer.fromJson<int>(json['durataSettimane']),
      inizioScarico: serializer.fromJson<DateTime?>(json['inizioScarico']),
      scaricoRifiutato: serializer.fromJson<bool>(json['scaricoRifiutato']),
      muscoloScarico: serializer.fromJson<String?>(json['muscoloScarico']),
      giorniDal: serializer.fromJson<DateTime?>(json['giorniDal']),
      recuperoRifiutato:
          serializer.fromJson<DateTime?>(json['recuperoRifiutato']),
      cambioData: serializer.fromJson<DateTime?>(json['cambioData']),
      cambio: serializer.fromJson<String?>(json['cambio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dataInizio': serializer.toJson<DateTime>(dataInizio),
      'durataSettimane': serializer.toJson<int>(durataSettimane),
      'inizioScarico': serializer.toJson<DateTime?>(inizioScarico),
      'scaricoRifiutato': serializer.toJson<bool>(scaricoRifiutato),
      'muscoloScarico': serializer.toJson<String?>(muscoloScarico),
      'giorniDal': serializer.toJson<DateTime?>(giorniDal),
      'recuperoRifiutato': serializer.toJson<DateTime?>(recuperoRifiutato),
      'cambioData': serializer.toJson<DateTime?>(cambioData),
      'cambio': serializer.toJson<String?>(cambio),
    };
  }

  RigaScheda copyWith(
          {int? id,
          DateTime? dataInizio,
          int? durataSettimane,
          Value<DateTime?> inizioScarico = const Value.absent(),
          bool? scaricoRifiutato,
          Value<String?> muscoloScarico = const Value.absent(),
          Value<DateTime?> giorniDal = const Value.absent(),
          Value<DateTime?> recuperoRifiutato = const Value.absent(),
          Value<DateTime?> cambioData = const Value.absent(),
          Value<String?> cambio = const Value.absent()}) =>
      RigaScheda(
        id: id ?? this.id,
        dataInizio: dataInizio ?? this.dataInizio,
        durataSettimane: durataSettimane ?? this.durataSettimane,
        inizioScarico:
            inizioScarico.present ? inizioScarico.value : this.inizioScarico,
        scaricoRifiutato: scaricoRifiutato ?? this.scaricoRifiutato,
        muscoloScarico:
            muscoloScarico.present ? muscoloScarico.value : this.muscoloScarico,
        giorniDal: giorniDal.present ? giorniDal.value : this.giorniDal,
        recuperoRifiutato: recuperoRifiutato.present
            ? recuperoRifiutato.value
            : this.recuperoRifiutato,
        cambioData: cambioData.present ? cambioData.value : this.cambioData,
        cambio: cambio.present ? cambio.value : this.cambio,
      );
  RigaScheda copyWithCompanion(SchedeCompanion data) {
    return RigaScheda(
      id: data.id.present ? data.id.value : this.id,
      dataInizio:
          data.dataInizio.present ? data.dataInizio.value : this.dataInizio,
      durataSettimane: data.durataSettimane.present
          ? data.durataSettimane.value
          : this.durataSettimane,
      inizioScarico: data.inizioScarico.present
          ? data.inizioScarico.value
          : this.inizioScarico,
      scaricoRifiutato: data.scaricoRifiutato.present
          ? data.scaricoRifiutato.value
          : this.scaricoRifiutato,
      muscoloScarico: data.muscoloScarico.present
          ? data.muscoloScarico.value
          : this.muscoloScarico,
      giorniDal: data.giorniDal.present ? data.giorniDal.value : this.giorniDal,
      recuperoRifiutato: data.recuperoRifiutato.present
          ? data.recuperoRifiutato.value
          : this.recuperoRifiutato,
      cambioData:
          data.cambioData.present ? data.cambioData.value : this.cambioData,
      cambio: data.cambio.present ? data.cambio.value : this.cambio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaScheda(')
          ..write('id: $id, ')
          ..write('dataInizio: $dataInizio, ')
          ..write('durataSettimane: $durataSettimane, ')
          ..write('inizioScarico: $inizioScarico, ')
          ..write('scaricoRifiutato: $scaricoRifiutato, ')
          ..write('muscoloScarico: $muscoloScarico, ')
          ..write('giorniDal: $giorniDal, ')
          ..write('recuperoRifiutato: $recuperoRifiutato, ')
          ..write('cambioData: $cambioData, ')
          ..write('cambio: $cambio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dataInizio,
      durataSettimane,
      inizioScarico,
      scaricoRifiutato,
      muscoloScarico,
      giorniDal,
      recuperoRifiutato,
      cambioData,
      cambio);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaScheda &&
          other.id == this.id &&
          other.dataInizio == this.dataInizio &&
          other.durataSettimane == this.durataSettimane &&
          other.inizioScarico == this.inizioScarico &&
          other.scaricoRifiutato == this.scaricoRifiutato &&
          other.muscoloScarico == this.muscoloScarico &&
          other.giorniDal == this.giorniDal &&
          other.recuperoRifiutato == this.recuperoRifiutato &&
          other.cambioData == this.cambioData &&
          other.cambio == this.cambio);
}

class SchedeCompanion extends UpdateCompanion<RigaScheda> {
  final Value<int> id;
  final Value<DateTime> dataInizio;
  final Value<int> durataSettimane;
  final Value<DateTime?> inizioScarico;
  final Value<bool> scaricoRifiutato;
  final Value<String?> muscoloScarico;
  final Value<DateTime?> giorniDal;
  final Value<DateTime?> recuperoRifiutato;
  final Value<DateTime?> cambioData;
  final Value<String?> cambio;
  const SchedeCompanion({
    this.id = const Value.absent(),
    this.dataInizio = const Value.absent(),
    this.durataSettimane = const Value.absent(),
    this.inizioScarico = const Value.absent(),
    this.scaricoRifiutato = const Value.absent(),
    this.muscoloScarico = const Value.absent(),
    this.giorniDal = const Value.absent(),
    this.recuperoRifiutato = const Value.absent(),
    this.cambioData = const Value.absent(),
    this.cambio = const Value.absent(),
  });
  SchedeCompanion.insert({
    this.id = const Value.absent(),
    required DateTime dataInizio,
    required int durataSettimane,
    this.inizioScarico = const Value.absent(),
    required bool scaricoRifiutato,
    this.muscoloScarico = const Value.absent(),
    this.giorniDal = const Value.absent(),
    this.recuperoRifiutato = const Value.absent(),
    this.cambioData = const Value.absent(),
    this.cambio = const Value.absent(),
  })  : dataInizio = Value(dataInizio),
        durataSettimane = Value(durataSettimane),
        scaricoRifiutato = Value(scaricoRifiutato);
  static Insertable<RigaScheda> custom({
    Expression<int>? id,
    Expression<String>? dataInizio,
    Expression<int>? durataSettimane,
    Expression<String>? inizioScarico,
    Expression<bool>? scaricoRifiutato,
    Expression<String>? muscoloScarico,
    Expression<String>? giorniDal,
    Expression<String>? recuperoRifiutato,
    Expression<String>? cambioData,
    Expression<String>? cambio,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dataInizio != null) 'data_inizio': dataInizio,
      if (durataSettimane != null) 'durata_settimane': durataSettimane,
      if (inizioScarico != null) 'inizio_scarico': inizioScarico,
      if (scaricoRifiutato != null) 'scarico_rifiutato': scaricoRifiutato,
      if (muscoloScarico != null) 'muscolo_scarico': muscoloScarico,
      if (giorniDal != null) 'giorni_dal': giorniDal,
      if (recuperoRifiutato != null) 'recupero_rifiutato': recuperoRifiutato,
      if (cambioData != null) 'cambio_data': cambioData,
      if (cambio != null) 'cambio': cambio,
    });
  }

  SchedeCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? dataInizio,
      Value<int>? durataSettimane,
      Value<DateTime?>? inizioScarico,
      Value<bool>? scaricoRifiutato,
      Value<String?>? muscoloScarico,
      Value<DateTime?>? giorniDal,
      Value<DateTime?>? recuperoRifiutato,
      Value<DateTime?>? cambioData,
      Value<String?>? cambio}) {
    return SchedeCompanion(
      id: id ?? this.id,
      dataInizio: dataInizio ?? this.dataInizio,
      durataSettimane: durataSettimane ?? this.durataSettimane,
      inizioScarico: inizioScarico ?? this.inizioScarico,
      scaricoRifiutato: scaricoRifiutato ?? this.scaricoRifiutato,
      muscoloScarico: muscoloScarico ?? this.muscoloScarico,
      giorniDal: giorniDal ?? this.giorniDal,
      recuperoRifiutato: recuperoRifiutato ?? this.recuperoRifiutato,
      cambioData: cambioData ?? this.cambioData,
      cambio: cambio ?? this.cambio,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dataInizio.present) {
      map['data_inizio'] = Variable<String>(
          $SchedeTable.$converterdataInizio.toSql(dataInizio.value));
    }
    if (durataSettimane.present) {
      map['durata_settimane'] = Variable<int>(durataSettimane.value);
    }
    if (inizioScarico.present) {
      map['inizio_scarico'] = Variable<String>(
          $SchedeTable.$converterinizioScaricon.toSql(inizioScarico.value));
    }
    if (scaricoRifiutato.present) {
      map['scarico_rifiutato'] = Variable<bool>(scaricoRifiutato.value);
    }
    if (muscoloScarico.present) {
      map['muscolo_scarico'] = Variable<String>(muscoloScarico.value);
    }
    if (giorniDal.present) {
      map['giorni_dal'] = Variable<String>(
          $SchedeTable.$convertergiorniDaln.toSql(giorniDal.value));
    }
    if (recuperoRifiutato.present) {
      map['recupero_rifiutato'] = Variable<String>($SchedeTable
          .$converterrecuperoRifiutaton
          .toSql(recuperoRifiutato.value));
    }
    if (cambioData.present) {
      map['cambio_data'] = Variable<String>(
          $SchedeTable.$convertercambioDatan.toSql(cambioData.value));
    }
    if (cambio.present) {
      map['cambio'] = Variable<String>(cambio.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedeCompanion(')
          ..write('id: $id, ')
          ..write('dataInizio: $dataInizio, ')
          ..write('durataSettimane: $durataSettimane, ')
          ..write('inizioScarico: $inizioScarico, ')
          ..write('scaricoRifiutato: $scaricoRifiutato, ')
          ..write('muscoloScarico: $muscoloScarico, ')
          ..write('giorniDal: $giorniDal, ')
          ..write('recuperoRifiutato: $recuperoRifiutato, ')
          ..write('cambioData: $cambioData, ')
          ..write('cambio: $cambio')
          ..write(')'))
        .toString();
  }
}

class $ProgrammazioniTable extends Programmazioni
    with TableInfo<$ProgrammazioniTable, RigaProgrammazione> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgrammazioniTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> inizio =
      GeneratedColumn<String>('inizio', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($ProgrammazioniTable.$converterinizio);
  static const VerificationMeta _durataMeta = const VerificationMeta('durata');
  @override
  late final GeneratedColumn<int> durata = GeneratedColumn<int>(
      'durata', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [inizio, durata];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programmazioni';
  @override
  VerificationContext validateIntegrity(Insertable<RigaProgrammazione> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('durata')) {
      context.handle(_durataMeta,
          durata.isAcceptableOrUnknown(data['durata']!, _durataMeta));
    } else if (isInserting) {
      context.missing(_durataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  RigaProgrammazione map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaProgrammazione(
      inizio: $ProgrammazioniTable.$converterinizio.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}inizio'])!),
      durata: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}durata'])!,
    );
  }

  @override
  $ProgrammazioniTable createAlias(String alias) {
    return $ProgrammazioniTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterinizio = const DataIso();
}

class RigaProgrammazione extends DataClass
    implements Insertable<RigaProgrammazione> {
  final DateTime inizio;
  final int durata;
  const RigaProgrammazione({required this.inizio, required this.durata});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['inizio'] =
          Variable<String>($ProgrammazioniTable.$converterinizio.toSql(inizio));
    }
    map['durata'] = Variable<int>(durata);
    return map;
  }

  ProgrammazioniCompanion toCompanion(bool nullToAbsent) {
    return ProgrammazioniCompanion(
      inizio: Value(inizio),
      durata: Value(durata),
    );
  }

  factory RigaProgrammazione.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaProgrammazione(
      inizio: serializer.fromJson<DateTime>(json['inizio']),
      durata: serializer.fromJson<int>(json['durata']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'inizio': serializer.toJson<DateTime>(inizio),
      'durata': serializer.toJson<int>(durata),
    };
  }

  RigaProgrammazione copyWith({DateTime? inizio, int? durata}) =>
      RigaProgrammazione(
        inizio: inizio ?? this.inizio,
        durata: durata ?? this.durata,
      );
  RigaProgrammazione copyWithCompanion(ProgrammazioniCompanion data) {
    return RigaProgrammazione(
      inizio: data.inizio.present ? data.inizio.value : this.inizio,
      durata: data.durata.present ? data.durata.value : this.durata,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaProgrammazione(')
          ..write('inizio: $inizio, ')
          ..write('durata: $durata')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(inizio, durata);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaProgrammazione &&
          other.inizio == this.inizio &&
          other.durata == this.durata);
}

class ProgrammazioniCompanion extends UpdateCompanion<RigaProgrammazione> {
  final Value<DateTime> inizio;
  final Value<int> durata;
  final Value<int> rowid;
  const ProgrammazioniCompanion({
    this.inizio = const Value.absent(),
    this.durata = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgrammazioniCompanion.insert({
    required DateTime inizio,
    required int durata,
    this.rowid = const Value.absent(),
  })  : inizio = Value(inizio),
        durata = Value(durata);
  static Insertable<RigaProgrammazione> custom({
    Expression<String>? inizio,
    Expression<int>? durata,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (inizio != null) 'inizio': inizio,
      if (durata != null) 'durata': durata,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgrammazioniCompanion copyWith(
      {Value<DateTime>? inizio, Value<int>? durata, Value<int>? rowid}) {
    return ProgrammazioniCompanion(
      inizio: inizio ?? this.inizio,
      durata: durata ?? this.durata,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (inizio.present) {
      map['inizio'] = Variable<String>(
          $ProgrammazioniTable.$converterinizio.toSql(inizio.value));
    }
    if (durata.present) {
      map['durata'] = Variable<int>(durata.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgrammazioniCompanion(')
          ..write('inizio: $inizio, ')
          ..write('durata: $durata, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SportSceltiTable extends SportScelti
    with TableInfo<$SportSceltiTable, RigaSport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SportSceltiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sportMeta = const VerificationMeta('sport');
  @override
  late final GeneratedColumn<String> sport = GeneratedColumn<String>(
      'sport', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, sport];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sport_scelti';
  @override
  VerificationContext validateIntegrity(Insertable<RigaSport> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sport')) {
      context.handle(
          _sportMeta, sport.isAcceptableOrUnknown(data['sport']!, _sportMeta));
    } else if (isInserting) {
      context.missing(_sportMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaSport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaSport(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sport: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sport'])!,
    );
  }

  @override
  $SportSceltiTable createAlias(String alias) {
    return $SportSceltiTable(attachedDatabase, alias);
  }
}

class RigaSport extends DataClass implements Insertable<RigaSport> {
  final int id;
  final String sport;
  const RigaSport({required this.id, required this.sport});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sport'] = Variable<String>(sport);
    return map;
  }

  SportSceltiCompanion toCompanion(bool nullToAbsent) {
    return SportSceltiCompanion(
      id: Value(id),
      sport: Value(sport),
    );
  }

  factory RigaSport.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaSport(
      id: serializer.fromJson<int>(json['id']),
      sport: serializer.fromJson<String>(json['sport']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sport': serializer.toJson<String>(sport),
    };
  }

  RigaSport copyWith({int? id, String? sport}) => RigaSport(
        id: id ?? this.id,
        sport: sport ?? this.sport,
      );
  RigaSport copyWithCompanion(SportSceltiCompanion data) {
    return RigaSport(
      id: data.id.present ? data.id.value : this.id,
      sport: data.sport.present ? data.sport.value : this.sport,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaSport(')
          ..write('id: $id, ')
          ..write('sport: $sport')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sport);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaSport && other.id == this.id && other.sport == this.sport);
}

class SportSceltiCompanion extends UpdateCompanion<RigaSport> {
  final Value<int> id;
  final Value<String> sport;
  const SportSceltiCompanion({
    this.id = const Value.absent(),
    this.sport = const Value.absent(),
  });
  SportSceltiCompanion.insert({
    this.id = const Value.absent(),
    required String sport,
  }) : sport = Value(sport);
  static Insertable<RigaSport> custom({
    Expression<int>? id,
    Expression<String>? sport,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sport != null) 'sport': sport,
    });
  }

  SportSceltiCompanion copyWith({Value<int>? id, Value<String>? sport}) {
    return SportSceltiCompanion(
      id: id ?? this.id,
      sport: sport ?? this.sport,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sport.present) {
      map['sport'] = Variable<String>(sport.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SportSceltiCompanion(')
          ..write('id: $id, ')
          ..write('sport: $sport')
          ..write(')'))
        .toString();
  }
}

class $ImpegniTable extends Impegni with TableInfo<$ImpegniTable, RigaImpegno> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImpegniTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _giornoSettimanaMeta =
      const VerificationMeta('giornoSettimana');
  @override
  late final GeneratedColumn<int> giornoSettimana = GeneratedColumn<int>(
      'giorno_settimana', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _codiceMeta = const VerificationMeta('codice');
  @override
  late final GeneratedColumn<String> codice = GeneratedColumn<String>(
      'codice', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [giornoSettimana, codice];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'impegni';
  @override
  VerificationContext validateIntegrity(Insertable<RigaImpegno> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('giorno_settimana')) {
      context.handle(
          _giornoSettimanaMeta,
          giornoSettimana.isAcceptableOrUnknown(
              data['giorno_settimana']!, _giornoSettimanaMeta));
    }
    if (data.containsKey('codice')) {
      context.handle(_codiceMeta,
          codice.isAcceptableOrUnknown(data['codice']!, _codiceMeta));
    } else if (isInserting) {
      context.missing(_codiceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {giornoSettimana};
  @override
  RigaImpegno map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaImpegno(
      giornoSettimana: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}giorno_settimana'])!,
      codice: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}codice'])!,
    );
  }

  @override
  $ImpegniTable createAlias(String alias) {
    return $ImpegniTable(attachedDatabase, alias);
  }
}

class RigaImpegno extends DataClass implements Insertable<RigaImpegno> {
  final int giornoSettimana;
  final String codice;
  const RigaImpegno({required this.giornoSettimana, required this.codice});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['giorno_settimana'] = Variable<int>(giornoSettimana);
    map['codice'] = Variable<String>(codice);
    return map;
  }

  ImpegniCompanion toCompanion(bool nullToAbsent) {
    return ImpegniCompanion(
      giornoSettimana: Value(giornoSettimana),
      codice: Value(codice),
    );
  }

  factory RigaImpegno.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaImpegno(
      giornoSettimana: serializer.fromJson<int>(json['giornoSettimana']),
      codice: serializer.fromJson<String>(json['codice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'giornoSettimana': serializer.toJson<int>(giornoSettimana),
      'codice': serializer.toJson<String>(codice),
    };
  }

  RigaImpegno copyWith({int? giornoSettimana, String? codice}) => RigaImpegno(
        giornoSettimana: giornoSettimana ?? this.giornoSettimana,
        codice: codice ?? this.codice,
      );
  RigaImpegno copyWithCompanion(ImpegniCompanion data) {
    return RigaImpegno(
      giornoSettimana: data.giornoSettimana.present
          ? data.giornoSettimana.value
          : this.giornoSettimana,
      codice: data.codice.present ? data.codice.value : this.codice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaImpegno(')
          ..write('giornoSettimana: $giornoSettimana, ')
          ..write('codice: $codice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(giornoSettimana, codice);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaImpegno &&
          other.giornoSettimana == this.giornoSettimana &&
          other.codice == this.codice);
}

class ImpegniCompanion extends UpdateCompanion<RigaImpegno> {
  final Value<int> giornoSettimana;
  final Value<String> codice;
  const ImpegniCompanion({
    this.giornoSettimana = const Value.absent(),
    this.codice = const Value.absent(),
  });
  ImpegniCompanion.insert({
    this.giornoSettimana = const Value.absent(),
    required String codice,
  }) : codice = Value(codice);
  static Insertable<RigaImpegno> custom({
    Expression<int>? giornoSettimana,
    Expression<String>? codice,
  }) {
    return RawValuesInsertable({
      if (giornoSettimana != null) 'giorno_settimana': giornoSettimana,
      if (codice != null) 'codice': codice,
    });
  }

  ImpegniCompanion copyWith(
      {Value<int>? giornoSettimana, Value<String>? codice}) {
    return ImpegniCompanion(
      giornoSettimana: giornoSettimana ?? this.giornoSettimana,
      codice: codice ?? this.codice,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (giornoSettimana.present) {
      map['giorno_settimana'] = Variable<int>(giornoSettimana.value);
    }
    if (codice.present) {
      map['codice'] = Variable<String>(codice.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImpegniCompanion(')
          ..write('giornoSettimana: $giornoSettimana, ')
          ..write('codice: $codice')
          ..write(')'))
        .toString();
  }
}

class $AzzeramentiTable extends Azzeramenti
    with TableInfo<$AzzeramentiTable, RigaAzzeramento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AzzeramentiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _muscoloMeta =
      const VerificationMeta('muscolo');
  @override
  late final GeneratedColumn<String> muscolo = GeneratedColumn<String>(
      'muscolo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> data =
      GeneratedColumn<String>('data', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($AzzeramentiTable.$converterdata);
  @override
  List<GeneratedColumn> get $columns => [muscolo, data];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'azzeramenti';
  @override
  VerificationContext validateIntegrity(Insertable<RigaAzzeramento> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('muscolo')) {
      context.handle(_muscoloMeta,
          muscolo.isAcceptableOrUnknown(data['muscolo']!, _muscoloMeta));
    } else if (isInserting) {
      context.missing(_muscoloMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {muscolo};
  @override
  RigaAzzeramento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaAzzeramento(
      muscolo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}muscolo'])!,
      data: $AzzeramentiTable.$converterdata.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!),
    );
  }

  @override
  $AzzeramentiTable createAlias(String alias) {
    return $AzzeramentiTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdata = const DataIso();
}

class RigaAzzeramento extends DataClass implements Insertable<RigaAzzeramento> {
  final String muscolo;
  final DateTime data;
  const RigaAzzeramento({required this.muscolo, required this.data});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['muscolo'] = Variable<String>(muscolo);
    {
      map['data'] =
          Variable<String>($AzzeramentiTable.$converterdata.toSql(data));
    }
    return map;
  }

  AzzeramentiCompanion toCompanion(bool nullToAbsent) {
    return AzzeramentiCompanion(
      muscolo: Value(muscolo),
      data: Value(data),
    );
  }

  factory RigaAzzeramento.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaAzzeramento(
      muscolo: serializer.fromJson<String>(json['muscolo']),
      data: serializer.fromJson<DateTime>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'muscolo': serializer.toJson<String>(muscolo),
      'data': serializer.toJson<DateTime>(data),
    };
  }

  RigaAzzeramento copyWith({String? muscolo, DateTime? data}) =>
      RigaAzzeramento(
        muscolo: muscolo ?? this.muscolo,
        data: data ?? this.data,
      );
  RigaAzzeramento copyWithCompanion(AzzeramentiCompanion data) {
    return RigaAzzeramento(
      muscolo: data.muscolo.present ? data.muscolo.value : this.muscolo,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaAzzeramento(')
          ..write('muscolo: $muscolo, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(muscolo, data);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaAzzeramento &&
          other.muscolo == this.muscolo &&
          other.data == this.data);
}

class AzzeramentiCompanion extends UpdateCompanion<RigaAzzeramento> {
  final Value<String> muscolo;
  final Value<DateTime> data;
  final Value<int> rowid;
  const AzzeramentiCompanion({
    this.muscolo = const Value.absent(),
    this.data = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AzzeramentiCompanion.insert({
    required String muscolo,
    required DateTime data,
    this.rowid = const Value.absent(),
  })  : muscolo = Value(muscolo),
        data = Value(data);
  static Insertable<RigaAzzeramento> custom({
    Expression<String>? muscolo,
    Expression<String>? data,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (muscolo != null) 'muscolo': muscolo,
      if (data != null) 'data': data,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AzzeramentiCompanion copyWith(
      {Value<String>? muscolo, Value<DateTime>? data, Value<int>? rowid}) {
    return AzzeramentiCompanion(
      muscolo: muscolo ?? this.muscolo,
      data: data ?? this.data,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (muscolo.present) {
      map['muscolo'] = Variable<String>(muscolo.value);
    }
    if (data.present) {
      map['data'] =
          Variable<String>($AzzeramentiTable.$converterdata.toSql(data.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AzzeramentiCompanion(')
          ..write('muscolo: $muscolo, ')
          ..write('data: $data, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GiorniTable extends Giorni with TableInfo<$GiorniTable, RigaGiorno> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GiorniTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
      'tipo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, nome, tipo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'giorni';
  @override
  VerificationContext validateIntegrity(Insertable<RigaGiorno> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
          _tipoMeta, tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta));
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaGiorno map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaGiorno(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      tipo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!,
    );
  }

  @override
  $GiorniTable createAlias(String alias) {
    return $GiorniTable(attachedDatabase, alias);
  }
}

class RigaGiorno extends DataClass implements Insertable<RigaGiorno> {
  final int id;
  final String nome;
  final String tipo;
  const RigaGiorno({required this.id, required this.nome, required this.tipo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    map['tipo'] = Variable<String>(tipo);
    return map;
  }

  GiorniCompanion toCompanion(bool nullToAbsent) {
    return GiorniCompanion(
      id: Value(id),
      nome: Value(nome),
      tipo: Value(tipo),
    );
  }

  factory RigaGiorno.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaGiorno(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      tipo: serializer.fromJson<String>(json['tipo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'tipo': serializer.toJson<String>(tipo),
    };
  }

  RigaGiorno copyWith({int? id, String? nome, String? tipo}) => RigaGiorno(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        tipo: tipo ?? this.tipo,
      );
  RigaGiorno copyWithCompanion(GiorniCompanion data) {
    return RigaGiorno(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaGiorno(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, tipo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaGiorno &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.tipo == this.tipo);
}

class GiorniCompanion extends UpdateCompanion<RigaGiorno> {
  final Value<int> id;
  final Value<String> nome;
  final Value<String> tipo;
  const GiorniCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.tipo = const Value.absent(),
  });
  GiorniCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required String tipo,
  })  : nome = Value(nome),
        tipo = Value(tipo);
  static Insertable<RigaGiorno> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? tipo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (tipo != null) 'tipo': tipo,
    });
  }

  GiorniCompanion copyWith(
      {Value<int>? id, Value<String>? nome, Value<String>? tipo}) {
    return GiorniCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GiorniCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }
}

class $EserciziTable extends Esercizi
    with TableInfo<$EserciziTable, RigaEsercizio> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EserciziTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _giornoMeta = const VerificationMeta('giorno');
  @override
  late final GeneratedColumn<int> giorno = GeneratedColumn<int>(
      'giorno', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES giorni (id) ON DELETE CASCADE'));
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> muscoli =
      GeneratedColumn<String>('muscoli', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<List<String>>($EserciziTable.$convertermuscoli);
  static const VerificationMeta _multiarticolareMeta =
      const VerificationMeta('multiarticolare');
  @override
  late final GeneratedColumn<bool> multiarticolare = GeneratedColumn<bool>(
      'multiarticolare', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("multiarticolare" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, giorno, nome, note, muscoli, multiarticolare];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'esercizi';
  @override
  VerificationContext validateIntegrity(Insertable<RigaEsercizio> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('giorno')) {
      context.handle(_giornoMeta,
          giorno.isAcceptableOrUnknown(data['giorno']!, _giornoMeta));
    } else if (isInserting) {
      context.missing(_giornoMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('multiarticolare')) {
      context.handle(
          _multiarticolareMeta,
          multiarticolare.isAcceptableOrUnknown(
              data['multiarticolare']!, _multiarticolareMeta));
    } else if (isInserting) {
      context.missing(_multiarticolareMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaEsercizio map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaEsercizio(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      giorno: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}giorno'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      muscoli: $EserciziTable.$convertermuscoli.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}muscoli'])!),
      multiarticolare: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}multiarticolare'])!,
    );
  }

  @override
  $EserciziTable createAlias(String alias) {
    return $EserciziTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertermuscoli =
      const Lista<String>();
}

class RigaEsercizio extends DataClass implements Insertable<RigaEsercizio> {
  final int id;
  final int giorno;
  final String nome;
  final String note;
  final List<String> muscoli;
  final bool multiarticolare;
  const RigaEsercizio(
      {required this.id,
      required this.giorno,
      required this.nome,
      required this.note,
      required this.muscoli,
      required this.multiarticolare});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['giorno'] = Variable<int>(giorno);
    map['nome'] = Variable<String>(nome);
    map['note'] = Variable<String>(note);
    {
      map['muscoli'] =
          Variable<String>($EserciziTable.$convertermuscoli.toSql(muscoli));
    }
    map['multiarticolare'] = Variable<bool>(multiarticolare);
    return map;
  }

  EserciziCompanion toCompanion(bool nullToAbsent) {
    return EserciziCompanion(
      id: Value(id),
      giorno: Value(giorno),
      nome: Value(nome),
      note: Value(note),
      muscoli: Value(muscoli),
      multiarticolare: Value(multiarticolare),
    );
  }

  factory RigaEsercizio.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaEsercizio(
      id: serializer.fromJson<int>(json['id']),
      giorno: serializer.fromJson<int>(json['giorno']),
      nome: serializer.fromJson<String>(json['nome']),
      note: serializer.fromJson<String>(json['note']),
      muscoli: serializer.fromJson<List<String>>(json['muscoli']),
      multiarticolare: serializer.fromJson<bool>(json['multiarticolare']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'giorno': serializer.toJson<int>(giorno),
      'nome': serializer.toJson<String>(nome),
      'note': serializer.toJson<String>(note),
      'muscoli': serializer.toJson<List<String>>(muscoli),
      'multiarticolare': serializer.toJson<bool>(multiarticolare),
    };
  }

  RigaEsercizio copyWith(
          {int? id,
          int? giorno,
          String? nome,
          String? note,
          List<String>? muscoli,
          bool? multiarticolare}) =>
      RigaEsercizio(
        id: id ?? this.id,
        giorno: giorno ?? this.giorno,
        nome: nome ?? this.nome,
        note: note ?? this.note,
        muscoli: muscoli ?? this.muscoli,
        multiarticolare: multiarticolare ?? this.multiarticolare,
      );
  RigaEsercizio copyWithCompanion(EserciziCompanion data) {
    return RigaEsercizio(
      id: data.id.present ? data.id.value : this.id,
      giorno: data.giorno.present ? data.giorno.value : this.giorno,
      nome: data.nome.present ? data.nome.value : this.nome,
      note: data.note.present ? data.note.value : this.note,
      muscoli: data.muscoli.present ? data.muscoli.value : this.muscoli,
      multiarticolare: data.multiarticolare.present
          ? data.multiarticolare.value
          : this.multiarticolare,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaEsercizio(')
          ..write('id: $id, ')
          ..write('giorno: $giorno, ')
          ..write('nome: $nome, ')
          ..write('note: $note, ')
          ..write('muscoli: $muscoli, ')
          ..write('multiarticolare: $multiarticolare')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, giorno, nome, note, muscoli, multiarticolare);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaEsercizio &&
          other.id == this.id &&
          other.giorno == this.giorno &&
          other.nome == this.nome &&
          other.note == this.note &&
          other.muscoli == this.muscoli &&
          other.multiarticolare == this.multiarticolare);
}

class EserciziCompanion extends UpdateCompanion<RigaEsercizio> {
  final Value<int> id;
  final Value<int> giorno;
  final Value<String> nome;
  final Value<String> note;
  final Value<List<String>> muscoli;
  final Value<bool> multiarticolare;
  const EserciziCompanion({
    this.id = const Value.absent(),
    this.giorno = const Value.absent(),
    this.nome = const Value.absent(),
    this.note = const Value.absent(),
    this.muscoli = const Value.absent(),
    this.multiarticolare = const Value.absent(),
  });
  EserciziCompanion.insert({
    this.id = const Value.absent(),
    required int giorno,
    required String nome,
    required String note,
    required List<String> muscoli,
    required bool multiarticolare,
  })  : giorno = Value(giorno),
        nome = Value(nome),
        note = Value(note),
        muscoli = Value(muscoli),
        multiarticolare = Value(multiarticolare);
  static Insertable<RigaEsercizio> custom({
    Expression<int>? id,
    Expression<int>? giorno,
    Expression<String>? nome,
    Expression<String>? note,
    Expression<String>? muscoli,
    Expression<bool>? multiarticolare,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (giorno != null) 'giorno': giorno,
      if (nome != null) 'nome': nome,
      if (note != null) 'note': note,
      if (muscoli != null) 'muscoli': muscoli,
      if (multiarticolare != null) 'multiarticolare': multiarticolare,
    });
  }

  EserciziCompanion copyWith(
      {Value<int>? id,
      Value<int>? giorno,
      Value<String>? nome,
      Value<String>? note,
      Value<List<String>>? muscoli,
      Value<bool>? multiarticolare}) {
    return EserciziCompanion(
      id: id ?? this.id,
      giorno: giorno ?? this.giorno,
      nome: nome ?? this.nome,
      note: note ?? this.note,
      muscoli: muscoli ?? this.muscoli,
      multiarticolare: multiarticolare ?? this.multiarticolare,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (giorno.present) {
      map['giorno'] = Variable<int>(giorno.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (muscoli.present) {
      map['muscoli'] = Variable<String>(
          $EserciziTable.$convertermuscoli.toSql(muscoli.value));
    }
    if (multiarticolare.present) {
      map['multiarticolare'] = Variable<bool>(multiarticolare.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EserciziCompanion(')
          ..write('id: $id, ')
          ..write('giorno: $giorno, ')
          ..write('nome: $nome, ')
          ..write('note: $note, ')
          ..write('muscoli: $muscoli, ')
          ..write('multiarticolare: $multiarticolare')
          ..write(')'))
        .toString();
  }
}

class $BlocchiTable extends Blocchi with TableInfo<$BlocchiTable, RigaBlocco> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlocchiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _esercizioMeta =
      const VerificationMeta('esercizio');
  @override
  late final GeneratedColumn<int> esercizio = GeneratedColumn<int>(
      'esercizio', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES esercizi (id) ON DELETE CASCADE'));
  static const VerificationMeta _serieMeta = const VerificationMeta('serie');
  @override
  late final GeneratedColumn<int> serie = GeneratedColumn<int>(
      'serie', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ripetizioniMeta =
      const VerificationMeta('ripetizioni');
  @override
  late final GeneratedColumn<int> ripetizioni = GeneratedColumn<int>(
      'ripetizioni', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _caricoMeta = const VerificationMeta('carico');
  @override
  late final GeneratedColumn<double> carico = GeneratedColumn<double>(
      'carico', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, esercizio, serie, ripetizioni, carico];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blocchi';
  @override
  VerificationContext validateIntegrity(Insertable<RigaBlocco> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('esercizio')) {
      context.handle(_esercizioMeta,
          esercizio.isAcceptableOrUnknown(data['esercizio']!, _esercizioMeta));
    } else if (isInserting) {
      context.missing(_esercizioMeta);
    }
    if (data.containsKey('serie')) {
      context.handle(
          _serieMeta, serie.isAcceptableOrUnknown(data['serie']!, _serieMeta));
    } else if (isInserting) {
      context.missing(_serieMeta);
    }
    if (data.containsKey('ripetizioni')) {
      context.handle(
          _ripetizioniMeta,
          ripetizioni.isAcceptableOrUnknown(
              data['ripetizioni']!, _ripetizioniMeta));
    } else if (isInserting) {
      context.missing(_ripetizioniMeta);
    }
    if (data.containsKey('carico')) {
      context.handle(_caricoMeta,
          carico.isAcceptableOrUnknown(data['carico']!, _caricoMeta));
    } else if (isInserting) {
      context.missing(_caricoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaBlocco map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaBlocco(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      esercizio: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}esercizio'])!,
      serie: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}serie'])!,
      ripetizioni: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ripetizioni'])!,
      carico: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}carico'])!,
    );
  }

  @override
  $BlocchiTable createAlias(String alias) {
    return $BlocchiTable(attachedDatabase, alias);
  }
}

class RigaBlocco extends DataClass implements Insertable<RigaBlocco> {
  final int id;
  final int esercizio;
  final int serie;
  final int ripetizioni;
  final double carico;
  const RigaBlocco(
      {required this.id,
      required this.esercizio,
      required this.serie,
      required this.ripetizioni,
      required this.carico});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['esercizio'] = Variable<int>(esercizio);
    map['serie'] = Variable<int>(serie);
    map['ripetizioni'] = Variable<int>(ripetizioni);
    map['carico'] = Variable<double>(carico);
    return map;
  }

  BlocchiCompanion toCompanion(bool nullToAbsent) {
    return BlocchiCompanion(
      id: Value(id),
      esercizio: Value(esercizio),
      serie: Value(serie),
      ripetizioni: Value(ripetizioni),
      carico: Value(carico),
    );
  }

  factory RigaBlocco.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaBlocco(
      id: serializer.fromJson<int>(json['id']),
      esercizio: serializer.fromJson<int>(json['esercizio']),
      serie: serializer.fromJson<int>(json['serie']),
      ripetizioni: serializer.fromJson<int>(json['ripetizioni']),
      carico: serializer.fromJson<double>(json['carico']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'esercizio': serializer.toJson<int>(esercizio),
      'serie': serializer.toJson<int>(serie),
      'ripetizioni': serializer.toJson<int>(ripetizioni),
      'carico': serializer.toJson<double>(carico),
    };
  }

  RigaBlocco copyWith(
          {int? id,
          int? esercizio,
          int? serie,
          int? ripetizioni,
          double? carico}) =>
      RigaBlocco(
        id: id ?? this.id,
        esercizio: esercizio ?? this.esercizio,
        serie: serie ?? this.serie,
        ripetizioni: ripetizioni ?? this.ripetizioni,
        carico: carico ?? this.carico,
      );
  RigaBlocco copyWithCompanion(BlocchiCompanion data) {
    return RigaBlocco(
      id: data.id.present ? data.id.value : this.id,
      esercizio: data.esercizio.present ? data.esercizio.value : this.esercizio,
      serie: data.serie.present ? data.serie.value : this.serie,
      ripetizioni:
          data.ripetizioni.present ? data.ripetizioni.value : this.ripetizioni,
      carico: data.carico.present ? data.carico.value : this.carico,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaBlocco(')
          ..write('id: $id, ')
          ..write('esercizio: $esercizio, ')
          ..write('serie: $serie, ')
          ..write('ripetizioni: $ripetizioni, ')
          ..write('carico: $carico')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, esercizio, serie, ripetizioni, carico);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaBlocco &&
          other.id == this.id &&
          other.esercizio == this.esercizio &&
          other.serie == this.serie &&
          other.ripetizioni == this.ripetizioni &&
          other.carico == this.carico);
}

class BlocchiCompanion extends UpdateCompanion<RigaBlocco> {
  final Value<int> id;
  final Value<int> esercizio;
  final Value<int> serie;
  final Value<int> ripetizioni;
  final Value<double> carico;
  const BlocchiCompanion({
    this.id = const Value.absent(),
    this.esercizio = const Value.absent(),
    this.serie = const Value.absent(),
    this.ripetizioni = const Value.absent(),
    this.carico = const Value.absent(),
  });
  BlocchiCompanion.insert({
    this.id = const Value.absent(),
    required int esercizio,
    required int serie,
    required int ripetizioni,
    required double carico,
  })  : esercizio = Value(esercizio),
        serie = Value(serie),
        ripetizioni = Value(ripetizioni),
        carico = Value(carico);
  static Insertable<RigaBlocco> custom({
    Expression<int>? id,
    Expression<int>? esercizio,
    Expression<int>? serie,
    Expression<int>? ripetizioni,
    Expression<double>? carico,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (esercizio != null) 'esercizio': esercizio,
      if (serie != null) 'serie': serie,
      if (ripetizioni != null) 'ripetizioni': ripetizioni,
      if (carico != null) 'carico': carico,
    });
  }

  BlocchiCompanion copyWith(
      {Value<int>? id,
      Value<int>? esercizio,
      Value<int>? serie,
      Value<int>? ripetizioni,
      Value<double>? carico}) {
    return BlocchiCompanion(
      id: id ?? this.id,
      esercizio: esercizio ?? this.esercizio,
      serie: serie ?? this.serie,
      ripetizioni: ripetizioni ?? this.ripetizioni,
      carico: carico ?? this.carico,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (esercizio.present) {
      map['esercizio'] = Variable<int>(esercizio.value);
    }
    if (serie.present) {
      map['serie'] = Variable<int>(serie.value);
    }
    if (ripetizioni.present) {
      map['ripetizioni'] = Variable<int>(ripetizioni.value);
    }
    if (carico.present) {
      map['carico'] = Variable<double>(carico.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlocchiCompanion(')
          ..write('id: $id, ')
          ..write('esercizio: $esercizio, ')
          ..write('serie: $serie, ')
          ..write('ripetizioni: $ripetizioni, ')
          ..write('carico: $carico')
          ..write(')'))
        .toString();
  }
}

class $AllenamentiTable extends Allenamenti
    with TableInfo<$AllenamentiTable, RigaAllenamento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllenamentiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> data =
      GeneratedColumn<String>('data', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($AllenamentiTable.$converterdata);
  static const VerificationMeta _nomeGiornoMeta =
      const VerificationMeta('nomeGiorno');
  @override
  late final GeneratedColumn<String> nomeGiorno = GeneratedColumn<String>(
      'nome_giorno', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _diScaricoMeta =
      const VerificationMeta('diScarico');
  @override
  late final GeneratedColumn<bool> diScarico = GeneratedColumn<bool>(
      'di_scarico', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("di_scarico" IN (0, 1))'));
  static const VerificationMeta _bozzaMeta = const VerificationMeta('bozza');
  @override
  late final GeneratedColumn<bool> bozza = GeneratedColumn<bool>(
      'bozza', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("bozza" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, data, nomeGiorno, diScarico, bozza];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allenamenti';
  @override
  VerificationContext validateIntegrity(Insertable<RigaAllenamento> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome_giorno')) {
      context.handle(
          _nomeGiornoMeta,
          nomeGiorno.isAcceptableOrUnknown(
              data['nome_giorno']!, _nomeGiornoMeta));
    } else if (isInserting) {
      context.missing(_nomeGiornoMeta);
    }
    if (data.containsKey('di_scarico')) {
      context.handle(_diScaricoMeta,
          diScarico.isAcceptableOrUnknown(data['di_scarico']!, _diScaricoMeta));
    } else if (isInserting) {
      context.missing(_diScaricoMeta);
    }
    if (data.containsKey('bozza')) {
      context.handle(
          _bozzaMeta, bozza.isAcceptableOrUnknown(data['bozza']!, _bozzaMeta));
    } else if (isInserting) {
      context.missing(_bozzaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaAllenamento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaAllenamento(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      data: $AllenamentiTable.$converterdata.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!),
      nomeGiorno: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome_giorno'])!,
      diScarico: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}di_scarico'])!,
      bozza: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}bozza'])!,
    );
  }

  @override
  $AllenamentiTable createAlias(String alias) {
    return $AllenamentiTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdata = const DataIso();
}

class RigaAllenamento extends DataClass implements Insertable<RigaAllenamento> {
  final int id;
  final DateTime data;
  final String nomeGiorno;
  final bool diScarico;
  final bool bozza;
  const RigaAllenamento(
      {required this.id,
      required this.data,
      required this.nomeGiorno,
      required this.diScarico,
      required this.bozza});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['data'] =
          Variable<String>($AllenamentiTable.$converterdata.toSql(data));
    }
    map['nome_giorno'] = Variable<String>(nomeGiorno);
    map['di_scarico'] = Variable<bool>(diScarico);
    map['bozza'] = Variable<bool>(bozza);
    return map;
  }

  AllenamentiCompanion toCompanion(bool nullToAbsent) {
    return AllenamentiCompanion(
      id: Value(id),
      data: Value(data),
      nomeGiorno: Value(nomeGiorno),
      diScarico: Value(diScarico),
      bozza: Value(bozza),
    );
  }

  factory RigaAllenamento.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaAllenamento(
      id: serializer.fromJson<int>(json['id']),
      data: serializer.fromJson<DateTime>(json['data']),
      nomeGiorno: serializer.fromJson<String>(json['nomeGiorno']),
      diScarico: serializer.fromJson<bool>(json['diScarico']),
      bozza: serializer.fromJson<bool>(json['bozza']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'data': serializer.toJson<DateTime>(data),
      'nomeGiorno': serializer.toJson<String>(nomeGiorno),
      'diScarico': serializer.toJson<bool>(diScarico),
      'bozza': serializer.toJson<bool>(bozza),
    };
  }

  RigaAllenamento copyWith(
          {int? id,
          DateTime? data,
          String? nomeGiorno,
          bool? diScarico,
          bool? bozza}) =>
      RigaAllenamento(
        id: id ?? this.id,
        data: data ?? this.data,
        nomeGiorno: nomeGiorno ?? this.nomeGiorno,
        diScarico: diScarico ?? this.diScarico,
        bozza: bozza ?? this.bozza,
      );
  RigaAllenamento copyWithCompanion(AllenamentiCompanion data) {
    return RigaAllenamento(
      id: data.id.present ? data.id.value : this.id,
      data: data.data.present ? data.data.value : this.data,
      nomeGiorno:
          data.nomeGiorno.present ? data.nomeGiorno.value : this.nomeGiorno,
      diScarico: data.diScarico.present ? data.diScarico.value : this.diScarico,
      bozza: data.bozza.present ? data.bozza.value : this.bozza,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaAllenamento(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('nomeGiorno: $nomeGiorno, ')
          ..write('diScarico: $diScarico, ')
          ..write('bozza: $bozza')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, data, nomeGiorno, diScarico, bozza);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaAllenamento &&
          other.id == this.id &&
          other.data == this.data &&
          other.nomeGiorno == this.nomeGiorno &&
          other.diScarico == this.diScarico &&
          other.bozza == this.bozza);
}

class AllenamentiCompanion extends UpdateCompanion<RigaAllenamento> {
  final Value<int> id;
  final Value<DateTime> data;
  final Value<String> nomeGiorno;
  final Value<bool> diScarico;
  final Value<bool> bozza;
  const AllenamentiCompanion({
    this.id = const Value.absent(),
    this.data = const Value.absent(),
    this.nomeGiorno = const Value.absent(),
    this.diScarico = const Value.absent(),
    this.bozza = const Value.absent(),
  });
  AllenamentiCompanion.insert({
    this.id = const Value.absent(),
    required DateTime data,
    required String nomeGiorno,
    required bool diScarico,
    required bool bozza,
  })  : data = Value(data),
        nomeGiorno = Value(nomeGiorno),
        diScarico = Value(diScarico),
        bozza = Value(bozza);
  static Insertable<RigaAllenamento> custom({
    Expression<int>? id,
    Expression<String>? data,
    Expression<String>? nomeGiorno,
    Expression<bool>? diScarico,
    Expression<bool>? bozza,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (data != null) 'data': data,
      if (nomeGiorno != null) 'nome_giorno': nomeGiorno,
      if (diScarico != null) 'di_scarico': diScarico,
      if (bozza != null) 'bozza': bozza,
    });
  }

  AllenamentiCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? data,
      Value<String>? nomeGiorno,
      Value<bool>? diScarico,
      Value<bool>? bozza}) {
    return AllenamentiCompanion(
      id: id ?? this.id,
      data: data ?? this.data,
      nomeGiorno: nomeGiorno ?? this.nomeGiorno,
      diScarico: diScarico ?? this.diScarico,
      bozza: bozza ?? this.bozza,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (data.present) {
      map['data'] =
          Variable<String>($AllenamentiTable.$converterdata.toSql(data.value));
    }
    if (nomeGiorno.present) {
      map['nome_giorno'] = Variable<String>(nomeGiorno.value);
    }
    if (diScarico.present) {
      map['di_scarico'] = Variable<bool>(diScarico.value);
    }
    if (bozza.present) {
      map['bozza'] = Variable<bool>(bozza.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllenamentiCompanion(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('nomeGiorno: $nomeGiorno, ')
          ..write('diScarico: $diScarico, ')
          ..write('bozza: $bozza')
          ..write(')'))
        .toString();
  }
}

class $EserciziFattiTable extends EserciziFatti
    with TableInfo<$EserciziFattiTable, RigaEsercizioFatto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EserciziFattiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _allenamentoMeta =
      const VerificationMeta('allenamento');
  @override
  late final GeneratedColumn<int> allenamento = GeneratedColumn<int>(
      'allenamento', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES allenamenti (id) ON DELETE CASCADE'));
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _aumentaMeta =
      const VerificationMeta('aumenta');
  @override
  late final GeneratedColumn<bool> aumenta = GeneratedColumn<bool>(
      'aumenta', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("aumenta" IN (0, 1))'));
  static const VerificationMeta _diScaricoMeta =
      const VerificationMeta('diScarico');
  @override
  late final GeneratedColumn<bool> diScarico = GeneratedColumn<bool>(
      'di_scarico', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("di_scarico" IN (0, 1))'));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _alPostoDiMeta =
      const VerificationMeta('alPostoDi');
  @override
  late final GeneratedColumn<String> alPostoDi = GeneratedColumn<String>(
      'al_posto_di', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns =>
      [id, allenamento, nome, aumenta, diScarico, note, alPostoDi];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'esercizi_fatti';
  @override
  VerificationContext validateIntegrity(Insertable<RigaEsercizioFatto> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('allenamento')) {
      context.handle(
          _allenamentoMeta,
          allenamento.isAcceptableOrUnknown(
              data['allenamento']!, _allenamentoMeta));
    } else if (isInserting) {
      context.missing(_allenamentoMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('aumenta')) {
      context.handle(_aumentaMeta,
          aumenta.isAcceptableOrUnknown(data['aumenta']!, _aumentaMeta));
    } else if (isInserting) {
      context.missing(_aumentaMeta);
    }
    if (data.containsKey('di_scarico')) {
      context.handle(_diScaricoMeta,
          diScarico.isAcceptableOrUnknown(data['di_scarico']!, _diScaricoMeta));
    } else if (isInserting) {
      context.missing(_diScaricoMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('al_posto_di')) {
      context.handle(
          _alPostoDiMeta,
          alPostoDi.isAcceptableOrUnknown(
              data['al_posto_di']!, _alPostoDiMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaEsercizioFatto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaEsercizioFatto(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      allenamento: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}allenamento'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      aumenta: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}aumenta'])!,
      diScarico: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}di_scarico'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      alPostoDi: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}al_posto_di'])!,
    );
  }

  @override
  $EserciziFattiTable createAlias(String alias) {
    return $EserciziFattiTable(attachedDatabase, alias);
  }
}

class RigaEsercizioFatto extends DataClass
    implements Insertable<RigaEsercizioFatto> {
  final int id;
  final int allenamento;
  final String nome;
  final bool aumenta;
  final bool diScarico;
  final String note;
  final String alPostoDi;
  const RigaEsercizioFatto(
      {required this.id,
      required this.allenamento,
      required this.nome,
      required this.aumenta,
      required this.diScarico,
      required this.note,
      required this.alPostoDi});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['allenamento'] = Variable<int>(allenamento);
    map['nome'] = Variable<String>(nome);
    map['aumenta'] = Variable<bool>(aumenta);
    map['di_scarico'] = Variable<bool>(diScarico);
    map['note'] = Variable<String>(note);
    map['al_posto_di'] = Variable<String>(alPostoDi);
    return map;
  }

  EserciziFattiCompanion toCompanion(bool nullToAbsent) {
    return EserciziFattiCompanion(
      id: Value(id),
      allenamento: Value(allenamento),
      nome: Value(nome),
      aumenta: Value(aumenta),
      diScarico: Value(diScarico),
      note: Value(note),
      alPostoDi: Value(alPostoDi),
    );
  }

  factory RigaEsercizioFatto.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaEsercizioFatto(
      id: serializer.fromJson<int>(json['id']),
      allenamento: serializer.fromJson<int>(json['allenamento']),
      nome: serializer.fromJson<String>(json['nome']),
      aumenta: serializer.fromJson<bool>(json['aumenta']),
      diScarico: serializer.fromJson<bool>(json['diScarico']),
      note: serializer.fromJson<String>(json['note']),
      alPostoDi: serializer.fromJson<String>(json['alPostoDi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'allenamento': serializer.toJson<int>(allenamento),
      'nome': serializer.toJson<String>(nome),
      'aumenta': serializer.toJson<bool>(aumenta),
      'diScarico': serializer.toJson<bool>(diScarico),
      'note': serializer.toJson<String>(note),
      'alPostoDi': serializer.toJson<String>(alPostoDi),
    };
  }

  RigaEsercizioFatto copyWith(
          {int? id,
          int? allenamento,
          String? nome,
          bool? aumenta,
          bool? diScarico,
          String? note,
          String? alPostoDi}) =>
      RigaEsercizioFatto(
        id: id ?? this.id,
        allenamento: allenamento ?? this.allenamento,
        nome: nome ?? this.nome,
        aumenta: aumenta ?? this.aumenta,
        diScarico: diScarico ?? this.diScarico,
        note: note ?? this.note,
        alPostoDi: alPostoDi ?? this.alPostoDi,
      );
  RigaEsercizioFatto copyWithCompanion(EserciziFattiCompanion data) {
    return RigaEsercizioFatto(
      id: data.id.present ? data.id.value : this.id,
      allenamento:
          data.allenamento.present ? data.allenamento.value : this.allenamento,
      nome: data.nome.present ? data.nome.value : this.nome,
      aumenta: data.aumenta.present ? data.aumenta.value : this.aumenta,
      diScarico: data.diScarico.present ? data.diScarico.value : this.diScarico,
      note: data.note.present ? data.note.value : this.note,
      alPostoDi: data.alPostoDi.present ? data.alPostoDi.value : this.alPostoDi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaEsercizioFatto(')
          ..write('id: $id, ')
          ..write('allenamento: $allenamento, ')
          ..write('nome: $nome, ')
          ..write('aumenta: $aumenta, ')
          ..write('diScarico: $diScarico, ')
          ..write('note: $note, ')
          ..write('alPostoDi: $alPostoDi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, allenamento, nome, aumenta, diScarico, note, alPostoDi);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaEsercizioFatto &&
          other.id == this.id &&
          other.allenamento == this.allenamento &&
          other.nome == this.nome &&
          other.aumenta == this.aumenta &&
          other.diScarico == this.diScarico &&
          other.note == this.note &&
          other.alPostoDi == this.alPostoDi);
}

class EserciziFattiCompanion extends UpdateCompanion<RigaEsercizioFatto> {
  final Value<int> id;
  final Value<int> allenamento;
  final Value<String> nome;
  final Value<bool> aumenta;
  final Value<bool> diScarico;
  final Value<String> note;
  final Value<String> alPostoDi;
  const EserciziFattiCompanion({
    this.id = const Value.absent(),
    this.allenamento = const Value.absent(),
    this.nome = const Value.absent(),
    this.aumenta = const Value.absent(),
    this.diScarico = const Value.absent(),
    this.note = const Value.absent(),
    this.alPostoDi = const Value.absent(),
  });
  EserciziFattiCompanion.insert({
    this.id = const Value.absent(),
    required int allenamento,
    required String nome,
    required bool aumenta,
    required bool diScarico,
    this.note = const Value.absent(),
    this.alPostoDi = const Value.absent(),
  })  : allenamento = Value(allenamento),
        nome = Value(nome),
        aumenta = Value(aumenta),
        diScarico = Value(diScarico);
  static Insertable<RigaEsercizioFatto> custom({
    Expression<int>? id,
    Expression<int>? allenamento,
    Expression<String>? nome,
    Expression<bool>? aumenta,
    Expression<bool>? diScarico,
    Expression<String>? note,
    Expression<String>? alPostoDi,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (allenamento != null) 'allenamento': allenamento,
      if (nome != null) 'nome': nome,
      if (aumenta != null) 'aumenta': aumenta,
      if (diScarico != null) 'di_scarico': diScarico,
      if (note != null) 'note': note,
      if (alPostoDi != null) 'al_posto_di': alPostoDi,
    });
  }

  EserciziFattiCompanion copyWith(
      {Value<int>? id,
      Value<int>? allenamento,
      Value<String>? nome,
      Value<bool>? aumenta,
      Value<bool>? diScarico,
      Value<String>? note,
      Value<String>? alPostoDi}) {
    return EserciziFattiCompanion(
      id: id ?? this.id,
      allenamento: allenamento ?? this.allenamento,
      nome: nome ?? this.nome,
      aumenta: aumenta ?? this.aumenta,
      diScarico: diScarico ?? this.diScarico,
      note: note ?? this.note,
      alPostoDi: alPostoDi ?? this.alPostoDi,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (allenamento.present) {
      map['allenamento'] = Variable<int>(allenamento.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (aumenta.present) {
      map['aumenta'] = Variable<bool>(aumenta.value);
    }
    if (diScarico.present) {
      map['di_scarico'] = Variable<bool>(diScarico.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (alPostoDi.present) {
      map['al_posto_di'] = Variable<String>(alPostoDi.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EserciziFattiCompanion(')
          ..write('id: $id, ')
          ..write('allenamento: $allenamento, ')
          ..write('nome: $nome, ')
          ..write('aumenta: $aumenta, ')
          ..write('diScarico: $diScarico, ')
          ..write('note: $note, ')
          ..write('alPostoDi: $alPostoDi')
          ..write(')'))
        .toString();
  }
}

class $BlocchiFattiTable extends BlocchiFatti
    with TableInfo<$BlocchiFattiTable, RigaBloccoFatto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlocchiFattiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _esercizioMeta =
      const VerificationMeta('esercizio');
  @override
  late final GeneratedColumn<int> esercizio = GeneratedColumn<int>(
      'esercizio', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES esercizi_fatti (id) ON DELETE CASCADE'));
  static const VerificationMeta _caricoMeta = const VerificationMeta('carico');
  @override
  late final GeneratedColumn<double> carico = GeneratedColumn<double>(
      'carico', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _ripetizioniPrevisteMeta =
      const VerificationMeta('ripetizioniPreviste');
  @override
  late final GeneratedColumn<int> ripetizioniPreviste = GeneratedColumn<int>(
      'ripetizioni_previste', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String>
      ripetizioniFatte = GeneratedColumn<String>(
              'ripetizioni_fatte', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<List<int>>(
              $BlocchiFattiTable.$converterripetizioniFatte);
  @override
  List<GeneratedColumn> get $columns =>
      [id, esercizio, carico, ripetizioniPreviste, ripetizioniFatte];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blocchi_fatti';
  @override
  VerificationContext validateIntegrity(Insertable<RigaBloccoFatto> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('esercizio')) {
      context.handle(_esercizioMeta,
          esercizio.isAcceptableOrUnknown(data['esercizio']!, _esercizioMeta));
    } else if (isInserting) {
      context.missing(_esercizioMeta);
    }
    if (data.containsKey('carico')) {
      context.handle(_caricoMeta,
          carico.isAcceptableOrUnknown(data['carico']!, _caricoMeta));
    } else if (isInserting) {
      context.missing(_caricoMeta);
    }
    if (data.containsKey('ripetizioni_previste')) {
      context.handle(
          _ripetizioniPrevisteMeta,
          ripetizioniPreviste.isAcceptableOrUnknown(
              data['ripetizioni_previste']!, _ripetizioniPrevisteMeta));
    } else if (isInserting) {
      context.missing(_ripetizioniPrevisteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaBloccoFatto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaBloccoFatto(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      esercizio: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}esercizio'])!,
      carico: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}carico'])!,
      ripetizioniPreviste: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}ripetizioni_previste'])!,
      ripetizioniFatte: $BlocchiFattiTable.$converterripetizioniFatte.fromSql(
          attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}ripetizioni_fatte'])!),
    );
  }

  @override
  $BlocchiFattiTable createAlias(String alias) {
    return $BlocchiFattiTable(attachedDatabase, alias);
  }

  static TypeConverter<List<int>, String> $converterripetizioniFatte =
      const Lista<int>();
}

class RigaBloccoFatto extends DataClass implements Insertable<RigaBloccoFatto> {
  final int id;
  final int esercizio;
  final double carico;
  final int ripetizioniPreviste;
  final List<int> ripetizioniFatte;
  const RigaBloccoFatto(
      {required this.id,
      required this.esercizio,
      required this.carico,
      required this.ripetizioniPreviste,
      required this.ripetizioniFatte});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['esercizio'] = Variable<int>(esercizio);
    map['carico'] = Variable<double>(carico);
    map['ripetizioni_previste'] = Variable<int>(ripetizioniPreviste);
    {
      map['ripetizioni_fatte'] = Variable<String>($BlocchiFattiTable
          .$converterripetizioniFatte
          .toSql(ripetizioniFatte));
    }
    return map;
  }

  BlocchiFattiCompanion toCompanion(bool nullToAbsent) {
    return BlocchiFattiCompanion(
      id: Value(id),
      esercizio: Value(esercizio),
      carico: Value(carico),
      ripetizioniPreviste: Value(ripetizioniPreviste),
      ripetizioniFatte: Value(ripetizioniFatte),
    );
  }

  factory RigaBloccoFatto.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaBloccoFatto(
      id: serializer.fromJson<int>(json['id']),
      esercizio: serializer.fromJson<int>(json['esercizio']),
      carico: serializer.fromJson<double>(json['carico']),
      ripetizioniPreviste:
          serializer.fromJson<int>(json['ripetizioniPreviste']),
      ripetizioniFatte:
          serializer.fromJson<List<int>>(json['ripetizioniFatte']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'esercizio': serializer.toJson<int>(esercizio),
      'carico': serializer.toJson<double>(carico),
      'ripetizioniPreviste': serializer.toJson<int>(ripetizioniPreviste),
      'ripetizioniFatte': serializer.toJson<List<int>>(ripetizioniFatte),
    };
  }

  RigaBloccoFatto copyWith(
          {int? id,
          int? esercizio,
          double? carico,
          int? ripetizioniPreviste,
          List<int>? ripetizioniFatte}) =>
      RigaBloccoFatto(
        id: id ?? this.id,
        esercizio: esercizio ?? this.esercizio,
        carico: carico ?? this.carico,
        ripetizioniPreviste: ripetizioniPreviste ?? this.ripetizioniPreviste,
        ripetizioniFatte: ripetizioniFatte ?? this.ripetizioniFatte,
      );
  RigaBloccoFatto copyWithCompanion(BlocchiFattiCompanion data) {
    return RigaBloccoFatto(
      id: data.id.present ? data.id.value : this.id,
      esercizio: data.esercizio.present ? data.esercizio.value : this.esercizio,
      carico: data.carico.present ? data.carico.value : this.carico,
      ripetizioniPreviste: data.ripetizioniPreviste.present
          ? data.ripetizioniPreviste.value
          : this.ripetizioniPreviste,
      ripetizioniFatte: data.ripetizioniFatte.present
          ? data.ripetizioniFatte.value
          : this.ripetizioniFatte,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaBloccoFatto(')
          ..write('id: $id, ')
          ..write('esercizio: $esercizio, ')
          ..write('carico: $carico, ')
          ..write('ripetizioniPreviste: $ripetizioniPreviste, ')
          ..write('ripetizioniFatte: $ripetizioniFatte')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, esercizio, carico, ripetizioniPreviste, ripetizioniFatte);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaBloccoFatto &&
          other.id == this.id &&
          other.esercizio == this.esercizio &&
          other.carico == this.carico &&
          other.ripetizioniPreviste == this.ripetizioniPreviste &&
          other.ripetizioniFatte == this.ripetizioniFatte);
}

class BlocchiFattiCompanion extends UpdateCompanion<RigaBloccoFatto> {
  final Value<int> id;
  final Value<int> esercizio;
  final Value<double> carico;
  final Value<int> ripetizioniPreviste;
  final Value<List<int>> ripetizioniFatte;
  const BlocchiFattiCompanion({
    this.id = const Value.absent(),
    this.esercizio = const Value.absent(),
    this.carico = const Value.absent(),
    this.ripetizioniPreviste = const Value.absent(),
    this.ripetizioniFatte = const Value.absent(),
  });
  BlocchiFattiCompanion.insert({
    this.id = const Value.absent(),
    required int esercizio,
    required double carico,
    required int ripetizioniPreviste,
    required List<int> ripetizioniFatte,
  })  : esercizio = Value(esercizio),
        carico = Value(carico),
        ripetizioniPreviste = Value(ripetizioniPreviste),
        ripetizioniFatte = Value(ripetizioniFatte);
  static Insertable<RigaBloccoFatto> custom({
    Expression<int>? id,
    Expression<int>? esercizio,
    Expression<double>? carico,
    Expression<int>? ripetizioniPreviste,
    Expression<String>? ripetizioniFatte,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (esercizio != null) 'esercizio': esercizio,
      if (carico != null) 'carico': carico,
      if (ripetizioniPreviste != null)
        'ripetizioni_previste': ripetizioniPreviste,
      if (ripetizioniFatte != null) 'ripetizioni_fatte': ripetizioniFatte,
    });
  }

  BlocchiFattiCompanion copyWith(
      {Value<int>? id,
      Value<int>? esercizio,
      Value<double>? carico,
      Value<int>? ripetizioniPreviste,
      Value<List<int>>? ripetizioniFatte}) {
    return BlocchiFattiCompanion(
      id: id ?? this.id,
      esercizio: esercizio ?? this.esercizio,
      carico: carico ?? this.carico,
      ripetizioniPreviste: ripetizioniPreviste ?? this.ripetizioniPreviste,
      ripetizioniFatte: ripetizioniFatte ?? this.ripetizioniFatte,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (esercizio.present) {
      map['esercizio'] = Variable<int>(esercizio.value);
    }
    if (carico.present) {
      map['carico'] = Variable<double>(carico.value);
    }
    if (ripetizioniPreviste.present) {
      map['ripetizioni_previste'] = Variable<int>(ripetizioniPreviste.value);
    }
    if (ripetizioniFatte.present) {
      map['ripetizioni_fatte'] = Variable<String>($BlocchiFattiTable
          .$converterripetizioniFatte
          .toSql(ripetizioniFatte.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlocchiFattiCompanion(')
          ..write('id: $id, ')
          ..write('esercizio: $esercizio, ')
          ..write('carico: $carico, ')
          ..write('ripetizioniPreviste: $ripetizioniPreviste, ')
          ..write('ripetizioniFatte: $ripetizioniFatte')
          ..write(')'))
        .toString();
  }
}

class $CheckInSalvatiTable extends CheckInSalvati
    with TableInfo<$CheckInSalvatiTable, RigaCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckInSalvatiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> data =
      GeneratedColumn<String>('data', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($CheckInSalvatiTable.$converterdata);
  static const VerificationMeta _sensazioneMeta =
      const VerificationMeta('sensazione');
  @override
  late final GeneratedColumn<int> sensazione = GeneratedColumn<int>(
      'sensazione', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
      muscoliDoloranti = GeneratedColumn<String>(
              'muscoli_doloranti', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<List<String>>(
              $CheckInSalvatiTable.$convertermuscoliDoloranti);
  @override
  List<GeneratedColumn> get $columns =>
      [id, data, sensazione, muscoliDoloranti];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_in_salvati';
  @override
  VerificationContext validateIntegrity(Insertable<RigaCheckIn> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sensazione')) {
      context.handle(
          _sensazioneMeta,
          sensazione.isAcceptableOrUnknown(
              data['sensazione']!, _sensazioneMeta));
    } else if (isInserting) {
      context.missing(_sensazioneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaCheckIn(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      data: $CheckInSalvatiTable.$converterdata.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!),
      sensazione: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sensazione'])!,
      muscoliDoloranti: $CheckInSalvatiTable.$convertermuscoliDoloranti.fromSql(
          attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}muscoli_doloranti'])!),
    );
  }

  @override
  $CheckInSalvatiTable createAlias(String alias) {
    return $CheckInSalvatiTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdata = const DataIso();
  static TypeConverter<List<String>, String> $convertermuscoliDoloranti =
      const Lista<String>();
}

class RigaCheckIn extends DataClass implements Insertable<RigaCheckIn> {
  final int id;
  final DateTime data;
  final int sensazione;
  final List<String> muscoliDoloranti;
  const RigaCheckIn(
      {required this.id,
      required this.data,
      required this.sensazione,
      required this.muscoliDoloranti});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['data'] =
          Variable<String>($CheckInSalvatiTable.$converterdata.toSql(data));
    }
    map['sensazione'] = Variable<int>(sensazione);
    {
      map['muscoli_doloranti'] = Variable<String>($CheckInSalvatiTable
          .$convertermuscoliDoloranti
          .toSql(muscoliDoloranti));
    }
    return map;
  }

  CheckInSalvatiCompanion toCompanion(bool nullToAbsent) {
    return CheckInSalvatiCompanion(
      id: Value(id),
      data: Value(data),
      sensazione: Value(sensazione),
      muscoliDoloranti: Value(muscoliDoloranti),
    );
  }

  factory RigaCheckIn.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaCheckIn(
      id: serializer.fromJson<int>(json['id']),
      data: serializer.fromJson<DateTime>(json['data']),
      sensazione: serializer.fromJson<int>(json['sensazione']),
      muscoliDoloranti:
          serializer.fromJson<List<String>>(json['muscoliDoloranti']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'data': serializer.toJson<DateTime>(data),
      'sensazione': serializer.toJson<int>(sensazione),
      'muscoliDoloranti': serializer.toJson<List<String>>(muscoliDoloranti),
    };
  }

  RigaCheckIn copyWith(
          {int? id,
          DateTime? data,
          int? sensazione,
          List<String>? muscoliDoloranti}) =>
      RigaCheckIn(
        id: id ?? this.id,
        data: data ?? this.data,
        sensazione: sensazione ?? this.sensazione,
        muscoliDoloranti: muscoliDoloranti ?? this.muscoliDoloranti,
      );
  RigaCheckIn copyWithCompanion(CheckInSalvatiCompanion data) {
    return RigaCheckIn(
      id: data.id.present ? data.id.value : this.id,
      data: data.data.present ? data.data.value : this.data,
      sensazione:
          data.sensazione.present ? data.sensazione.value : this.sensazione,
      muscoliDoloranti: data.muscoliDoloranti.present
          ? data.muscoliDoloranti.value
          : this.muscoliDoloranti,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaCheckIn(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('sensazione: $sensazione, ')
          ..write('muscoliDoloranti: $muscoliDoloranti')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, data, sensazione, muscoliDoloranti);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaCheckIn &&
          other.id == this.id &&
          other.data == this.data &&
          other.sensazione == this.sensazione &&
          other.muscoliDoloranti == this.muscoliDoloranti);
}

class CheckInSalvatiCompanion extends UpdateCompanion<RigaCheckIn> {
  final Value<int> id;
  final Value<DateTime> data;
  final Value<int> sensazione;
  final Value<List<String>> muscoliDoloranti;
  const CheckInSalvatiCompanion({
    this.id = const Value.absent(),
    this.data = const Value.absent(),
    this.sensazione = const Value.absent(),
    this.muscoliDoloranti = const Value.absent(),
  });
  CheckInSalvatiCompanion.insert({
    this.id = const Value.absent(),
    required DateTime data,
    required int sensazione,
    required List<String> muscoliDoloranti,
  })  : data = Value(data),
        sensazione = Value(sensazione),
        muscoliDoloranti = Value(muscoliDoloranti);
  static Insertable<RigaCheckIn> custom({
    Expression<int>? id,
    Expression<String>? data,
    Expression<int>? sensazione,
    Expression<String>? muscoliDoloranti,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (data != null) 'data': data,
      if (sensazione != null) 'sensazione': sensazione,
      if (muscoliDoloranti != null) 'muscoli_doloranti': muscoliDoloranti,
    });
  }

  CheckInSalvatiCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? data,
      Value<int>? sensazione,
      Value<List<String>>? muscoliDoloranti}) {
    return CheckInSalvatiCompanion(
      id: id ?? this.id,
      data: data ?? this.data,
      sensazione: sensazione ?? this.sensazione,
      muscoliDoloranti: muscoliDoloranti ?? this.muscoliDoloranti,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(
          $CheckInSalvatiTable.$converterdata.toSql(data.value));
    }
    if (sensazione.present) {
      map['sensazione'] = Variable<int>(sensazione.value);
    }
    if (muscoliDoloranti.present) {
      map['muscoli_doloranti'] = Variable<String>($CheckInSalvatiTable
          .$convertermuscoliDoloranti
          .toSql(muscoliDoloranti.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckInSalvatiCompanion(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('sensazione: $sensazione, ')
          ..write('muscoliDoloranti: $muscoliDoloranti')
          ..write(')'))
        .toString();
  }
}

class $DaFareTable extends DaFare with TableInfo<$DaFareTable, RigaAttivita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DaFareTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _testoMeta = const VerificationMeta('testo');
  @override
  late final GeneratedColumn<String> testo = GeneratedColumn<String>(
      'testo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> completataIl =
      GeneratedColumn<String>('completata_il', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<DateTime?>($DaFareTable.$convertercompletataIln);
  @override
  List<GeneratedColumn> get $columns => [id, testo, completataIl];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'da_fare';
  @override
  VerificationContext validateIntegrity(Insertable<RigaAttivita> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('testo')) {
      context.handle(
          _testoMeta, testo.isAcceptableOrUnknown(data['testo']!, _testoMeta));
    } else if (isInserting) {
      context.missing(_testoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaAttivita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaAttivita(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      testo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}testo'])!,
      completataIl: $DaFareTable.$convertercompletataIln.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}completata_il'])),
    );
  }

  @override
  $DaFareTable createAlias(String alias) {
    return $DaFareTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertercompletataIl =
      const DataIso();
  static TypeConverter<DateTime?, String?> $convertercompletataIln =
      NullAwareTypeConverter.wrap($convertercompletataIl);
}

class RigaAttivita extends DataClass implements Insertable<RigaAttivita> {
  final int id;
  final String testo;
  final DateTime? completataIl;
  const RigaAttivita(
      {required this.id, required this.testo, this.completataIl});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['testo'] = Variable<String>(testo);
    if (!nullToAbsent || completataIl != null) {
      map['completata_il'] = Variable<String>(
          $DaFareTable.$convertercompletataIln.toSql(completataIl));
    }
    return map;
  }

  DaFareCompanion toCompanion(bool nullToAbsent) {
    return DaFareCompanion(
      id: Value(id),
      testo: Value(testo),
      completataIl: completataIl == null && nullToAbsent
          ? const Value.absent()
          : Value(completataIl),
    );
  }

  factory RigaAttivita.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaAttivita(
      id: serializer.fromJson<int>(json['id']),
      testo: serializer.fromJson<String>(json['testo']),
      completataIl: serializer.fromJson<DateTime?>(json['completataIl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'testo': serializer.toJson<String>(testo),
      'completataIl': serializer.toJson<DateTime?>(completataIl),
    };
  }

  RigaAttivita copyWith(
          {int? id,
          String? testo,
          Value<DateTime?> completataIl = const Value.absent()}) =>
      RigaAttivita(
        id: id ?? this.id,
        testo: testo ?? this.testo,
        completataIl:
            completataIl.present ? completataIl.value : this.completataIl,
      );
  RigaAttivita copyWithCompanion(DaFareCompanion data) {
    return RigaAttivita(
      id: data.id.present ? data.id.value : this.id,
      testo: data.testo.present ? data.testo.value : this.testo,
      completataIl: data.completataIl.present
          ? data.completataIl.value
          : this.completataIl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaAttivita(')
          ..write('id: $id, ')
          ..write('testo: $testo, ')
          ..write('completataIl: $completataIl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, testo, completataIl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaAttivita &&
          other.id == this.id &&
          other.testo == this.testo &&
          other.completataIl == this.completataIl);
}

class DaFareCompanion extends UpdateCompanion<RigaAttivita> {
  final Value<int> id;
  final Value<String> testo;
  final Value<DateTime?> completataIl;
  const DaFareCompanion({
    this.id = const Value.absent(),
    this.testo = const Value.absent(),
    this.completataIl = const Value.absent(),
  });
  DaFareCompanion.insert({
    this.id = const Value.absent(),
    required String testo,
    this.completataIl = const Value.absent(),
  }) : testo = Value(testo);
  static Insertable<RigaAttivita> custom({
    Expression<int>? id,
    Expression<String>? testo,
    Expression<String>? completataIl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (testo != null) 'testo': testo,
      if (completataIl != null) 'completata_il': completataIl,
    });
  }

  DaFareCompanion copyWith(
      {Value<int>? id, Value<String>? testo, Value<DateTime?>? completataIl}) {
    return DaFareCompanion(
      id: id ?? this.id,
      testo: testo ?? this.testo,
      completataIl: completataIl ?? this.completataIl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (testo.present) {
      map['testo'] = Variable<String>(testo.value);
    }
    if (completataIl.present) {
      map['completata_il'] = Variable<String>(
          $DaFareTable.$convertercompletataIln.toSql(completataIl.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DaFareCompanion(')
          ..write('id: $id, ')
          ..write('testo: $testo, ')
          ..write('completataIl: $completataIl')
          ..write(')'))
        .toString();
  }
}

class $SeduteTable extends Sedute with TableInfo<$SeduteTable, RigaSeduta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeduteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> data =
      GeneratedColumn<String>('data', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($SeduteTable.$converterdata);
  static const VerificationMeta _sportMeta = const VerificationMeta('sport');
  @override
  late final GeneratedColumn<String> sport = GeneratedColumn<String>(
      'sport', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kmMeta = const VerificationMeta('km');
  @override
  late final GeneratedColumn<double> km = GeneratedColumn<double>(
      'km', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _minutiMeta = const VerificationMeta('minuti');
  @override
  late final GeneratedColumn<int> minuti = GeneratedColumn<int>(
      'minuti', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _faticaMeta = const VerificationMeta('fatica');
  @override
  late final GeneratedColumn<int> fatica = GeneratedColumn<int>(
      'fatica', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, data, sport, km, minuti, fatica, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sedute';
  @override
  VerificationContext validateIntegrity(Insertable<RigaSeduta> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sport')) {
      context.handle(
          _sportMeta, sport.isAcceptableOrUnknown(data['sport']!, _sportMeta));
    } else if (isInserting) {
      context.missing(_sportMeta);
    }
    if (data.containsKey('km')) {
      context.handle(_kmMeta, km.isAcceptableOrUnknown(data['km']!, _kmMeta));
    } else if (isInserting) {
      context.missing(_kmMeta);
    }
    if (data.containsKey('minuti')) {
      context.handle(_minutiMeta,
          minuti.isAcceptableOrUnknown(data['minuti']!, _minutiMeta));
    } else if (isInserting) {
      context.missing(_minutiMeta);
    }
    if (data.containsKey('fatica')) {
      context.handle(_faticaMeta,
          fatica.isAcceptableOrUnknown(data['fatica']!, _faticaMeta));
    } else if (isInserting) {
      context.missing(_faticaMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaSeduta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaSeduta(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      data: $SeduteTable.$converterdata.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!),
      sport: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sport'])!,
      km: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}km'])!,
      minuti: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}minuti'])!,
      fatica: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fatica'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
    );
  }

  @override
  $SeduteTable createAlias(String alias) {
    return $SeduteTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdata = const DataIso();
}

class RigaSeduta extends DataClass implements Insertable<RigaSeduta> {
  final int id;
  final DateTime data;
  final String sport;
  final double km;
  final int minuti;
  final int fatica;
  final String note;
  const RigaSeduta(
      {required this.id,
      required this.data,
      required this.sport,
      required this.km,
      required this.minuti,
      required this.fatica,
      required this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['data'] = Variable<String>($SeduteTable.$converterdata.toSql(data));
    }
    map['sport'] = Variable<String>(sport);
    map['km'] = Variable<double>(km);
    map['minuti'] = Variable<int>(minuti);
    map['fatica'] = Variable<int>(fatica);
    map['note'] = Variable<String>(note);
    return map;
  }

  SeduteCompanion toCompanion(bool nullToAbsent) {
    return SeduteCompanion(
      id: Value(id),
      data: Value(data),
      sport: Value(sport),
      km: Value(km),
      minuti: Value(minuti),
      fatica: Value(fatica),
      note: Value(note),
    );
  }

  factory RigaSeduta.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaSeduta(
      id: serializer.fromJson<int>(json['id']),
      data: serializer.fromJson<DateTime>(json['data']),
      sport: serializer.fromJson<String>(json['sport']),
      km: serializer.fromJson<double>(json['km']),
      minuti: serializer.fromJson<int>(json['minuti']),
      fatica: serializer.fromJson<int>(json['fatica']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'data': serializer.toJson<DateTime>(data),
      'sport': serializer.toJson<String>(sport),
      'km': serializer.toJson<double>(km),
      'minuti': serializer.toJson<int>(minuti),
      'fatica': serializer.toJson<int>(fatica),
      'note': serializer.toJson<String>(note),
    };
  }

  RigaSeduta copyWith(
          {int? id,
          DateTime? data,
          String? sport,
          double? km,
          int? minuti,
          int? fatica,
          String? note}) =>
      RigaSeduta(
        id: id ?? this.id,
        data: data ?? this.data,
        sport: sport ?? this.sport,
        km: km ?? this.km,
        minuti: minuti ?? this.minuti,
        fatica: fatica ?? this.fatica,
        note: note ?? this.note,
      );
  RigaSeduta copyWithCompanion(SeduteCompanion data) {
    return RigaSeduta(
      id: data.id.present ? data.id.value : this.id,
      data: data.data.present ? data.data.value : this.data,
      sport: data.sport.present ? data.sport.value : this.sport,
      km: data.km.present ? data.km.value : this.km,
      minuti: data.minuti.present ? data.minuti.value : this.minuti,
      fatica: data.fatica.present ? data.fatica.value : this.fatica,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaSeduta(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('sport: $sport, ')
          ..write('km: $km, ')
          ..write('minuti: $minuti, ')
          ..write('fatica: $fatica, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, data, sport, km, minuti, fatica, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaSeduta &&
          other.id == this.id &&
          other.data == this.data &&
          other.sport == this.sport &&
          other.km == this.km &&
          other.minuti == this.minuti &&
          other.fatica == this.fatica &&
          other.note == this.note);
}

class SeduteCompanion extends UpdateCompanion<RigaSeduta> {
  final Value<int> id;
  final Value<DateTime> data;
  final Value<String> sport;
  final Value<double> km;
  final Value<int> minuti;
  final Value<int> fatica;
  final Value<String> note;
  const SeduteCompanion({
    this.id = const Value.absent(),
    this.data = const Value.absent(),
    this.sport = const Value.absent(),
    this.km = const Value.absent(),
    this.minuti = const Value.absent(),
    this.fatica = const Value.absent(),
    this.note = const Value.absent(),
  });
  SeduteCompanion.insert({
    this.id = const Value.absent(),
    required DateTime data,
    required String sport,
    required double km,
    required int minuti,
    required int fatica,
    required String note,
  })  : data = Value(data),
        sport = Value(sport),
        km = Value(km),
        minuti = Value(minuti),
        fatica = Value(fatica),
        note = Value(note);
  static Insertable<RigaSeduta> custom({
    Expression<int>? id,
    Expression<String>? data,
    Expression<String>? sport,
    Expression<double>? km,
    Expression<int>? minuti,
    Expression<int>? fatica,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (data != null) 'data': data,
      if (sport != null) 'sport': sport,
      if (km != null) 'km': km,
      if (minuti != null) 'minuti': minuti,
      if (fatica != null) 'fatica': fatica,
      if (note != null) 'note': note,
    });
  }

  SeduteCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? data,
      Value<String>? sport,
      Value<double>? km,
      Value<int>? minuti,
      Value<int>? fatica,
      Value<String>? note}) {
    return SeduteCompanion(
      id: id ?? this.id,
      data: data ?? this.data,
      sport: sport ?? this.sport,
      km: km ?? this.km,
      minuti: minuti ?? this.minuti,
      fatica: fatica ?? this.fatica,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (data.present) {
      map['data'] =
          Variable<String>($SeduteTable.$converterdata.toSql(data.value));
    }
    if (sport.present) {
      map['sport'] = Variable<String>(sport.value);
    }
    if (km.present) {
      map['km'] = Variable<double>(km.value);
    }
    if (minuti.present) {
      map['minuti'] = Variable<int>(minuti.value);
    }
    if (fatica.present) {
      map['fatica'] = Variable<int>(fatica.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeduteCompanion(')
          ..write('id: $id, ')
          ..write('data: $data, ')
          ..write('sport: $sport, ')
          ..write('km: $km, ')
          ..write('minuti: $minuti, ')
          ..write('fatica: $fatica, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $EventiTable extends Eventi with TableInfo<$EventiTable, RigaEvento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> data =
      GeneratedColumn<String>('data', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<DateTime>($EventiTable.$converterdata);
  @override
  late final GeneratedColumnWithTypeConverter<TipoEvento, String> tipo =
      GeneratedColumn<String>('tipo', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<TipoEvento>($EventiTable.$convertertipo);
  @override
  List<GeneratedColumn> get $columns => [id, nome, data, tipo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'eventi';
  @override
  VerificationContext validateIntegrity(Insertable<RigaEvento> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaEvento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaEvento(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      data: $EventiTable.$converterdata.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data'])!),
      tipo: $EventiTable.$convertertipo.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!),
    );
  }

  @override
  $EventiTable createAlias(String alias) {
    return $EventiTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdata = const DataIso();
  static JsonTypeConverter2<TipoEvento, String, String> $convertertipo =
      const EnumNameConverter<TipoEvento>(TipoEvento.values);
}

class RigaEvento extends DataClass implements Insertable<RigaEvento> {
  final int id;
  final String nome;
  final DateTime data;
  final TipoEvento tipo;
  const RigaEvento(
      {required this.id,
      required this.nome,
      required this.data,
      required this.tipo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    {
      map['data'] = Variable<String>($EventiTable.$converterdata.toSql(data));
    }
    {
      map['tipo'] = Variable<String>($EventiTable.$convertertipo.toSql(tipo));
    }
    return map;
  }

  EventiCompanion toCompanion(bool nullToAbsent) {
    return EventiCompanion(
      id: Value(id),
      nome: Value(nome),
      data: Value(data),
      tipo: Value(tipo),
    );
  }

  factory RigaEvento.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaEvento(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      data: serializer.fromJson<DateTime>(json['data']),
      tipo: $EventiTable.$convertertipo
          .fromJson(serializer.fromJson<String>(json['tipo'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
      'data': serializer.toJson<DateTime>(data),
      'tipo':
          serializer.toJson<String>($EventiTable.$convertertipo.toJson(tipo)),
    };
  }

  RigaEvento copyWith(
          {int? id, String? nome, DateTime? data, TipoEvento? tipo}) =>
      RigaEvento(
        id: id ?? this.id,
        nome: nome ?? this.nome,
        data: data ?? this.data,
        tipo: tipo ?? this.tipo,
      );
  RigaEvento copyWithCompanion(EventiCompanion data) {
    return RigaEvento(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      data: data.data.present ? data.data.value : this.data,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaEvento(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('data: $data, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, data, tipo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RigaEvento &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.data == this.data &&
          other.tipo == this.tipo);
}

class EventiCompanion extends UpdateCompanion<RigaEvento> {
  final Value<int> id;
  final Value<String> nome;
  final Value<DateTime> data;
  final Value<TipoEvento> tipo;
  const EventiCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.data = const Value.absent(),
    this.tipo = const Value.absent(),
  });
  EventiCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
    required DateTime data,
    required TipoEvento tipo,
  })  : nome = Value(nome),
        data = Value(data),
        tipo = Value(tipo);
  static Insertable<RigaEvento> custom({
    Expression<int>? id,
    Expression<String>? nome,
    Expression<String>? data,
    Expression<String>? tipo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (data != null) 'data': data,
      if (tipo != null) 'tipo': tipo,
    });
  }

  EventiCompanion copyWith(
      {Value<int>? id,
      Value<String>? nome,
      Value<DateTime>? data,
      Value<TipoEvento>? tipo}) {
    return EventiCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      data: data ?? this.data,
      tipo: tipo ?? this.tipo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (data.present) {
      map['data'] =
          Variable<String>($EventiTable.$converterdata.toSql(data.value));
    }
    if (tipo.present) {
      map['tipo'] =
          Variable<String>($EventiTable.$convertertipo.toSql(tipo.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventiCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('data: $data, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }
}

class $CopieTable extends Copie with TableInfo<$CopieTable, RigaCopia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CopieTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'copie';
  @override
  VerificationContext validateIntegrity(Insertable<RigaCopia> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RigaCopia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RigaCopia(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
    );
  }

  @override
  $CopieTable createAlias(String alias) {
    return $CopieTable(attachedDatabase, alias);
  }
}

class RigaCopia extends DataClass implements Insertable<RigaCopia> {
  final int id;
  const RigaCopia({required this.id});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    return map;
  }

  CopieCompanion toCompanion(bool nullToAbsent) {
    return CopieCompanion(
      id: Value(id),
    );
  }

  factory RigaCopia.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RigaCopia(
      id: serializer.fromJson<int>(json['id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
    };
  }

  RigaCopia copyWith({int? id}) => RigaCopia(
        id: id ?? this.id,
      );
  RigaCopia copyWithCompanion(CopieCompanion data) {
    return RigaCopia(
      id: data.id.present ? data.id.value : this.id,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RigaCopia(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => id.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is RigaCopia && other.id == this.id);
}

class CopieCompanion extends UpdateCompanion<RigaCopia> {
  final Value<int> id;
  const CopieCompanion({
    this.id = const Value.absent(),
  });
  CopieCompanion.insert({
    this.id = const Value.absent(),
  });
  static Insertable<RigaCopia> custom({
    Expression<int>? id,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
    });
  }

  CopieCompanion copyWith({Value<int>? id}) {
    return CopieCompanion(
      id: id ?? this.id,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CopieCompanion(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $SchedeTable schede = $SchedeTable(this);
  late final $ProgrammazioniTable programmazioni = $ProgrammazioniTable(this);
  late final $SportSceltiTable sportScelti = $SportSceltiTable(this);
  late final $ImpegniTable impegni = $ImpegniTable(this);
  late final $AzzeramentiTable azzeramenti = $AzzeramentiTable(this);
  late final $GiorniTable giorni = $GiorniTable(this);
  late final $EserciziTable esercizi = $EserciziTable(this);
  late final $BlocchiTable blocchi = $BlocchiTable(this);
  late final $AllenamentiTable allenamenti = $AllenamentiTable(this);
  late final $EserciziFattiTable eserciziFatti = $EserciziFattiTable(this);
  late final $BlocchiFattiTable blocchiFatti = $BlocchiFattiTable(this);
  late final $CheckInSalvatiTable checkInSalvati = $CheckInSalvatiTable(this);
  late final $DaFareTable daFare = $DaFareTable(this);
  late final $SeduteTable sedute = $SeduteTable(this);
  late final $EventiTable eventi = $EventiTable(this);
  late final $CopieTable copie = $CopieTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        schede,
        programmazioni,
        sportScelti,
        impegni,
        azzeramenti,
        giorni,
        esercizi,
        blocchi,
        allenamenti,
        eserciziFatti,
        blocchiFatti,
        checkInSalvati,
        daFare,
        sedute,
        eventi,
        copie
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('giorni',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('esercizi', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('esercizi',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('blocchi', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('allenamenti',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('esercizi_fatti', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('esercizi_fatti',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('blocchi_fatti', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$SchedeTableCreateCompanionBuilder = SchedeCompanion Function({
  Value<int> id,
  required DateTime dataInizio,
  required int durataSettimane,
  Value<DateTime?> inizioScarico,
  required bool scaricoRifiutato,
  Value<String?> muscoloScarico,
  Value<DateTime?> giorniDal,
  Value<DateTime?> recuperoRifiutato,
  Value<DateTime?> cambioData,
  Value<String?> cambio,
});
typedef $$SchedeTableUpdateCompanionBuilder = SchedeCompanion Function({
  Value<int> id,
  Value<DateTime> dataInizio,
  Value<int> durataSettimane,
  Value<DateTime?> inizioScarico,
  Value<bool> scaricoRifiutato,
  Value<String?> muscoloScarico,
  Value<DateTime?> giorniDal,
  Value<DateTime?> recuperoRifiutato,
  Value<DateTime?> cambioData,
  Value<String?> cambio,
});

class $$SchedeTableFilterComposer extends Composer<_$Database, $SchedeTable> {
  $$SchedeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get dataInizio =>
      $composableBuilder(
          column: $table.dataInizio,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get durataSettimane => $composableBuilder(
      column: $table.durataSettimane,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
      get inizioScarico => $composableBuilder(
          column: $table.inizioScarico,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<bool> get scaricoRifiutato => $composableBuilder(
      column: $table.scaricoRifiutato,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get muscoloScarico => $composableBuilder(
      column: $table.muscoloScarico,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get giorniDal =>
      $composableBuilder(
          column: $table.giorniDal,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
      get recuperoRifiutato => $composableBuilder(
          column: $table.recuperoRifiutato,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get cambioData =>
      $composableBuilder(
          column: $table.cambioData,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get cambio => $composableBuilder(
      column: $table.cambio, builder: (column) => ColumnFilters(column));
}

class $$SchedeTableOrderingComposer extends Composer<_$Database, $SchedeTable> {
  $$SchedeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataInizio => $composableBuilder(
      column: $table.dataInizio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durataSettimane => $composableBuilder(
      column: $table.durataSettimane,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get inizioScarico => $composableBuilder(
      column: $table.inizioScarico,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get scaricoRifiutato => $composableBuilder(
      column: $table.scaricoRifiutato,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get muscoloScarico => $composableBuilder(
      column: $table.muscoloScarico,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get giorniDal => $composableBuilder(
      column: $table.giorniDal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recuperoRifiutato => $composableBuilder(
      column: $table.recuperoRifiutato,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cambioData => $composableBuilder(
      column: $table.cambioData, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cambio => $composableBuilder(
      column: $table.cambio, builder: (column) => ColumnOrderings(column));
}

class $$SchedeTableAnnotationComposer
    extends Composer<_$Database, $SchedeTable> {
  $$SchedeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get dataInizio =>
      $composableBuilder(
          column: $table.dataInizio, builder: (column) => column);

  GeneratedColumn<int> get durataSettimane => $composableBuilder(
      column: $table.durataSettimane, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get inizioScarico =>
      $composableBuilder(
          column: $table.inizioScarico, builder: (column) => column);

  GeneratedColumn<bool> get scaricoRifiutato => $composableBuilder(
      column: $table.scaricoRifiutato, builder: (column) => column);

  GeneratedColumn<String> get muscoloScarico => $composableBuilder(
      column: $table.muscoloScarico, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get giorniDal =>
      $composableBuilder(column: $table.giorniDal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get recuperoRifiutato =>
      $composableBuilder(
          column: $table.recuperoRifiutato, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get cambioData =>
      $composableBuilder(
          column: $table.cambioData, builder: (column) => column);

  GeneratedColumn<String> get cambio =>
      $composableBuilder(column: $table.cambio, builder: (column) => column);
}

class $$SchedeTableTableManager extends RootTableManager<
    _$Database,
    $SchedeTable,
    RigaScheda,
    $$SchedeTableFilterComposer,
    $$SchedeTableOrderingComposer,
    $$SchedeTableAnnotationComposer,
    $$SchedeTableCreateCompanionBuilder,
    $$SchedeTableUpdateCompanionBuilder,
    (RigaScheda, BaseReferences<_$Database, $SchedeTable, RigaScheda>),
    RigaScheda,
    PrefetchHooks Function()> {
  $$SchedeTableTableManager(_$Database db, $SchedeTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchedeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchedeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchedeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> dataInizio = const Value.absent(),
            Value<int> durataSettimane = const Value.absent(),
            Value<DateTime?> inizioScarico = const Value.absent(),
            Value<bool> scaricoRifiutato = const Value.absent(),
            Value<String?> muscoloScarico = const Value.absent(),
            Value<DateTime?> giorniDal = const Value.absent(),
            Value<DateTime?> recuperoRifiutato = const Value.absent(),
            Value<DateTime?> cambioData = const Value.absent(),
            Value<String?> cambio = const Value.absent(),
          }) =>
              SchedeCompanion(
            id: id,
            dataInizio: dataInizio,
            durataSettimane: durataSettimane,
            inizioScarico: inizioScarico,
            scaricoRifiutato: scaricoRifiutato,
            muscoloScarico: muscoloScarico,
            giorniDal: giorniDal,
            recuperoRifiutato: recuperoRifiutato,
            cambioData: cambioData,
            cambio: cambio,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime dataInizio,
            required int durataSettimane,
            Value<DateTime?> inizioScarico = const Value.absent(),
            required bool scaricoRifiutato,
            Value<String?> muscoloScarico = const Value.absent(),
            Value<DateTime?> giorniDal = const Value.absent(),
            Value<DateTime?> recuperoRifiutato = const Value.absent(),
            Value<DateTime?> cambioData = const Value.absent(),
            Value<String?> cambio = const Value.absent(),
          }) =>
              SchedeCompanion.insert(
            id: id,
            dataInizio: dataInizio,
            durataSettimane: durataSettimane,
            inizioScarico: inizioScarico,
            scaricoRifiutato: scaricoRifiutato,
            muscoloScarico: muscoloScarico,
            giorniDal: giorniDal,
            recuperoRifiutato: recuperoRifiutato,
            cambioData: cambioData,
            cambio: cambio,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SchedeTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SchedeTable,
    RigaScheda,
    $$SchedeTableFilterComposer,
    $$SchedeTableOrderingComposer,
    $$SchedeTableAnnotationComposer,
    $$SchedeTableCreateCompanionBuilder,
    $$SchedeTableUpdateCompanionBuilder,
    (RigaScheda, BaseReferences<_$Database, $SchedeTable, RigaScheda>),
    RigaScheda,
    PrefetchHooks Function()>;
typedef $$ProgrammazioniTableCreateCompanionBuilder = ProgrammazioniCompanion
    Function({
  required DateTime inizio,
  required int durata,
  Value<int> rowid,
});
typedef $$ProgrammazioniTableUpdateCompanionBuilder = ProgrammazioniCompanion
    Function({
  Value<DateTime> inizio,
  Value<int> durata,
  Value<int> rowid,
});

class $$ProgrammazioniTableFilterComposer
    extends Composer<_$Database, $ProgrammazioniTable> {
  $$ProgrammazioniTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get inizio =>
      $composableBuilder(
          column: $table.inizio,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get durata => $composableBuilder(
      column: $table.durata, builder: (column) => ColumnFilters(column));
}

class $$ProgrammazioniTableOrderingComposer
    extends Composer<_$Database, $ProgrammazioniTable> {
  $$ProgrammazioniTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get inizio => $composableBuilder(
      column: $table.inizio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durata => $composableBuilder(
      column: $table.durata, builder: (column) => ColumnOrderings(column));
}

class $$ProgrammazioniTableAnnotationComposer
    extends Composer<_$Database, $ProgrammazioniTable> {
  $$ProgrammazioniTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get inizio =>
      $composableBuilder(column: $table.inizio, builder: (column) => column);

  GeneratedColumn<int> get durata =>
      $composableBuilder(column: $table.durata, builder: (column) => column);
}

class $$ProgrammazioniTableTableManager extends RootTableManager<
    _$Database,
    $ProgrammazioniTable,
    RigaProgrammazione,
    $$ProgrammazioniTableFilterComposer,
    $$ProgrammazioniTableOrderingComposer,
    $$ProgrammazioniTableAnnotationComposer,
    $$ProgrammazioniTableCreateCompanionBuilder,
    $$ProgrammazioniTableUpdateCompanionBuilder,
    (
      RigaProgrammazione,
      BaseReferences<_$Database, $ProgrammazioniTable, RigaProgrammazione>
    ),
    RigaProgrammazione,
    PrefetchHooks Function()> {
  $$ProgrammazioniTableTableManager(_$Database db, $ProgrammazioniTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgrammazioniTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgrammazioniTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgrammazioniTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<DateTime> inizio = const Value.absent(),
            Value<int> durata = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgrammazioniCompanion(
            inizio: inizio,
            durata: durata,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required DateTime inizio,
            required int durata,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgrammazioniCompanion.insert(
            inizio: inizio,
            durata: durata,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProgrammazioniTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $ProgrammazioniTable,
    RigaProgrammazione,
    $$ProgrammazioniTableFilterComposer,
    $$ProgrammazioniTableOrderingComposer,
    $$ProgrammazioniTableAnnotationComposer,
    $$ProgrammazioniTableCreateCompanionBuilder,
    $$ProgrammazioniTableUpdateCompanionBuilder,
    (
      RigaProgrammazione,
      BaseReferences<_$Database, $ProgrammazioniTable, RigaProgrammazione>
    ),
    RigaProgrammazione,
    PrefetchHooks Function()>;
typedef $$SportSceltiTableCreateCompanionBuilder = SportSceltiCompanion
    Function({
  Value<int> id,
  required String sport,
});
typedef $$SportSceltiTableUpdateCompanionBuilder = SportSceltiCompanion
    Function({
  Value<int> id,
  Value<String> sport,
});

class $$SportSceltiTableFilterComposer
    extends Composer<_$Database, $SportSceltiTable> {
  $$SportSceltiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sport => $composableBuilder(
      column: $table.sport, builder: (column) => ColumnFilters(column));
}

class $$SportSceltiTableOrderingComposer
    extends Composer<_$Database, $SportSceltiTable> {
  $$SportSceltiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sport => $composableBuilder(
      column: $table.sport, builder: (column) => ColumnOrderings(column));
}

class $$SportSceltiTableAnnotationComposer
    extends Composer<_$Database, $SportSceltiTable> {
  $$SportSceltiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sport =>
      $composableBuilder(column: $table.sport, builder: (column) => column);
}

class $$SportSceltiTableTableManager extends RootTableManager<
    _$Database,
    $SportSceltiTable,
    RigaSport,
    $$SportSceltiTableFilterComposer,
    $$SportSceltiTableOrderingComposer,
    $$SportSceltiTableAnnotationComposer,
    $$SportSceltiTableCreateCompanionBuilder,
    $$SportSceltiTableUpdateCompanionBuilder,
    (RigaSport, BaseReferences<_$Database, $SportSceltiTable, RigaSport>),
    RigaSport,
    PrefetchHooks Function()> {
  $$SportSceltiTableTableManager(_$Database db, $SportSceltiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SportSceltiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SportSceltiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SportSceltiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> sport = const Value.absent(),
          }) =>
              SportSceltiCompanion(
            id: id,
            sport: sport,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String sport,
          }) =>
              SportSceltiCompanion.insert(
            id: id,
            sport: sport,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SportSceltiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SportSceltiTable,
    RigaSport,
    $$SportSceltiTableFilterComposer,
    $$SportSceltiTableOrderingComposer,
    $$SportSceltiTableAnnotationComposer,
    $$SportSceltiTableCreateCompanionBuilder,
    $$SportSceltiTableUpdateCompanionBuilder,
    (RigaSport, BaseReferences<_$Database, $SportSceltiTable, RigaSport>),
    RigaSport,
    PrefetchHooks Function()>;
typedef $$ImpegniTableCreateCompanionBuilder = ImpegniCompanion Function({
  Value<int> giornoSettimana,
  required String codice,
});
typedef $$ImpegniTableUpdateCompanionBuilder = ImpegniCompanion Function({
  Value<int> giornoSettimana,
  Value<String> codice,
});

class $$ImpegniTableFilterComposer extends Composer<_$Database, $ImpegniTable> {
  $$ImpegniTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get giornoSettimana => $composableBuilder(
      column: $table.giornoSettimana,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get codice => $composableBuilder(
      column: $table.codice, builder: (column) => ColumnFilters(column));
}

class $$ImpegniTableOrderingComposer
    extends Composer<_$Database, $ImpegniTable> {
  $$ImpegniTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get giornoSettimana => $composableBuilder(
      column: $table.giornoSettimana,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get codice => $composableBuilder(
      column: $table.codice, builder: (column) => ColumnOrderings(column));
}

class $$ImpegniTableAnnotationComposer
    extends Composer<_$Database, $ImpegniTable> {
  $$ImpegniTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get giornoSettimana => $composableBuilder(
      column: $table.giornoSettimana, builder: (column) => column);

  GeneratedColumn<String> get codice =>
      $composableBuilder(column: $table.codice, builder: (column) => column);
}

class $$ImpegniTableTableManager extends RootTableManager<
    _$Database,
    $ImpegniTable,
    RigaImpegno,
    $$ImpegniTableFilterComposer,
    $$ImpegniTableOrderingComposer,
    $$ImpegniTableAnnotationComposer,
    $$ImpegniTableCreateCompanionBuilder,
    $$ImpegniTableUpdateCompanionBuilder,
    (RigaImpegno, BaseReferences<_$Database, $ImpegniTable, RigaImpegno>),
    RigaImpegno,
    PrefetchHooks Function()> {
  $$ImpegniTableTableManager(_$Database db, $ImpegniTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImpegniTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImpegniTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImpegniTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> giornoSettimana = const Value.absent(),
            Value<String> codice = const Value.absent(),
          }) =>
              ImpegniCompanion(
            giornoSettimana: giornoSettimana,
            codice: codice,
          ),
          createCompanionCallback: ({
            Value<int> giornoSettimana = const Value.absent(),
            required String codice,
          }) =>
              ImpegniCompanion.insert(
            giornoSettimana: giornoSettimana,
            codice: codice,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ImpegniTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $ImpegniTable,
    RigaImpegno,
    $$ImpegniTableFilterComposer,
    $$ImpegniTableOrderingComposer,
    $$ImpegniTableAnnotationComposer,
    $$ImpegniTableCreateCompanionBuilder,
    $$ImpegniTableUpdateCompanionBuilder,
    (RigaImpegno, BaseReferences<_$Database, $ImpegniTable, RigaImpegno>),
    RigaImpegno,
    PrefetchHooks Function()>;
typedef $$AzzeramentiTableCreateCompanionBuilder = AzzeramentiCompanion
    Function({
  required String muscolo,
  required DateTime data,
  Value<int> rowid,
});
typedef $$AzzeramentiTableUpdateCompanionBuilder = AzzeramentiCompanion
    Function({
  Value<String> muscolo,
  Value<DateTime> data,
  Value<int> rowid,
});

class $$AzzeramentiTableFilterComposer
    extends Composer<_$Database, $AzzeramentiTable> {
  $$AzzeramentiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get muscolo => $composableBuilder(
      column: $table.muscolo, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$AzzeramentiTableOrderingComposer
    extends Composer<_$Database, $AzzeramentiTable> {
  $$AzzeramentiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get muscolo => $composableBuilder(
      column: $table.muscolo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));
}

class $$AzzeramentiTableAnnotationComposer
    extends Composer<_$Database, $AzzeramentiTable> {
  $$AzzeramentiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get muscolo =>
      $composableBuilder(column: $table.muscolo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$AzzeramentiTableTableManager extends RootTableManager<
    _$Database,
    $AzzeramentiTable,
    RigaAzzeramento,
    $$AzzeramentiTableFilterComposer,
    $$AzzeramentiTableOrderingComposer,
    $$AzzeramentiTableAnnotationComposer,
    $$AzzeramentiTableCreateCompanionBuilder,
    $$AzzeramentiTableUpdateCompanionBuilder,
    (
      RigaAzzeramento,
      BaseReferences<_$Database, $AzzeramentiTable, RigaAzzeramento>
    ),
    RigaAzzeramento,
    PrefetchHooks Function()> {
  $$AzzeramentiTableTableManager(_$Database db, $AzzeramentiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AzzeramentiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AzzeramentiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AzzeramentiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> muscolo = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AzzeramentiCompanion(
            muscolo: muscolo,
            data: data,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String muscolo,
            required DateTime data,
            Value<int> rowid = const Value.absent(),
          }) =>
              AzzeramentiCompanion.insert(
            muscolo: muscolo,
            data: data,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AzzeramentiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $AzzeramentiTable,
    RigaAzzeramento,
    $$AzzeramentiTableFilterComposer,
    $$AzzeramentiTableOrderingComposer,
    $$AzzeramentiTableAnnotationComposer,
    $$AzzeramentiTableCreateCompanionBuilder,
    $$AzzeramentiTableUpdateCompanionBuilder,
    (
      RigaAzzeramento,
      BaseReferences<_$Database, $AzzeramentiTable, RigaAzzeramento>
    ),
    RigaAzzeramento,
    PrefetchHooks Function()>;
typedef $$GiorniTableCreateCompanionBuilder = GiorniCompanion Function({
  Value<int> id,
  required String nome,
  required String tipo,
});
typedef $$GiorniTableUpdateCompanionBuilder = GiorniCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<String> tipo,
});

final class $$GiorniTableReferences
    extends BaseReferences<_$Database, $GiorniTable, RigaGiorno> {
  $$GiorniTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EserciziTable, List<RigaEsercizio>>
      _eserciziRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
          db.esercizi,
          aliasName: $_aliasNameGenerator(db.giorni.id, db.esercizi.giorno));

  $$EserciziTableProcessedTableManager get eserciziRefs {
    final manager = $$EserciziTableTableManager($_db, $_db.esercizi)
        .filter((f) => f.giorno.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_eserciziRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$GiorniTableFilterComposer extends Composer<_$Database, $GiorniTable> {
  $$GiorniTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnFilters(column));

  Expression<bool> eserciziRefs(
      Expression<bool> Function($$EserciziTableFilterComposer f) f) {
    final $$EserciziTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.esercizi,
        getReferencedColumn: (t) => t.giorno,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziTableFilterComposer(
              $db: $db,
              $table: $db.esercizi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GiorniTableOrderingComposer extends Composer<_$Database, $GiorniTable> {
  $$GiorniTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));
}

class $$GiorniTableAnnotationComposer
    extends Composer<_$Database, $GiorniTable> {
  $$GiorniTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  Expression<T> eserciziRefs<T extends Object>(
      Expression<T> Function($$EserciziTableAnnotationComposer a) f) {
    final $$EserciziTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.esercizi,
        getReferencedColumn: (t) => t.giorno,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziTableAnnotationComposer(
              $db: $db,
              $table: $db.esercizi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$GiorniTableTableManager extends RootTableManager<
    _$Database,
    $GiorniTable,
    RigaGiorno,
    $$GiorniTableFilterComposer,
    $$GiorniTableOrderingComposer,
    $$GiorniTableAnnotationComposer,
    $$GiorniTableCreateCompanionBuilder,
    $$GiorniTableUpdateCompanionBuilder,
    (RigaGiorno, $$GiorniTableReferences),
    RigaGiorno,
    PrefetchHooks Function({bool eserciziRefs})> {
  $$GiorniTableTableManager(_$Database db, $GiorniTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GiorniTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GiorniTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GiorniTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String> tipo = const Value.absent(),
          }) =>
              GiorniCompanion(
            id: id,
            nome: nome,
            tipo: tipo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nome,
            required String tipo,
          }) =>
              GiorniCompanion.insert(
            id: id,
            nome: nome,
            tipo: tipo,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$GiorniTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({eserciziRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (eserciziRefs) db.esercizi],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (eserciziRefs)
                    await $_getPrefetchedData<RigaGiorno, $GiorniTable,
                            RigaEsercizio>(
                        currentTable: table,
                        referencedTable:
                            $$GiorniTableReferences._eserciziRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$GiorniTableReferences(db, table, p0).eserciziRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.giorno == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$GiorniTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $GiorniTable,
    RigaGiorno,
    $$GiorniTableFilterComposer,
    $$GiorniTableOrderingComposer,
    $$GiorniTableAnnotationComposer,
    $$GiorniTableCreateCompanionBuilder,
    $$GiorniTableUpdateCompanionBuilder,
    (RigaGiorno, $$GiorniTableReferences),
    RigaGiorno,
    PrefetchHooks Function({bool eserciziRefs})>;
typedef $$EserciziTableCreateCompanionBuilder = EserciziCompanion Function({
  Value<int> id,
  required int giorno,
  required String nome,
  required String note,
  required List<String> muscoli,
  required bool multiarticolare,
});
typedef $$EserciziTableUpdateCompanionBuilder = EserciziCompanion Function({
  Value<int> id,
  Value<int> giorno,
  Value<String> nome,
  Value<String> note,
  Value<List<String>> muscoli,
  Value<bool> multiarticolare,
});

final class $$EserciziTableReferences
    extends BaseReferences<_$Database, $EserciziTable, RigaEsercizio> {
  $$EserciziTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GiorniTable _giornoTable(_$Database db) => db.giorni
      .createAlias($_aliasNameGenerator(db.esercizi.giorno, db.giorni.id));

  $$GiorniTableProcessedTableManager get giorno {
    final $_column = $_itemColumn<int>('giorno')!;

    final manager = $$GiorniTableTableManager($_db, $_db.giorni)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_giornoTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$BlocchiTable, List<RigaBlocco>> _blocchiRefsTable(
          _$Database db) =>
      MultiTypedResultKey.fromTable(db.blocchi,
          aliasName:
              $_aliasNameGenerator(db.esercizi.id, db.blocchi.esercizio));

  $$BlocchiTableProcessedTableManager get blocchiRefs {
    final manager = $$BlocchiTableTableManager($_db, $_db.blocchi)
        .filter((f) => f.esercizio.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_blocchiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EserciziTableFilterComposer
    extends Composer<_$Database, $EserciziTable> {
  $$EserciziTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
      get muscoli => $composableBuilder(
          column: $table.muscoli,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<bool> get multiarticolare => $composableBuilder(
      column: $table.multiarticolare,
      builder: (column) => ColumnFilters(column));

  $$GiorniTableFilterComposer get giorno {
    final $$GiorniTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.giorno,
        referencedTable: $db.giorni,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GiorniTableFilterComposer(
              $db: $db,
              $table: $db.giorni,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> blocchiRefs(
      Expression<bool> Function($$BlocchiTableFilterComposer f) f) {
    final $$BlocchiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blocchi,
        getReferencedColumn: (t) => t.esercizio,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlocchiTableFilterComposer(
              $db: $db,
              $table: $db.blocchi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EserciziTableOrderingComposer
    extends Composer<_$Database, $EserciziTable> {
  $$EserciziTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get muscoli => $composableBuilder(
      column: $table.muscoli, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get multiarticolare => $composableBuilder(
      column: $table.multiarticolare,
      builder: (column) => ColumnOrderings(column));

  $$GiorniTableOrderingComposer get giorno {
    final $$GiorniTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.giorno,
        referencedTable: $db.giorni,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GiorniTableOrderingComposer(
              $db: $db,
              $table: $db.giorni,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EserciziTableAnnotationComposer
    extends Composer<_$Database, $EserciziTable> {
  $$EserciziTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get muscoli =>
      $composableBuilder(column: $table.muscoli, builder: (column) => column);

  GeneratedColumn<bool> get multiarticolare => $composableBuilder(
      column: $table.multiarticolare, builder: (column) => column);

  $$GiorniTableAnnotationComposer get giorno {
    final $$GiorniTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.giorno,
        referencedTable: $db.giorni,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GiorniTableAnnotationComposer(
              $db: $db,
              $table: $db.giorni,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> blocchiRefs<T extends Object>(
      Expression<T> Function($$BlocchiTableAnnotationComposer a) f) {
    final $$BlocchiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blocchi,
        getReferencedColumn: (t) => t.esercizio,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlocchiTableAnnotationComposer(
              $db: $db,
              $table: $db.blocchi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EserciziTableTableManager extends RootTableManager<
    _$Database,
    $EserciziTable,
    RigaEsercizio,
    $$EserciziTableFilterComposer,
    $$EserciziTableOrderingComposer,
    $$EserciziTableAnnotationComposer,
    $$EserciziTableCreateCompanionBuilder,
    $$EserciziTableUpdateCompanionBuilder,
    (RigaEsercizio, $$EserciziTableReferences),
    RigaEsercizio,
    PrefetchHooks Function({bool giorno, bool blocchiRefs})> {
  $$EserciziTableTableManager(_$Database db, $EserciziTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EserciziTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EserciziTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EserciziTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> giorno = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<List<String>> muscoli = const Value.absent(),
            Value<bool> multiarticolare = const Value.absent(),
          }) =>
              EserciziCompanion(
            id: id,
            giorno: giorno,
            nome: nome,
            note: note,
            muscoli: muscoli,
            multiarticolare: multiarticolare,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int giorno,
            required String nome,
            required String note,
            required List<String> muscoli,
            required bool multiarticolare,
          }) =>
              EserciziCompanion.insert(
            id: id,
            giorno: giorno,
            nome: nome,
            note: note,
            muscoli: muscoli,
            multiarticolare: multiarticolare,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$EserciziTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({giorno = false, blocchiRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (blocchiRefs) db.blocchi],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (giorno) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.giorno,
                    referencedTable: $$EserciziTableReferences._giornoTable(db),
                    referencedColumn:
                        $$EserciziTableReferences._giornoTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (blocchiRefs)
                    await $_getPrefetchedData<RigaEsercizio, $EserciziTable,
                            RigaBlocco>(
                        currentTable: table,
                        referencedTable:
                            $$EserciziTableReferences._blocchiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EserciziTableReferences(db, table, p0)
                                .blocchiRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.esercizio == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EserciziTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $EserciziTable,
    RigaEsercizio,
    $$EserciziTableFilterComposer,
    $$EserciziTableOrderingComposer,
    $$EserciziTableAnnotationComposer,
    $$EserciziTableCreateCompanionBuilder,
    $$EserciziTableUpdateCompanionBuilder,
    (RigaEsercizio, $$EserciziTableReferences),
    RigaEsercizio,
    PrefetchHooks Function({bool giorno, bool blocchiRefs})>;
typedef $$BlocchiTableCreateCompanionBuilder = BlocchiCompanion Function({
  Value<int> id,
  required int esercizio,
  required int serie,
  required int ripetizioni,
  required double carico,
});
typedef $$BlocchiTableUpdateCompanionBuilder = BlocchiCompanion Function({
  Value<int> id,
  Value<int> esercizio,
  Value<int> serie,
  Value<int> ripetizioni,
  Value<double> carico,
});

final class $$BlocchiTableReferences
    extends BaseReferences<_$Database, $BlocchiTable, RigaBlocco> {
  $$BlocchiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EserciziTable _esercizioTable(_$Database db) => db.esercizi
      .createAlias($_aliasNameGenerator(db.blocchi.esercizio, db.esercizi.id));

  $$EserciziTableProcessedTableManager get esercizio {
    final $_column = $_itemColumn<int>('esercizio')!;

    final manager = $$EserciziTableTableManager($_db, $_db.esercizi)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_esercizioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$BlocchiTableFilterComposer extends Composer<_$Database, $BlocchiTable> {
  $$BlocchiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serie => $composableBuilder(
      column: $table.serie, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ripetizioni => $composableBuilder(
      column: $table.ripetizioni, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get carico => $composableBuilder(
      column: $table.carico, builder: (column) => ColumnFilters(column));

  $$EserciziTableFilterComposer get esercizio {
    final $$EserciziTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.esercizi,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziTableFilterComposer(
              $db: $db,
              $table: $db.esercizi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiTableOrderingComposer
    extends Composer<_$Database, $BlocchiTable> {
  $$BlocchiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serie => $composableBuilder(
      column: $table.serie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ripetizioni => $composableBuilder(
      column: $table.ripetizioni, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get carico => $composableBuilder(
      column: $table.carico, builder: (column) => ColumnOrderings(column));

  $$EserciziTableOrderingComposer get esercizio {
    final $$EserciziTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.esercizi,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziTableOrderingComposer(
              $db: $db,
              $table: $db.esercizi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiTableAnnotationComposer
    extends Composer<_$Database, $BlocchiTable> {
  $$BlocchiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get serie =>
      $composableBuilder(column: $table.serie, builder: (column) => column);

  GeneratedColumn<int> get ripetizioni => $composableBuilder(
      column: $table.ripetizioni, builder: (column) => column);

  GeneratedColumn<double> get carico =>
      $composableBuilder(column: $table.carico, builder: (column) => column);

  $$EserciziTableAnnotationComposer get esercizio {
    final $$EserciziTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.esercizi,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziTableAnnotationComposer(
              $db: $db,
              $table: $db.esercizi,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiTableTableManager extends RootTableManager<
    _$Database,
    $BlocchiTable,
    RigaBlocco,
    $$BlocchiTableFilterComposer,
    $$BlocchiTableOrderingComposer,
    $$BlocchiTableAnnotationComposer,
    $$BlocchiTableCreateCompanionBuilder,
    $$BlocchiTableUpdateCompanionBuilder,
    (RigaBlocco, $$BlocchiTableReferences),
    RigaBlocco,
    PrefetchHooks Function({bool esercizio})> {
  $$BlocchiTableTableManager(_$Database db, $BlocchiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlocchiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlocchiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlocchiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> esercizio = const Value.absent(),
            Value<int> serie = const Value.absent(),
            Value<int> ripetizioni = const Value.absent(),
            Value<double> carico = const Value.absent(),
          }) =>
              BlocchiCompanion(
            id: id,
            esercizio: esercizio,
            serie: serie,
            ripetizioni: ripetizioni,
            carico: carico,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int esercizio,
            required int serie,
            required int ripetizioni,
            required double carico,
          }) =>
              BlocchiCompanion.insert(
            id: id,
            esercizio: esercizio,
            serie: serie,
            ripetizioni: ripetizioni,
            carico: carico,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$BlocchiTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({esercizio = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (esercizio) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.esercizio,
                    referencedTable:
                        $$BlocchiTableReferences._esercizioTable(db),
                    referencedColumn:
                        $$BlocchiTableReferences._esercizioTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$BlocchiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $BlocchiTable,
    RigaBlocco,
    $$BlocchiTableFilterComposer,
    $$BlocchiTableOrderingComposer,
    $$BlocchiTableAnnotationComposer,
    $$BlocchiTableCreateCompanionBuilder,
    $$BlocchiTableUpdateCompanionBuilder,
    (RigaBlocco, $$BlocchiTableReferences),
    RigaBlocco,
    PrefetchHooks Function({bool esercizio})>;
typedef $$AllenamentiTableCreateCompanionBuilder = AllenamentiCompanion
    Function({
  Value<int> id,
  required DateTime data,
  required String nomeGiorno,
  required bool diScarico,
  required bool bozza,
});
typedef $$AllenamentiTableUpdateCompanionBuilder = AllenamentiCompanion
    Function({
  Value<int> id,
  Value<DateTime> data,
  Value<String> nomeGiorno,
  Value<bool> diScarico,
  Value<bool> bozza,
});

final class $$AllenamentiTableReferences
    extends BaseReferences<_$Database, $AllenamentiTable, RigaAllenamento> {
  $$AllenamentiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EserciziFattiTable, List<RigaEsercizioFatto>>
      _eserciziFattiRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.eserciziFatti,
              aliasName: $_aliasNameGenerator(
                  db.allenamenti.id, db.eserciziFatti.allenamento));

  $$EserciziFattiTableProcessedTableManager get eserciziFattiRefs {
    final manager = $$EserciziFattiTableTableManager($_db, $_db.eserciziFatti)
        .filter((f) => f.allenamento.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_eserciziFattiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AllenamentiTableFilterComposer
    extends Composer<_$Database, $AllenamentiTable> {
  $$AllenamentiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get nomeGiorno => $composableBuilder(
      column: $table.nomeGiorno, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get diScarico => $composableBuilder(
      column: $table.diScarico, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get bozza => $composableBuilder(
      column: $table.bozza, builder: (column) => ColumnFilters(column));

  Expression<bool> eserciziFattiRefs(
      Expression<bool> Function($$EserciziFattiTableFilterComposer f) f) {
    final $$EserciziFattiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.eserciziFatti,
        getReferencedColumn: (t) => t.allenamento,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziFattiTableFilterComposer(
              $db: $db,
              $table: $db.eserciziFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AllenamentiTableOrderingComposer
    extends Composer<_$Database, $AllenamentiTable> {
  $$AllenamentiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nomeGiorno => $composableBuilder(
      column: $table.nomeGiorno, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get diScarico => $composableBuilder(
      column: $table.diScarico, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get bozza => $composableBuilder(
      column: $table.bozza, builder: (column) => ColumnOrderings(column));
}

class $$AllenamentiTableAnnotationComposer
    extends Composer<_$Database, $AllenamentiTable> {
  $$AllenamentiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get nomeGiorno => $composableBuilder(
      column: $table.nomeGiorno, builder: (column) => column);

  GeneratedColumn<bool> get diScarico =>
      $composableBuilder(column: $table.diScarico, builder: (column) => column);

  GeneratedColumn<bool> get bozza =>
      $composableBuilder(column: $table.bozza, builder: (column) => column);

  Expression<T> eserciziFattiRefs<T extends Object>(
      Expression<T> Function($$EserciziFattiTableAnnotationComposer a) f) {
    final $$EserciziFattiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.eserciziFatti,
        getReferencedColumn: (t) => t.allenamento,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziFattiTableAnnotationComposer(
              $db: $db,
              $table: $db.eserciziFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AllenamentiTableTableManager extends RootTableManager<
    _$Database,
    $AllenamentiTable,
    RigaAllenamento,
    $$AllenamentiTableFilterComposer,
    $$AllenamentiTableOrderingComposer,
    $$AllenamentiTableAnnotationComposer,
    $$AllenamentiTableCreateCompanionBuilder,
    $$AllenamentiTableUpdateCompanionBuilder,
    (RigaAllenamento, $$AllenamentiTableReferences),
    RigaAllenamento,
    PrefetchHooks Function({bool eserciziFattiRefs})> {
  $$AllenamentiTableTableManager(_$Database db, $AllenamentiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllenamentiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllenamentiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AllenamentiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<String> nomeGiorno = const Value.absent(),
            Value<bool> diScarico = const Value.absent(),
            Value<bool> bozza = const Value.absent(),
          }) =>
              AllenamentiCompanion(
            id: id,
            data: data,
            nomeGiorno: nomeGiorno,
            diScarico: diScarico,
            bozza: bozza,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime data,
            required String nomeGiorno,
            required bool diScarico,
            required bool bozza,
          }) =>
              AllenamentiCompanion.insert(
            id: id,
            data: data,
            nomeGiorno: nomeGiorno,
            diScarico: diScarico,
            bozza: bozza,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AllenamentiTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({eserciziFattiRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (eserciziFattiRefs) db.eserciziFatti
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (eserciziFattiRefs)
                    await $_getPrefetchedData<RigaAllenamento,
                            $AllenamentiTable, RigaEsercizioFatto>(
                        currentTable: table,
                        referencedTable: $$AllenamentiTableReferences
                            ._eserciziFattiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AllenamentiTableReferences(db, table, p0)
                                .eserciziFattiRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.allenamento == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AllenamentiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $AllenamentiTable,
    RigaAllenamento,
    $$AllenamentiTableFilterComposer,
    $$AllenamentiTableOrderingComposer,
    $$AllenamentiTableAnnotationComposer,
    $$AllenamentiTableCreateCompanionBuilder,
    $$AllenamentiTableUpdateCompanionBuilder,
    (RigaAllenamento, $$AllenamentiTableReferences),
    RigaAllenamento,
    PrefetchHooks Function({bool eserciziFattiRefs})>;
typedef $$EserciziFattiTableCreateCompanionBuilder = EserciziFattiCompanion
    Function({
  Value<int> id,
  required int allenamento,
  required String nome,
  required bool aumenta,
  required bool diScarico,
  Value<String> note,
  Value<String> alPostoDi,
});
typedef $$EserciziFattiTableUpdateCompanionBuilder = EserciziFattiCompanion
    Function({
  Value<int> id,
  Value<int> allenamento,
  Value<String> nome,
  Value<bool> aumenta,
  Value<bool> diScarico,
  Value<String> note,
  Value<String> alPostoDi,
});

final class $$EserciziFattiTableReferences extends BaseReferences<_$Database,
    $EserciziFattiTable, RigaEsercizioFatto> {
  $$EserciziFattiTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AllenamentiTable _allenamentoTable(_$Database db) =>
      db.allenamenti.createAlias($_aliasNameGenerator(
          db.eserciziFatti.allenamento, db.allenamenti.id));

  $$AllenamentiTableProcessedTableManager get allenamento {
    final $_column = $_itemColumn<int>('allenamento')!;

    final manager = $$AllenamentiTableTableManager($_db, $_db.allenamenti)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_allenamentoTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$BlocchiFattiTable, List<RigaBloccoFatto>>
      _blocchiFattiRefsTable(_$Database db) =>
          MultiTypedResultKey.fromTable(db.blocchiFatti,
              aliasName: $_aliasNameGenerator(
                  db.eserciziFatti.id, db.blocchiFatti.esercizio));

  $$BlocchiFattiTableProcessedTableManager get blocchiFattiRefs {
    final manager = $$BlocchiFattiTableTableManager($_db, $_db.blocchiFatti)
        .filter((f) => f.esercizio.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_blocchiFattiRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$EserciziFattiTableFilterComposer
    extends Composer<_$Database, $EserciziFattiTable> {
  $$EserciziFattiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get aumenta => $composableBuilder(
      column: $table.aumenta, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get diScarico => $composableBuilder(
      column: $table.diScarico, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alPostoDi => $composableBuilder(
      column: $table.alPostoDi, builder: (column) => ColumnFilters(column));

  $$AllenamentiTableFilterComposer get allenamento {
    final $$AllenamentiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.allenamento,
        referencedTable: $db.allenamenti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AllenamentiTableFilterComposer(
              $db: $db,
              $table: $db.allenamenti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> blocchiFattiRefs(
      Expression<bool> Function($$BlocchiFattiTableFilterComposer f) f) {
    final $$BlocchiFattiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blocchiFatti,
        getReferencedColumn: (t) => t.esercizio,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlocchiFattiTableFilterComposer(
              $db: $db,
              $table: $db.blocchiFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EserciziFattiTableOrderingComposer
    extends Composer<_$Database, $EserciziFattiTable> {
  $$EserciziFattiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get aumenta => $composableBuilder(
      column: $table.aumenta, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get diScarico => $composableBuilder(
      column: $table.diScarico, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alPostoDi => $composableBuilder(
      column: $table.alPostoDi, builder: (column) => ColumnOrderings(column));

  $$AllenamentiTableOrderingComposer get allenamento {
    final $$AllenamentiTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.allenamento,
        referencedTable: $db.allenamenti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AllenamentiTableOrderingComposer(
              $db: $db,
              $table: $db.allenamenti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EserciziFattiTableAnnotationComposer
    extends Composer<_$Database, $EserciziFattiTable> {
  $$EserciziFattiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<bool> get aumenta =>
      $composableBuilder(column: $table.aumenta, builder: (column) => column);

  GeneratedColumn<bool> get diScarico =>
      $composableBuilder(column: $table.diScarico, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get alPostoDi =>
      $composableBuilder(column: $table.alPostoDi, builder: (column) => column);

  $$AllenamentiTableAnnotationComposer get allenamento {
    final $$AllenamentiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.allenamento,
        referencedTable: $db.allenamenti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AllenamentiTableAnnotationComposer(
              $db: $db,
              $table: $db.allenamenti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> blocchiFattiRefs<T extends Object>(
      Expression<T> Function($$BlocchiFattiTableAnnotationComposer a) f) {
    final $$BlocchiFattiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blocchiFatti,
        getReferencedColumn: (t) => t.esercizio,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BlocchiFattiTableAnnotationComposer(
              $db: $db,
              $table: $db.blocchiFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$EserciziFattiTableTableManager extends RootTableManager<
    _$Database,
    $EserciziFattiTable,
    RigaEsercizioFatto,
    $$EserciziFattiTableFilterComposer,
    $$EserciziFattiTableOrderingComposer,
    $$EserciziFattiTableAnnotationComposer,
    $$EserciziFattiTableCreateCompanionBuilder,
    $$EserciziFattiTableUpdateCompanionBuilder,
    (RigaEsercizioFatto, $$EserciziFattiTableReferences),
    RigaEsercizioFatto,
    PrefetchHooks Function({bool allenamento, bool blocchiFattiRefs})> {
  $$EserciziFattiTableTableManager(_$Database db, $EserciziFattiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EserciziFattiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EserciziFattiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EserciziFattiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> allenamento = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<bool> aumenta = const Value.absent(),
            Value<bool> diScarico = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<String> alPostoDi = const Value.absent(),
          }) =>
              EserciziFattiCompanion(
            id: id,
            allenamento: allenamento,
            nome: nome,
            aumenta: aumenta,
            diScarico: diScarico,
            note: note,
            alPostoDi: alPostoDi,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int allenamento,
            required String nome,
            required bool aumenta,
            required bool diScarico,
            Value<String> note = const Value.absent(),
            Value<String> alPostoDi = const Value.absent(),
          }) =>
              EserciziFattiCompanion.insert(
            id: id,
            allenamento: allenamento,
            nome: nome,
            aumenta: aumenta,
            diScarico: diScarico,
            note: note,
            alPostoDi: alPostoDi,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$EserciziFattiTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {allenamento = false, blocchiFattiRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (blocchiFattiRefs) db.blocchiFatti],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (allenamento) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.allenamento,
                    referencedTable:
                        $$EserciziFattiTableReferences._allenamentoTable(db),
                    referencedColumn:
                        $$EserciziFattiTableReferences._allenamentoTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (blocchiFattiRefs)
                    await $_getPrefetchedData<RigaEsercizioFatto,
                            $EserciziFattiTable, RigaBloccoFatto>(
                        currentTable: table,
                        referencedTable: $$EserciziFattiTableReferences
                            ._blocchiFattiRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$EserciziFattiTableReferences(db, table, p0)
                                .blocchiFattiRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.esercizio == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$EserciziFattiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $EserciziFattiTable,
    RigaEsercizioFatto,
    $$EserciziFattiTableFilterComposer,
    $$EserciziFattiTableOrderingComposer,
    $$EserciziFattiTableAnnotationComposer,
    $$EserciziFattiTableCreateCompanionBuilder,
    $$EserciziFattiTableUpdateCompanionBuilder,
    (RigaEsercizioFatto, $$EserciziFattiTableReferences),
    RigaEsercizioFatto,
    PrefetchHooks Function({bool allenamento, bool blocchiFattiRefs})>;
typedef $$BlocchiFattiTableCreateCompanionBuilder = BlocchiFattiCompanion
    Function({
  Value<int> id,
  required int esercizio,
  required double carico,
  required int ripetizioniPreviste,
  required List<int> ripetizioniFatte,
});
typedef $$BlocchiFattiTableUpdateCompanionBuilder = BlocchiFattiCompanion
    Function({
  Value<int> id,
  Value<int> esercizio,
  Value<double> carico,
  Value<int> ripetizioniPreviste,
  Value<List<int>> ripetizioniFatte,
});

final class $$BlocchiFattiTableReferences
    extends BaseReferences<_$Database, $BlocchiFattiTable, RigaBloccoFatto> {
  $$BlocchiFattiTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EserciziFattiTable _esercizioTable(_$Database db) =>
      db.eserciziFatti.createAlias(
          $_aliasNameGenerator(db.blocchiFatti.esercizio, db.eserciziFatti.id));

  $$EserciziFattiTableProcessedTableManager get esercizio {
    final $_column = $_itemColumn<int>('esercizio')!;

    final manager = $$EserciziFattiTableTableManager($_db, $_db.eserciziFatti)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_esercizioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$BlocchiFattiTableFilterComposer
    extends Composer<_$Database, $BlocchiFattiTable> {
  $$BlocchiFattiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get carico => $composableBuilder(
      column: $table.carico, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ripetizioniPreviste => $composableBuilder(
      column: $table.ripetizioniPreviste,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
      get ripetizioniFatte => $composableBuilder(
          column: $table.ripetizioniFatte,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  $$EserciziFattiTableFilterComposer get esercizio {
    final $$EserciziFattiTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.eserciziFatti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziFattiTableFilterComposer(
              $db: $db,
              $table: $db.eserciziFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiFattiTableOrderingComposer
    extends Composer<_$Database, $BlocchiFattiTable> {
  $$BlocchiFattiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get carico => $composableBuilder(
      column: $table.carico, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ripetizioniPreviste => $composableBuilder(
      column: $table.ripetizioniPreviste,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ripetizioniFatte => $composableBuilder(
      column: $table.ripetizioniFatte,
      builder: (column) => ColumnOrderings(column));

  $$EserciziFattiTableOrderingComposer get esercizio {
    final $$EserciziFattiTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.eserciziFatti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziFattiTableOrderingComposer(
              $db: $db,
              $table: $db.eserciziFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiFattiTableAnnotationComposer
    extends Composer<_$Database, $BlocchiFattiTable> {
  $$BlocchiFattiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get carico =>
      $composableBuilder(column: $table.carico, builder: (column) => column);

  GeneratedColumn<int> get ripetizioniPreviste => $composableBuilder(
      column: $table.ripetizioniPreviste, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<int>, String> get ripetizioniFatte =>
      $composableBuilder(
          column: $table.ripetizioniFatte, builder: (column) => column);

  $$EserciziFattiTableAnnotationComposer get esercizio {
    final $$EserciziFattiTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.esercizio,
        referencedTable: $db.eserciziFatti,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EserciziFattiTableAnnotationComposer(
              $db: $db,
              $table: $db.eserciziFatti,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$BlocchiFattiTableTableManager extends RootTableManager<
    _$Database,
    $BlocchiFattiTable,
    RigaBloccoFatto,
    $$BlocchiFattiTableFilterComposer,
    $$BlocchiFattiTableOrderingComposer,
    $$BlocchiFattiTableAnnotationComposer,
    $$BlocchiFattiTableCreateCompanionBuilder,
    $$BlocchiFattiTableUpdateCompanionBuilder,
    (RigaBloccoFatto, $$BlocchiFattiTableReferences),
    RigaBloccoFatto,
    PrefetchHooks Function({bool esercizio})> {
  $$BlocchiFattiTableTableManager(_$Database db, $BlocchiFattiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlocchiFattiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlocchiFattiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlocchiFattiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> esercizio = const Value.absent(),
            Value<double> carico = const Value.absent(),
            Value<int> ripetizioniPreviste = const Value.absent(),
            Value<List<int>> ripetizioniFatte = const Value.absent(),
          }) =>
              BlocchiFattiCompanion(
            id: id,
            esercizio: esercizio,
            carico: carico,
            ripetizioniPreviste: ripetizioniPreviste,
            ripetizioniFatte: ripetizioniFatte,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int esercizio,
            required double carico,
            required int ripetizioniPreviste,
            required List<int> ripetizioniFatte,
          }) =>
              BlocchiFattiCompanion.insert(
            id: id,
            esercizio: esercizio,
            carico: carico,
            ripetizioniPreviste: ripetizioniPreviste,
            ripetizioniFatte: ripetizioniFatte,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$BlocchiFattiTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({esercizio = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (esercizio) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.esercizio,
                    referencedTable:
                        $$BlocchiFattiTableReferences._esercizioTable(db),
                    referencedColumn:
                        $$BlocchiFattiTableReferences._esercizioTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$BlocchiFattiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $BlocchiFattiTable,
    RigaBloccoFatto,
    $$BlocchiFattiTableFilterComposer,
    $$BlocchiFattiTableOrderingComposer,
    $$BlocchiFattiTableAnnotationComposer,
    $$BlocchiFattiTableCreateCompanionBuilder,
    $$BlocchiFattiTableUpdateCompanionBuilder,
    (RigaBloccoFatto, $$BlocchiFattiTableReferences),
    RigaBloccoFatto,
    PrefetchHooks Function({bool esercizio})>;
typedef $$CheckInSalvatiTableCreateCompanionBuilder = CheckInSalvatiCompanion
    Function({
  Value<int> id,
  required DateTime data,
  required int sensazione,
  required List<String> muscoliDoloranti,
});
typedef $$CheckInSalvatiTableUpdateCompanionBuilder = CheckInSalvatiCompanion
    Function({
  Value<int> id,
  Value<DateTime> data,
  Value<int> sensazione,
  Value<List<String>> muscoliDoloranti,
});

class $$CheckInSalvatiTableFilterComposer
    extends Composer<_$Database, $CheckInSalvatiTable> {
  $$CheckInSalvatiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get sensazione => $composableBuilder(
      column: $table.sensazione, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
      get muscoliDoloranti => $composableBuilder(
          column: $table.muscoliDoloranti,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$CheckInSalvatiTableOrderingComposer
    extends Composer<_$Database, $CheckInSalvatiTable> {
  $$CheckInSalvatiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sensazione => $composableBuilder(
      column: $table.sensazione, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get muscoliDoloranti => $composableBuilder(
      column: $table.muscoliDoloranti,
      builder: (column) => ColumnOrderings(column));
}

class $$CheckInSalvatiTableAnnotationComposer
    extends Composer<_$Database, $CheckInSalvatiTable> {
  $$CheckInSalvatiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get sensazione => $composableBuilder(
      column: $table.sensazione, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get muscoliDoloranti =>
      $composableBuilder(
          column: $table.muscoliDoloranti, builder: (column) => column);
}

class $$CheckInSalvatiTableTableManager extends RootTableManager<
    _$Database,
    $CheckInSalvatiTable,
    RigaCheckIn,
    $$CheckInSalvatiTableFilterComposer,
    $$CheckInSalvatiTableOrderingComposer,
    $$CheckInSalvatiTableAnnotationComposer,
    $$CheckInSalvatiTableCreateCompanionBuilder,
    $$CheckInSalvatiTableUpdateCompanionBuilder,
    (
      RigaCheckIn,
      BaseReferences<_$Database, $CheckInSalvatiTable, RigaCheckIn>
    ),
    RigaCheckIn,
    PrefetchHooks Function()> {
  $$CheckInSalvatiTableTableManager(_$Database db, $CheckInSalvatiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckInSalvatiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckInSalvatiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckInSalvatiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<int> sensazione = const Value.absent(),
            Value<List<String>> muscoliDoloranti = const Value.absent(),
          }) =>
              CheckInSalvatiCompanion(
            id: id,
            data: data,
            sensazione: sensazione,
            muscoliDoloranti: muscoliDoloranti,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime data,
            required int sensazione,
            required List<String> muscoliDoloranti,
          }) =>
              CheckInSalvatiCompanion.insert(
            id: id,
            data: data,
            sensazione: sensazione,
            muscoliDoloranti: muscoliDoloranti,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CheckInSalvatiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $CheckInSalvatiTable,
    RigaCheckIn,
    $$CheckInSalvatiTableFilterComposer,
    $$CheckInSalvatiTableOrderingComposer,
    $$CheckInSalvatiTableAnnotationComposer,
    $$CheckInSalvatiTableCreateCompanionBuilder,
    $$CheckInSalvatiTableUpdateCompanionBuilder,
    (
      RigaCheckIn,
      BaseReferences<_$Database, $CheckInSalvatiTable, RigaCheckIn>
    ),
    RigaCheckIn,
    PrefetchHooks Function()>;
typedef $$DaFareTableCreateCompanionBuilder = DaFareCompanion Function({
  Value<int> id,
  required String testo,
  Value<DateTime?> completataIl,
});
typedef $$DaFareTableUpdateCompanionBuilder = DaFareCompanion Function({
  Value<int> id,
  Value<String> testo,
  Value<DateTime?> completataIl,
});

class $$DaFareTableFilterComposer extends Composer<_$Database, $DaFareTable> {
  $$DaFareTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get testo => $composableBuilder(
      column: $table.testo, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
      get completataIl => $composableBuilder(
          column: $table.completataIl,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$DaFareTableOrderingComposer extends Composer<_$Database, $DaFareTable> {
  $$DaFareTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get testo => $composableBuilder(
      column: $table.testo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get completataIl => $composableBuilder(
      column: $table.completataIl,
      builder: (column) => ColumnOrderings(column));
}

class $$DaFareTableAnnotationComposer
    extends Composer<_$Database, $DaFareTable> {
  $$DaFareTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get testo =>
      $composableBuilder(column: $table.testo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get completataIl =>
      $composableBuilder(
          column: $table.completataIl, builder: (column) => column);
}

class $$DaFareTableTableManager extends RootTableManager<
    _$Database,
    $DaFareTable,
    RigaAttivita,
    $$DaFareTableFilterComposer,
    $$DaFareTableOrderingComposer,
    $$DaFareTableAnnotationComposer,
    $$DaFareTableCreateCompanionBuilder,
    $$DaFareTableUpdateCompanionBuilder,
    (RigaAttivita, BaseReferences<_$Database, $DaFareTable, RigaAttivita>),
    RigaAttivita,
    PrefetchHooks Function()> {
  $$DaFareTableTableManager(_$Database db, $DaFareTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DaFareTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DaFareTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DaFareTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> testo = const Value.absent(),
            Value<DateTime?> completataIl = const Value.absent(),
          }) =>
              DaFareCompanion(
            id: id,
            testo: testo,
            completataIl: completataIl,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String testo,
            Value<DateTime?> completataIl = const Value.absent(),
          }) =>
              DaFareCompanion.insert(
            id: id,
            testo: testo,
            completataIl: completataIl,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DaFareTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $DaFareTable,
    RigaAttivita,
    $$DaFareTableFilterComposer,
    $$DaFareTableOrderingComposer,
    $$DaFareTableAnnotationComposer,
    $$DaFareTableCreateCompanionBuilder,
    $$DaFareTableUpdateCompanionBuilder,
    (RigaAttivita, BaseReferences<_$Database, $DaFareTable, RigaAttivita>),
    RigaAttivita,
    PrefetchHooks Function()>;
typedef $$SeduteTableCreateCompanionBuilder = SeduteCompanion Function({
  Value<int> id,
  required DateTime data,
  required String sport,
  required double km,
  required int minuti,
  required int fatica,
  required String note,
});
typedef $$SeduteTableUpdateCompanionBuilder = SeduteCompanion Function({
  Value<int> id,
  Value<DateTime> data,
  Value<String> sport,
  Value<double> km,
  Value<int> minuti,
  Value<int> fatica,
  Value<String> note,
});

class $$SeduteTableFilterComposer extends Composer<_$Database, $SeduteTable> {
  $$SeduteTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get sport => $composableBuilder(
      column: $table.sport, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get km => $composableBuilder(
      column: $table.km, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minuti => $composableBuilder(
      column: $table.minuti, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fatica => $composableBuilder(
      column: $table.fatica, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));
}

class $$SeduteTableOrderingComposer extends Composer<_$Database, $SeduteTable> {
  $$SeduteTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sport => $composableBuilder(
      column: $table.sport, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get km => $composableBuilder(
      column: $table.km, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minuti => $composableBuilder(
      column: $table.minuti, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fatica => $composableBuilder(
      column: $table.fatica, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));
}

class $$SeduteTableAnnotationComposer
    extends Composer<_$Database, $SeduteTable> {
  $$SeduteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get sport =>
      $composableBuilder(column: $table.sport, builder: (column) => column);

  GeneratedColumn<double> get km =>
      $composableBuilder(column: $table.km, builder: (column) => column);

  GeneratedColumn<int> get minuti =>
      $composableBuilder(column: $table.minuti, builder: (column) => column);

  GeneratedColumn<int> get fatica =>
      $composableBuilder(column: $table.fatica, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$SeduteTableTableManager extends RootTableManager<
    _$Database,
    $SeduteTable,
    RigaSeduta,
    $$SeduteTableFilterComposer,
    $$SeduteTableOrderingComposer,
    $$SeduteTableAnnotationComposer,
    $$SeduteTableCreateCompanionBuilder,
    $$SeduteTableUpdateCompanionBuilder,
    (RigaSeduta, BaseReferences<_$Database, $SeduteTable, RigaSeduta>),
    RigaSeduta,
    PrefetchHooks Function()> {
  $$SeduteTableTableManager(_$Database db, $SeduteTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeduteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeduteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeduteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<String> sport = const Value.absent(),
            Value<double> km = const Value.absent(),
            Value<int> minuti = const Value.absent(),
            Value<int> fatica = const Value.absent(),
            Value<String> note = const Value.absent(),
          }) =>
              SeduteCompanion(
            id: id,
            data: data,
            sport: sport,
            km: km,
            minuti: minuti,
            fatica: fatica,
            note: note,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime data,
            required String sport,
            required double km,
            required int minuti,
            required int fatica,
            required String note,
          }) =>
              SeduteCompanion.insert(
            id: id,
            data: data,
            sport: sport,
            km: km,
            minuti: minuti,
            fatica: fatica,
            note: note,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SeduteTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $SeduteTable,
    RigaSeduta,
    $$SeduteTableFilterComposer,
    $$SeduteTableOrderingComposer,
    $$SeduteTableAnnotationComposer,
    $$SeduteTableCreateCompanionBuilder,
    $$SeduteTableUpdateCompanionBuilder,
    (RigaSeduta, BaseReferences<_$Database, $SeduteTable, RigaSeduta>),
    RigaSeduta,
    PrefetchHooks Function()>;
typedef $$EventiTableCreateCompanionBuilder = EventiCompanion Function({
  Value<int> id,
  required String nome,
  required DateTime data,
  required TipoEvento tipo,
});
typedef $$EventiTableUpdateCompanionBuilder = EventiCompanion Function({
  Value<int> id,
  Value<String> nome,
  Value<DateTime> data,
  Value<TipoEvento> tipo,
});

class $$EventiTableFilterComposer extends Composer<_$Database, $EventiTable> {
  $$EventiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get data =>
      $composableBuilder(
          column: $table.data,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<TipoEvento, TipoEvento, String> get tipo =>
      $composableBuilder(
          column: $table.tipo,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$EventiTableOrderingComposer extends Composer<_$Database, $EventiTable> {
  $$EventiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));
}

class $$EventiTableAnnotationComposer
    extends Composer<_$Database, $EventiTable> {
  $$EventiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoEvento, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);
}

class $$EventiTableTableManager extends RootTableManager<
    _$Database,
    $EventiTable,
    RigaEvento,
    $$EventiTableFilterComposer,
    $$EventiTableOrderingComposer,
    $$EventiTableAnnotationComposer,
    $$EventiTableCreateCompanionBuilder,
    $$EventiTableUpdateCompanionBuilder,
    (RigaEvento, BaseReferences<_$Database, $EventiTable, RigaEvento>),
    RigaEvento,
    PrefetchHooks Function()> {
  $$EventiTableTableManager(_$Database db, $EventiTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
            Value<DateTime> data = const Value.absent(),
            Value<TipoEvento> tipo = const Value.absent(),
          }) =>
              EventiCompanion(
            id: id,
            nome: nome,
            data: data,
            tipo: tipo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nome,
            required DateTime data,
            required TipoEvento tipo,
          }) =>
              EventiCompanion.insert(
            id: id,
            nome: nome,
            data: data,
            tipo: tipo,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EventiTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $EventiTable,
    RigaEvento,
    $$EventiTableFilterComposer,
    $$EventiTableOrderingComposer,
    $$EventiTableAnnotationComposer,
    $$EventiTableCreateCompanionBuilder,
    $$EventiTableUpdateCompanionBuilder,
    (RigaEvento, BaseReferences<_$Database, $EventiTable, RigaEvento>),
    RigaEvento,
    PrefetchHooks Function()>;
typedef $$CopieTableCreateCompanionBuilder = CopieCompanion Function({
  Value<int> id,
});
typedef $$CopieTableUpdateCompanionBuilder = CopieCompanion Function({
  Value<int> id,
});

class $$CopieTableFilterComposer extends Composer<_$Database, $CopieTable> {
  $$CopieTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));
}

class $$CopieTableOrderingComposer extends Composer<_$Database, $CopieTable> {
  $$CopieTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));
}

class $$CopieTableAnnotationComposer extends Composer<_$Database, $CopieTable> {
  $$CopieTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);
}

class $$CopieTableTableManager extends RootTableManager<
    _$Database,
    $CopieTable,
    RigaCopia,
    $$CopieTableFilterComposer,
    $$CopieTableOrderingComposer,
    $$CopieTableAnnotationComposer,
    $$CopieTableCreateCompanionBuilder,
    $$CopieTableUpdateCompanionBuilder,
    (RigaCopia, BaseReferences<_$Database, $CopieTable, RigaCopia>),
    RigaCopia,
    PrefetchHooks Function()> {
  $$CopieTableTableManager(_$Database db, $CopieTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CopieTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CopieTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CopieTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
          }) =>
              CopieCompanion(
            id: id,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
          }) =>
              CopieCompanion.insert(
            id: id,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CopieTableProcessedTableManager = ProcessedTableManager<
    _$Database,
    $CopieTable,
    RigaCopia,
    $$CopieTableFilterComposer,
    $$CopieTableOrderingComposer,
    $$CopieTableAnnotationComposer,
    $$CopieTableCreateCompanionBuilder,
    $$CopieTableUpdateCompanionBuilder,
    (RigaCopia, BaseReferences<_$Database, $CopieTable, RigaCopia>),
    RigaCopia,
    PrefetchHooks Function()>;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$SchedeTableTableManager get schede =>
      $$SchedeTableTableManager(_db, _db.schede);
  $$ProgrammazioniTableTableManager get programmazioni =>
      $$ProgrammazioniTableTableManager(_db, _db.programmazioni);
  $$SportSceltiTableTableManager get sportScelti =>
      $$SportSceltiTableTableManager(_db, _db.sportScelti);
  $$ImpegniTableTableManager get impegni =>
      $$ImpegniTableTableManager(_db, _db.impegni);
  $$AzzeramentiTableTableManager get azzeramenti =>
      $$AzzeramentiTableTableManager(_db, _db.azzeramenti);
  $$GiorniTableTableManager get giorni =>
      $$GiorniTableTableManager(_db, _db.giorni);
  $$EserciziTableTableManager get esercizi =>
      $$EserciziTableTableManager(_db, _db.esercizi);
  $$BlocchiTableTableManager get blocchi =>
      $$BlocchiTableTableManager(_db, _db.blocchi);
  $$AllenamentiTableTableManager get allenamenti =>
      $$AllenamentiTableTableManager(_db, _db.allenamenti);
  $$EserciziFattiTableTableManager get eserciziFatti =>
      $$EserciziFattiTableTableManager(_db, _db.eserciziFatti);
  $$BlocchiFattiTableTableManager get blocchiFatti =>
      $$BlocchiFattiTableTableManager(_db, _db.blocchiFatti);
  $$CheckInSalvatiTableTableManager get checkInSalvati =>
      $$CheckInSalvatiTableTableManager(_db, _db.checkInSalvati);
  $$DaFareTableTableManager get daFare =>
      $$DaFareTableTableManager(_db, _db.daFare);
  $$SeduteTableTableManager get sedute =>
      $$SeduteTableTableManager(_db, _db.sedute);
  $$EventiTableTableManager get eventi =>
      $$EventiTableTableManager(_db, _db.eventi);
  $$CopieTableTableManager get copie =>
      $$CopieTableTableManager(_db, _db.copie);
}
