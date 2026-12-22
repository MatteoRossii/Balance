// ============================================================
// da_fare.dart – la lista "Da fare" della sezione Oggi (solo dati)
//
// Lista persistente: una voce resta finché non la spunti; spuntata
// resta visibile (barrata) per il resto della giornata, poi sparisce.
// ============================================================

import 'package:freezed_annotation/freezed_annotation.dart';

import 'check_in.dart'; // stessoGiorno

part 'da_fare.freezed.dart';
part 'da_fare.g.dart';

@freezed
abstract class Attivita with _$Attivita {
  const Attivita._();

  const factory Attivita({
    required String testo,
    // Giorno in cui l'hai spuntata. null = ancora da fare.
    DateTime? completataIl,
  }) = _Attivita;

  // "È già fatta?" = ha una data di completamento.
  bool get fatta => completataIl != null;

  factory Attivita.fromJson(Map<String, dynamic> json) =>
      _$AttivitaFromJson(json);
}

// REGOLA: una voce si mostra se è ancora da fare, oppure se l'hai
// spuntata oggi. Quelle spuntate nei giorni prima non si mostrano più.
bool daMostrare(Attivita attivita, DateTime oggi) {
  if (!attivita.fatta) {
    return true;
  }
  return stessoGiorno(attivita.completataIl!, oggi);
}
