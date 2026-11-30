// ============================================================
// diario.dart – il diario degli allenamenti (solo dati, niente grafica)
//
// Ogni volta che segni un allenamento come fatto aggiungiamo un
// AllenamentoFatto. Il diario NON si mostra come elenco: serve a
// sapere quale giorno tocca, se oggi hai già fatto, e ai Progressi.
// ============================================================

import 'scheda.dart'; // Esercizio

class AllenamentoFatto {
  // Solo giorno/mese/anno (senza ore), come nel CheckIn.
  final DateTime data;
  // Nome del giorno della scheda: "A", "B"... (il nome, non la posizione:
  // se riordini o elimini giorni, il nome resta giusto).
  final String nomeGiorno;
  // Gli esercizi con i kg usati DAVVERO quel giorno: una copia,
  // così se la scheda cambia, lo storico resta com'era.
  final List<Esercizio> esercizi;

  const AllenamentoFatto({
    required this.data,
    required this.nomeGiorno,
    required this.esercizi,
  });

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'data': data.toIso8601String(),
      'nomeGiorno': nomeGiorno,
      // Ogni esercizio sa già trasformarsi in mappa: lo chiediamo a lui.
      'esercizi': [for (final esercizio in esercizi) esercizio.toJson()],
    };
  }

  factory AllenamentoFatto.fromJson(Map<String, dynamic> json) {
    return AllenamentoFatto(
      data: DateTime.parse(json['data'] as String),
      nomeGiorno: json['nomeGiorno'] as String,
      // Il viaggio inverso: da ogni mappa salvata ricostruiamo un Esercizio.
      esercizi: [
        for (final mappa in json['esercizi'] as List)
          Esercizio.fromJson(mappa as Map<String, dynamic>),
      ],
    );
  }
}
