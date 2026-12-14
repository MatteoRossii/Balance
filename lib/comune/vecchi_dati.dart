// vecchi_dati.dart – copia UNA VOLTA in SQLite i dati salvati con
// shared_preferences. Le vecchie voci non si cancellano: restano di scorta.

import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'archivio.dart';
import 'database.dart';

Future<void> copiaDatiVecchi() async {
  if ((await db.select(db.copie).get()).isNotEmpty) return;
  final prefs = await SharedPreferences.getInstance();

  // null se la voce non c'è o è rovinata.
  T? leggi<T>(String chiave, T Function(dynamic json) converti) {
    final testo = prefs.getString(chiave);
    if (testo == null) return null;
    try {
      return converti(jsonDecode(testo));
    } catch (errore) {
      return null;
    }
  }

  List<T> elenco<T>(String chiave, T Function(Map<String, dynamic>) da) =>
      leggi(
        chiave,
        (json) => [for (final m in json as List) da(m as Map<String, dynamic>)],
      ) ??
      [];

  // Tutto o niente: se qualcosa fallisce, al prossimo avvio si riprova.
  await db.transaction(() async {
    final scheda = leggi('scheda', (j) => Scheda.fromJson(j));
    if (scheda != null) await salvaScheda(scheda);
    final bozza = leggi('bozza', (j) => BozzaAllenamento.fromJson(j));
    if (bozza != null) await salvaBozza(bozza);
    await salvaCheckIn(elenco('checkin', CheckIn.fromJson));
    await salvaDaFare(elenco('dafare', Attivita.fromJson));
    await salvaDiario(elenco('diario', AllenamentoFatto.fromJson));
    await salvaSedute(elenco('corse', SedutaFatta.fromJson));
    await salvaEventi(elenco('eventi', Evento.fromJson));
    await db.into(db.copie).insert(CopieCompanion.insert(id: const Value(0)));
  });
}
