import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/progressi/regole_diario.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sedute raggruppate per lunedì, dalla più recente', () {
    final settimane = sedutePerSettimana(
      [
        // domenica 13/12: ancora nella settimana del 7
        AllenamentoFatto(
            data: DateTime(2026, 12, 13), nomeGiorno: 'A', esercizi: const []),
        AllenamentoFatto(
            data: DateTime(2026, 12, 16), nomeGiorno: 'B', esercizi: const []),
      ],
      // lunedì 14/12: stessa settimana del 16
      [SedutaFatta(data: DateTime(2026, 12, 14), minuti: 30)],
    );

    expect(settimane.keys, [DateTime(2026, 12, 14), DateTime(2026, 12, 7)]);
    expect(settimane[DateTime(2026, 12, 14)]!.map((v) => v.$1.day), [16, 14]);
    expect(settimane[DateTime(2026, 12, 7)]!.map((v) => v.$1.day), [13]);
    expect(sedutePerSettimana([], []), isEmpty);
  });

  test('andamento: kg più alti, dalla più vecchia, scarico segnato', () {
    AllenamentoFatto seduta(int giorno, List<double> kg, bool scarico) =>
        AllenamentoFatto(
          data: DateTime(2026, 12, giorno),
          nomeGiorno: 'A',
          esercizi: [
            EsercizioFatto(nome: 'Panca', diScarico: scarico, blocchi: [
              for (final k in kg)
                BloccoFatto(
                    carico: k,
                    ripetizioniPreviste: 8,
                    ripetizioniFatte: const [8]),
            ]),
          ],
        );
    final diario = [
      seduta(16, [50], true),
      seduta(9, [60, 40], false),
    ];

    expect(andamentoKg(diario, 'Panca'), [
      (DateTime(2026, 12, 9), 60.0, false),
      (DateTime(2026, 12, 16), 50.0, true),
    ]);
    expect(andamentoKg(diario, 'Squat'), isEmpty);
  });

  test('barre: una per settimana dall\'inizio, con i buchi', () {
    final barre = barreSettimanali([
      (DateTime(2026, 11, 30), 90.0, false), // programmazione precedente
      (DateTime(2026, 12, 2), 60.0, false),
      (DateTime(2026, 12, 8), 62.5, false), // ultimo giorno di S1
      (DateTime(2026, 12, 23), 50.0, true), // S4
    ], DateTime(2026, 12, 2));

    expect(barre, [(62.5, false), null, null, (50.0, true)]);
    expect(barreSettimanali([], DateTime(2026, 12, 2)), isEmpty);
  });

  test('record: più kg, poi più ripetizioni; zero ripetizioni non conta', () {
    AllenamentoFatto seduta(int giorno, double kg, List<int> rip) =>
        AllenamentoFatto(
          data: DateTime(2026, 11, giorno),
          nomeGiorno: 'A',
          esercizi: [
            EsercizioFatto(nome: 'Panca', blocchi: [
              BloccoFatto(
                  carico: kg, ripetizioniPreviste: 5, ripetizioniFatte: rip),
            ]),
          ],
        );
    final diario = [
      seduta(2, 80, [2]),
      seduta(9, 80, [3, 1]),
      seduta(16, 90, [0]), // tentativo fallito
      seduta(23, 80, [3]), // uguale: resta la prima volta
    ];

    expect(recordEsercizio(diario, 'Panca'), (80.0, 3, DateTime(2026, 11, 9)));
    expect(recordEsercizio(diario, 'Squat'), isNull);
  });

  test('ricerca: tutte le parole, maiuscole ignorate', () {
    const nomi = ['Panca piana con manubri', 'Squat'];
    expect(cercaNomi(nomi, 'MANU panca'), ['Panca piana con manubri']);
    expect(cercaNomi(nomi, ''), nomi);
    expect(cercaNomi(nomi, 'curl'), isEmpty);
  });

  test('programmazioni: attuale, passata e sedute più vecchie', () {
    AllenamentoFatto il(int mese, int g) => AllenamentoFatto(
        data: DateTime(2026, mese, g), nomeGiorno: 'A', esercizi: const []);
    final scheda = Scheda(
      giorni: const [],
      dataInizio: DateTime(2026, 12, 7),
      durataSettimane: 8,
      passate: [Periodo(DateTime(2026, 11, 9), 3)],
    );
    final r = programmazioni(
      [il(11, 2), il(11, 9), il(12, 7), il(12, 13), il(12, 21)],
      scheda,
      DateTime(2026, 12, 22),
    );
    expect([for (final p in r) p.inizio.day], [7, 9, 2]);
    expect(r[0].settimane.keys, [3, 2, 1]);
    expect([for (final v in r[0].settimane.values) v.length], [1, 0, 2]);
    // Chiusa: non va oltre le sue 3 settimane.
    expect(r[1].settimane.keys, [3, 2, 1]);
    expect(r[2].settimane.keys, [1]);
  });

  test('nuova programmazione: la vecchia si ricorda, la correzione no', () {
    final s = Scheda(
        giorni: const [],
        dataInizio: DateTime(2026, 11, 9),
        durataSettimane: 6);
    final dopo = DateTime(2026, 12, 21);
    expect(s.passateCon(dopo, nuova: true).single.durata, 6);
    expect(s.passateCon(dopo, nuova: false), isEmpty);
    expect(s.passateCon(s.dataInizio, nuova: true), isEmpty);
  });
}
