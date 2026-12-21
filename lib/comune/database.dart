// database.dart – le tabelle SQLite (drift).
//
// Dopo aver cambiato una tabella:
//   1. dart run build_runner build   (rigenera database.g.dart)
//   2. alza schemaVersion e aggiungi la migrazione, o i dati salvati si rompono.

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:balance/features/calendario/evento.dart';

part 'database.g.dart';

// Date come testo ISO senza fuso, come nel backup: un giorno resta quel
// giorno anche se cambi fuso orario.
class DataIso extends TypeConverter<DateTime, String> {
  const DataIso();
  @override
  DateTime fromSql(String fromDb) => DateTime.parse(fromDb);
  @override
  String toSql(DateTime value) => value.toIso8601String();
}

// Piccole liste (muscoli, ripetizioni) in una colonna JSON.
class Lista<T> extends TypeConverter<List<T>, String> {
  const Lista();
  @override
  List<T> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List).cast<T>().toList();
  @override
  String toSql(List<T> value) => jsonEncode(value);
}

// Una riga sola (id = 0): le impostazioni della scheda.
@DataClassName('RigaScheda')
class Schede extends Table {
  IntColumn get id => integer()();
  TextColumn get dataInizio => text().map(const DataIso())();
  IntColumn get durataSettimane => integer()();
  TextColumn get inizioScarico => text().map(const DataIso()).nullable()();
  BoolColumn get scaricoRifiutato => boolean()();
  TextColumn get muscoloScarico => text().nullable()();
  TextColumn get giorniDal => text().map(const DataIso()).nullable()();
  TextColumn get recuperoRifiutato => text().map(const DataIso()).nullable()();
  TextColumn get cambioData => text().map(const DataIso()).nullable()();
  TextColumn get cambio => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

// Le programmazioni chiuse (versione 4).
@DataClassName('RigaProgrammazione')
class Programmazioni extends Table {
  TextColumn get inizio => text().map(const DataIso())();
  IntColumn get durata => integer()();
}

@DataClassName('RigaSport')
class SportScelti extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get sport => text()();
}

@DataClassName('RigaImpegno')
class Impegni extends Table {
  IntColumn get giornoSettimana => integer()(); // 1 = lunedì
  TextColumn get codice => text()(); // Impegno.codice
  @override
  Set<Column> get primaryKey => {giornoSettimana};
}

@DataClassName('RigaAzzeramento')
class Azzeramenti extends Table {
  TextColumn get muscolo => text()();
  TextColumn get data => text().map(const DataIso())();
  @override
  Set<Column> get primaryKey => {muscolo};
}

@DataClassName('RigaGiorno')
class Giorni extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get tipo => text()();
}

@DataClassName('RigaEsercizio')
class Esercizi extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get giorno =>
      integer().references(Giorni, #id, onDelete: KeyAction.cascade)();
  TextColumn get nome => text()();
  TextColumn get note => text()();
  TextColumn get muscoli => text().map(const Lista<String>())();
  BoolColumn get multiarticolare => boolean()();
}

@DataClassName('RigaBlocco')
class Blocchi extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get esercizio =>
      integer().references(Esercizi, #id, onDelete: KeyAction.cascade)();
  IntColumn get serie => integer()();
  IntColumn get ripetizioni => integer()();
  RealColumn get carico => real()();
}

// Il diario e la bozza di oggi (bozza = true) hanno la stessa forma.
@DataClassName('RigaAllenamento')
class Allenamenti extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get data => text().map(const DataIso())();
  TextColumn get nomeGiorno => text()();
  BoolColumn get diScarico => boolean()();
  BoolColumn get bozza => boolean()();
}

@DataClassName('RigaEsercizioFatto')
class EserciziFatti extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get allenamento =>
      integer().references(Allenamenti, #id, onDelete: KeyAction.cascade)();
  TextColumn get nome => text()();
  BoolColumn get aumenta => boolean()();
  BoolColumn get diScarico => boolean()();
  // Aggiunta con la versione 2.
  TextColumn get note => text().withDefault(const Constant(''))();
  // Aggiunta con la versione 3.
  TextColumn get alPostoDi => text().withDefault(const Constant(''))();
}

@DataClassName('RigaBloccoFatto')
class BlocchiFatti extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get esercizio =>
      integer().references(EserciziFatti, #id, onDelete: KeyAction.cascade)();
  RealColumn get carico => real()();
  IntColumn get ripetizioniPreviste => integer()();
  TextColumn get ripetizioniFatte => text().map(const Lista<int>())();
}

@DataClassName('RigaCheckIn')
class CheckInSalvati extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get data => text().map(const DataIso())();
  IntColumn get sensazione => integer()();
  TextColumn get muscoliDoloranti => text().map(const Lista<String>())();
}

@DataClassName('RigaAttivita')
class DaFare extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get testo => text()();
  TextColumn get completataIl => text().map(const DataIso()).nullable()();
}

@DataClassName('RigaSeduta')
class Sedute extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get data => text().map(const DataIso())();
  TextColumn get sport => text()();
  RealColumn get km => real()();
  IntColumn get minuti => integer()();
  IntColumn get fatica => integer()();
  TextColumn get note => text()();
}

@DataClassName('RigaEvento')
class Eventi extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get data => text().map(const DataIso())();
  TextColumn get tipo => textEnum<TipoEvento>()();
}

// Ha una riga quando i dati di shared_preferences sono già stati copiati.
@DataClassName('RigaCopia')
class Copie extends Table {
  IntColumn get id => integer()();
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [
  Schede,
  Programmazioni,
  SportScelti,
  Impegni,
  Azzeramenti,
  Giorni,
  Esercizi,
  Blocchi,
  Allenamenti,
  EserciziFatti,
  BlocchiFatti,
  CheckInSalvati,
  DaFare,
  Sedute,
  Eventi,
  Copie,
])
class Database extends _$Database {
  Database(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        // Database già sul telefono: aggiunge solo quello che manca.
        onUpgrade: (m, da, a) async {
          if (da < 2) await m.addColumn(eserciziFatti, eserciziFatti.note);
          if (da < 3) {
            await m.addColumn(eserciziFatti, eserciziFatti.alPostoDi);
          }
          if (da < 4) await m.createTable(programmazioni);
        },
        // Senza questo SQLite ignora gli "onDelete: cascade".
        beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
      );
}

// Pigra: si apre al primo uso. I test la sostituiscono con una in memoria.
Database db = Database(
  driftDatabase(
    name: 'balance',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
      onResult: (risultato) {
        // Database solo in memoria = dati persi alla chiusura: meglio fermarsi.
        if (risultato.chosenImplementation.name == 'inMemory') {
          throw StateError('Il browser non permette di salvare i dati.');
        }
      },
    ),
  ),
);
