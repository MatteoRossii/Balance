import 'dart:convert';

import 'package:balance/comune/archivio.dart';
import 'package:balance/features/progressi/backup.dart';
import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/calendario/evento.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final adesso = DateTime(2026, 12, 11, 10);

  DatiBackup dati() => DatiBackup(
        scheda: schedaVuota(),
        checkIn: [
          CheckIn(
              data: DateTime(2026, 12, 10),
              sensazione: 4,
              muscoliDoloranti: ['Petto']),
        ],
        daFare: [const Attivita(testo: 'Studiare')],
        diario: const [],
        bozza: null,
        eventi: [
          Evento(
              nome: 'Analisi',
              data: DateTime(2026, 12, 15),
              tipo: TipoEvento.esame),
        ],
      );

  test('andata e ritorno: stessi dati', () {
    final letto = leggiBackup(creaBackup(dati(), adesso));
    expect(letto.checkIn.single.muscoliDoloranti, ['Petto']);
    expect(letto.daFare.single.testo, 'Studiare');
    expect(letto.eventi.single.nome, 'Analisi');
    expect(letto.eventi.single.tipo, TipoEvento.esame);
    expect(letto.bozza, isNull);
  });

  test('backup vecchio senza eventi: si legge, eventi vuoti', () {
    final mappa =
        jsonDecode(creaBackup(dati(), adesso)) as Map<String, dynamic>;
    mappa.remove('eventi');
    final letto = leggiBackup(jsonEncode(mappa));
    expect(letto.eventi, isEmpty);
  });

  test('testi sbagliati: errore, mai dati a metà', () {
    final buono = creaBackup(dati(), adesso);
    expect(() => leggiBackup(''), throwsFormatException);
    expect(() => leggiBackup('ciao'), throwsFormatException);
    expect(() => leggiBackup('{"a": 1}'), throwsFormatException);
    expect(() => leggiBackup(buono.substring(0, buono.length ~/ 2)),
        throwsFormatException);
  });
}
