// ============================================================
// da_fare.dart – la lista "Da fare" della sezione Oggi (solo dati)
//
// Lista persistente: una voce resta finché non la spunti; spuntata
// resta visibile (barrata) per il resto della giornata, poi sparisce.
// ============================================================

import 'check_in.dart'; // stessoGiorno

class Attivita {
  final String testo;
  // Giorno in cui l'hai spuntata. null = ancora da fare.
  final DateTime? completataIl;

  const Attivita({required this.testo, this.completataIl});

  // "È già fatta?" = ha una data di completamento.
  bool get fatta => completataIl != null;

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'testo': testo,
      // ?. : se completataIl è null, scrive null invece di andare in errore.
      'completataIl': completataIl?.toIso8601String(),
    };
  }

  factory Attivita.fromJson(Map<String, dynamic> json) {
    // String? : nel JSON può esserci una data oppure null.
    final data = json['completataIl'] as String?;
    return Attivita(
      testo: json['testo'] as String,
      completataIl: data == null ? null : DateTime.parse(data),
    );
  }
}

// REGOLA: una voce si mostra se è ancora da fare, oppure se l'hai
// spuntata oggi. Quelle spuntate nei giorni prima non si mostrano più.
bool daMostrare(Attivita attivita, DateTime oggi) {
  if (!attivita.fatta) {
    return true;
  }
  return stessoGiorno(attivita.completataIl!, oggi);
}
