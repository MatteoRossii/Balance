import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/oggi/regole.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('conta da lunedì a oggi, i facoltativi non sono previsti', () {
    final scheda = Scheda(
      giorni: [],
      dataInizio: DateTime(2026, 12, 1),
      durataSettimane: 8,
      settimana: {
        1: Impegno(Sport.palestra),
        5: Impegno(Sport.corsa, facoltativo: true),
      },
    );
    final diario = [
      // domenica 6: settimana scorsa, non conta
      AllenamentoFatto(
          data: DateTime(2026, 12, 6), nomeGiorno: 'A', esercizi: []),
      // lunedì 7: conta
      AllenamentoFatto(
          data: DateTime(2026, 12, 7), nomeGiorno: 'B', esercizi: []),
    ];
    final sedute = [SedutaFatta(data: DateTime(2026, 12, 11), minuti: 30)];

    final risultato =
        seduteDellaSettimana(scheda, diario, sedute, DateTime(2026, 12, 12));

    expect(risultato, (2, 1));
  });

  test('card scarico: settimane che mancano allo scarico', () {
    final scheda = Scheda(
      giorni: [],
      dataInizio: DateTime(2026, 12, 1),
      durataSettimane: 8,
    );

    expect(avvisiScarico(scheda, [], [], DateTime(2026, 12, 12)), [
      ('Scarico di fine scheda ', 'tra 7 settimane'),
      ('Giorni di indolenzimento di fila ', '0/4'),
    ]);
    expect(avvisiScarico(scheda, [], [], DateTime(2027, 1, 20)).first,
        ('Scarico di fine scheda ', 'tra 1 settimana'));
  });
}
