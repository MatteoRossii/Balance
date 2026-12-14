// ============================================================
// evento.dart – esami e impegni del Calendario (solo dati)
//
// Un evento ha un nome, un giorno e un tipo. Il giorno basta:
// niente ora (per ora).
// ============================================================

// enum = elenco chiuso di valori. Un evento è un esame OPPURE un impegno.
enum TipoEvento { esame, impegno }

class Evento {
  final String nome;
  final DateTime data; // solo giorno/mese/anno (ore a zero)
  final TipoEvento tipo;

  const Evento({required this.nome, required this.data, required this.tipo});

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'data': data.toIso8601String(),
      // .name = il nome del valore come testo: "esame" o "impegno".
      'tipo': tipo.name,
    };
  }

  factory Evento.fromJson(Map<String, dynamic> json) {
    return Evento(
      nome: json['nome'] as String,
      data: DateTime.parse(json['data'] as String),
      // byName cerca il valore dell'enum con quel nome (errore se non esiste).
      tipo: TipoEvento.values.byName(json['tipo'] as String),
    );
  }
}
