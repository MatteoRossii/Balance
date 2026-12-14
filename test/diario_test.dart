import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:flutter_test/flutter_test.dart';

Esercizio piano(List<double> kg) => Esercizio(
      nome: 'Panca',
      note: 'nota',
      blocchi: [
        for (final k in kg) BloccoSerie(serie: 3, ripetizioni: 8, carico: k)
      ],
    );

EsercizioFatto fatto(List<double> kg) => EsercizioFatto(
      nome: 'Panca',
      blocchi: [
        for (final k in kg)
          BloccoFatto(
              carico: k, ripetizioniPreviste: 8, ripetizioniFatte: [8, 8, 8]),
      ],
    );

void main() {
  group('conKgSaliti', () {
    test('i kg salgono', () {
      final r = conKgSaliti(piano([60]), fatto([62.5]));
      expect(r.blocchi.single.carico, 62.5);
    });

    test('i kg non scendono mai', () {
      final r = conKgSaliti(piano([60]), fatto([50]));
      expect(r.blocchi.single.carico, 60);
    });

    test('ogni blocco per conto suo', () {
      final r = conKgSaliti(piano([40, 30]), fatto([42.5, 20]));
      expect(r.blocchi.map((b) => b.carico), [42.5, 30]);
    });

    test('serie, ripetizioni e note restano', () {
      final r = conKgSaliti(piano([60]), fatto([65]));
      expect(r.blocchi.single.serie, 3);
      expect(r.blocchi.single.ripetizioni, 8);
      expect(r.note, 'nota');
    });

    test('non fatto o blocchi diversi: invariato', () {
      final v = piano([60]);
      expect(conKgSaliti(v, null), same(v));
      expect(conKgSaliti(v, fatto([70, 70])), same(v));
    });
  });

  group('lettura dei campi', () {
    test('kg con la virgola; testo sbagliato = null', () {
      expect(leggiKg('62,5'), 62.5);
      expect(leggiKg('abc'), isNull);
      expect(leggiKg('-3'), isNull);
    });

    test('ripetizioni: tante quante le serie', () {
      expect(leggiRipetizioni('6-5-4', 3), [6, 5, 4]);
      expect(leggiRipetizioni('6-5', 3), isNull);
    });
  });

  group('bozzaDiOggi', () {
    final giorno = GiornoAllenamento(nome: 'A', tipo: 'Upper', esercizi: []);
    final oggi = DateTime(2026, 12, 11);
    BozzaAllenamento bozza(DateTime d, String nome) =>
        BozzaAllenamento(data: d, nomeGiorno: nome, fatti: []);

    test('vale solo se di oggi e di quel giorno', () {
      expect(bozzaDiOggi(bozza(oggi, 'A'), giorno, oggi), isNotNull);
      expect(bozzaDiOggi(bozza(DateTime(2026, 12, 10), 'A'), giorno, oggi),
          isNull);
      expect(bozzaDiOggi(bozza(oggi, 'B'), giorno, oggi), isNull);
      expect(bozzaDiOggi(null, giorno, oggi), isNull);
    });
  });
}
