// ============================================================
// settimana.dart – la settimana tipo e le corse (solo dati)
//
// Ogni giorno della settimana ha al massimo UNA attività. Per aggiungere
// uno sport: una voce in Sport e la sua finestra di registrazione.
// ============================================================

import 'package:balance/features/oggi/diario.dart'; // formattaKg

// Uno sport: Palestra e Corsa sono pronti, gli altri li scrivi tu.
class Sport {
  final String id; // quello salvato
  final String nome; // quello mostrato

  const Sport._(this.id, this.nome);
  const Sport.personale(String nome) : this._(nome, nome);

  static const palestra = Sport._('palestra', 'Palestra');
  static const corsa = Sport._('corsa', 'Corsa');
  static const pronti = [palestra, corsa];

  static Sport daId(String id) {
    for (final sport in pronti) {
      if (sport.id == id) {
        return sport;
      }
    }
    return Sport.personale(id);
  }

  // Due Sport con lo stesso id sono lo stesso sport.
  @override
  bool operator ==(Object other) => other is Sport && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

// Cosa è previsto in un giorno: lo sport, e se si può saltare.
class Impegno {
  final Sport sport;
  final bool facoltativo;

  const Impegno(this.sport, {this.facoltativo = false});

  // In JSON: "palestra" oppure "corsa?" (il ? = facoltativo).
  String get codice => '${sport.id}${facoltativo ? '?' : ''}';

  static Impegno? daCodice(String codice) {
    if (codice.isEmpty) {
      return null;
    }
    final facoltativo = codice.endsWith('?');
    final id = facoltativo ? codice.substring(0, codice.length - 1) : codice;
    return Impegno(Sport.daId(id), facoltativo: facoltativo);
  }
}

// Una seduta di corsa o di un altro sport (la palestra sta nel diario).
class SedutaFatta {
  final DateTime data; // solo giorno/mese/anno
  final String sport; // id dello sport
  final double km; // solo corsa
  final int minuti;
  final int fatica; // 1-10, solo altri sport (0 = non indicata)
  final String note;

  const SedutaFatta({
    required this.data,
    required this.minuti,
    this.sport = 'corsa',
    this.km = 0,
    this.fatica = 0,
    this.note = '',
  });

  String get riassunto => sport == 'corsa'
      ? '${formattaKg(km)} km · $minuti min'
      : '${km > 0 ? '${formattaKg(km)} km · ' : ''}'
          '$minuti min · fatica $fatica/10';

  Map<String, dynamic> toJson() {
    return {
      'data': data.toIso8601String(),
      'sport': sport,
      'km': km,
      'minuti': minuti,
      'fatica': fatica,
      'note': note,
    };
  }

  factory SedutaFatta.fromJson(Map<String, dynamic> json) {
    return SedutaFatta(
      data: DateTime.parse(json['data'] as String),
      sport: json['sport'] as String? ?? 'corsa',
      km: (json['km'] as num).toDouble(),
      minuti: json['minuti'] as int,
      fatica: json['fatica'] as int? ?? 0,
      note: json['note'] as String? ?? '',
    );
  }
}
