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
    expect(eventiDaMostrare([ev(TipoEvento.impegno, 0)], oggi).length, 1);
    expect(eventiDaMostrare([ev(TipoEvento.impegno, -1)], oggi), isEmpty);
    expect(eventiDaMostrare([ev(TipoEvento.impegno, 1)], oggi), isEmpty);
  });

  test('esame: da 7 giorni prima al giorno stesso', () {
    expect(eventiDaMostrare([ev(TipoEvento.esame, 0)], oggi).length, 1);
    expect(eventiDaMostrare([ev(TipoEvento.esame, 7)], oggi).length, 1);
    expect(eventiDaMostrare([ev(TipoEvento.esame, 8)], oggi), isEmpty);
    expect(eventiDaMostrare([ev(TipoEvento.esame, -1)], oggi), isEmpty);
  });

  test('ordine: esami prima, poi impegni', () {
    final r = eventiDaMostrare(
      [ev(TipoEvento.impegno, 0), ev(TipoEvento.esame, 3)],
      oggi,
    );
    expect(r.first.tipo, TipoEvento.esame);
  });

  test('testi', () {
    expect(testoPromemoria(ev(TipoEvento.esame, 0), oggi), contains('lupo'));
    expect(testoPromemoria(ev(TipoEvento.esame, 1), oggi), contains('domani'));
    expect(testoPromemoria(ev(TipoEvento.esame, 5), oggi),
        contains('tra 5 giorni'));
    expect(testoPromemoria(ev(TipoEvento.impegno, 0), oggi), 'Oggi: X');
  });
}
