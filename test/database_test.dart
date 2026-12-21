import 'dart:convert';
import 'dart:io';

import 'package:balance/comune/archivio.dart';
import 'package:balance/comune/database.dart';
import 'package:balance/comune/vecchi_dati.dart';
import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final giorno = DateTime(2026, 12, 14);
  const fatto = EsercizioFatto(
    nome: 'Squat',
    aumenta: true,
    note: 'dolore alla spalla',
    alPostoDi: 'Pressa',
    blocchi: [
      BloccoFatto(
          carico: 62.5, ripetizioniPreviste: 6, ripetizioniFatte: [6, 5]),
    ],
  );
  final scheda = Scheda(
    dataInizio: giorno,
    durataSettimane: 6,
    passate: [Periodo(giorno, 4)],
    inizioScarico: giorno,
    muscoloScarico: 'Petto',
    azzeramenti: {'Petto': giorno},
    settimana: {1: const Impegno(Sport.corsa, facoltativo: true)},
    sport: const [Sport.palestra, Sport.personale('Nuoto')],
    cambioData: giorno,
    cambio: 'riposo',
    giorni: const [
      GiornoAllenamento(nome: 'A', tipo: 'Gambe', esercizi: [
        Esercizio(
          nome: 'Squat',
          muscoli: ['Glutei'],
          multiarticolare: true,
          note: 'lento',
          blocchi: [BloccoSerie(serie: 2, ripetizioni: 6, carico: 62.5)],
        ),
      ]),
      GiornoAllenamento(nome: 'B', tipo: 'Vuoto', esercizi: []),
    ],
  );
  // I valori salvati in shared_preferences e quelli attesi nel database.
  final dati = <String, Object>{
    'scheda': scheda.toJson(),
    'checkin': [
      CheckIn(data: giorno, sensazione: 4, muscoliDoloranti: ['Petto']).toJson()
    ],
    'dafare': [Attivita(testo: 'Studiare', completataIl: giorno).toJson()],
    'diario': [
      AllenamentoFatto(data: giorno, nomeGiorno: 'A', esercizi: [fatto])
          .toJson()
    ],
    'bozza': BozzaAllenamento(data: giorno, nomeGiorno: 'B', fatti: [fatto])
        .toJson(),
    'corse': [SedutaFatta(data: giorno, minuti: 30, km: 5.2).toJson()],
    'eventi': [
      Evento(nome: 'Analisi', data: giorno, tipo: TipoEvento.esame).toJson()
    ],
  };

  Future<Map<String, Object?>> riletti() async => {
        'scheda': (await caricaScheda())?.toJson(),
        'checkin': [for (final x in await caricaCheckIn()) x.toJson()],
        'dafare': [for (final x in await caricaDaFare()) x.toJson()],
        'diario': [for (final x in await caricaDiario()) x.toJson()],
        'bozza': (await caricaBozza())?.toJson(),
        'corse': [for (final x in await caricaSedute()) x.toJson()],
        'eventi': [for (final x in await caricaEventi()) x.toJson()],
      };

  setUp(() => db = Database(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('i dati vecchi passano in SQLite una volta sola e restano', () async {
    SharedPreferences.setMockInitialValues({
      for (final voce in dati.entries) voce.key: jsonEncode(voce.value),
    });
    await copiaDatiVecchi();
    expect(await riletti(), dati);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), dati.keys.toSet());

    // Dopo la copia comanda il database: le voci vecchie non tornano.
    await salvaEventi([]);
    await cancellaBozza();
    await copiaDatiVecchi();
    expect(await caricaEventi(), isEmpty);
    expect(await caricaBozza(), isNull);
    expect(await caricaDiario(), hasLength(1));
  });

  test('salvare di nuovo sostituisce, senza righe orfane', () async {
    await salvaScheda(scheda);
    await salvaScheda(scheda);
    expect((await caricaScheda())?.toJson(), scheda.toJson());
    expect(await db.select(db.blocchi).get(), hasLength(1));
  });

  test('da versione 1: compaiono le colonne nuove, i dati restano', () async {
    final cartella = Directory.systemTemp.createTempSync('balance');
    addTearDown(() => cartella.deleteSync(recursive: true));
    final file = File('${cartella.path}/v1.db');
    await db.close();

    // Ricrea un database com'era nella versione 1: senza la colonna.
    db = Database(NativeDatabase(file));
    await salvaDiario([
      AllenamentoFatto(data: giorno, nomeGiorno: 'A', esercizi: [fatto])
    ]);
    await db.customStatement('ALTER TABLE esercizi_fatti DROP COLUMN note');
    await db
        .customStatement('ALTER TABLE esercizi_fatti DROP COLUMN al_posto_di');
    await db.customStatement('DROP TABLE programmazioni');
    await db.customStatement('PRAGMA user_version = 1');
    await db.close();

    db = Database(NativeDatabase(file));
    final esercizio = (await caricaDiario()).single.esercizi.single;
    expect(esercizio.nome, 'Squat');
    expect(esercizio.blocchi.single.carico, 62.5);
    expect(esercizio.note, '');
    expect(esercizio.alPostoDi, '');
  });

  test('da versione 2: compare alPostoDi, le note restano', () async {
    final cartella = Directory.systemTemp.createTempSync('balance');
    addTearDown(() => cartella.deleteSync(recursive: true));
    final file = File('${cartella.path}/v2.db');
    await db.close();

    db = Database(NativeDatabase(file));
    await salvaDiario([
      AllenamentoFatto(data: giorno, nomeGiorno: 'A', esercizi: [fatto])
    ]);
    await db
        .customStatement('ALTER TABLE esercizi_fatti DROP COLUMN al_posto_di');
    await db.customStatement('DROP TABLE programmazioni');
    await db.customStatement('PRAGMA user_version = 2');
    await db.close();

    db = Database(NativeDatabase(file));
    final esercizio = (await caricaDiario()).single.esercizi.single;
    expect(esercizio.note, 'dolore alla spalla');
    expect(esercizio.alPostoDi, '');
  });

  test('primo avvio e voce rovinata: niente dati, nessun errore', () async {
    SharedPreferences.setMockInitialValues({'diario': 'rotto'});
    await copiaDatiVecchi();
    expect(await caricaScheda(), isNull);
    expect(await caricaDiario(), isEmpty);
  });
}
