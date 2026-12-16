import 'package:balance/features/oggi/diario.dart'; // AllenamentoFatto
import 'package:balance/features/scheda/settimana.dart'; // SedutaFatta

// Tutte le sedute, dalla più recente, raggruppate per settimana.
// La chiave è il lunedì; ogni voce è (data, seduta).
Map<DateTime, List<(DateTime, Object)>> sedutePerSettimana(
  List<AllenamentoFatto> diario,
  List<SedutaFatta> sedute,
) {
  final tutte = <(DateTime, Object)>[
    for (final allenamento in diario) (allenamento.data, allenamento),
    for (final seduta in sedute) (seduta.data, seduta),
  ];
  tutte.sort((a, b) => b.$1.compareTo(a.$1));

  final settimane = <DateTime, List<(DateTime, Object)>>{};
  for (final voce in tutte) {
    final data = voce.$1;
    final lunedi =
        DateTime(data.year, data.month, data.day - (data.weekday - 1));
    settimane.putIfAbsent(lunedi, () => []).add(voce);
  }
  return settimane;
}
