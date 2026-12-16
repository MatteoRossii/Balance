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
}
