import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/calendario/regole_eventi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final oggi = DateTime(2026, 12, 11);
  Evento ev(TipoEvento t, int giorniDopo) => Evento(
        nome: 'X',
        data: DateTime(2026, 12, 11 + giorniDopo),
        tipo: t,
      );

  test('impegno: solo il giorno stesso', () {
    expect(impegniDiOggi([ev(TipoEvento.impegno, 0)], oggi).length, 1);
    expect(impegniDiOggi([ev(TipoEvento.impegno, -1)], oggi), isEmpty);
    expect(impegniDiOggi([ev(TipoEvento.impegno, 1)], oggi), isEmpty);
    expect(impegniDiOggi([ev(TipoEvento.esame, 0)], oggi), isEmpty);
  });

  test('esami: tutti i futuri, dal più vicino, senza impegni e passati', () {
    final r = prossimiEsami([
      ev(TipoEvento.esame, 30),
      ev(TipoEvento.esame, -1),
      ev(TipoEvento.impegno, 1),
      ev(TipoEvento.esame, 0),
    ], oggi);
    expect(r.map((e) => e.data.day).toList(), [11, 10]);
  });
}
