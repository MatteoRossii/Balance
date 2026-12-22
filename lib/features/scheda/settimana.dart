// ============================================================
// settimana.dart – la settimana tipo e le corse (solo dati)
//
// Ogni giorno della settimana ha al massimo UNA attività. Per aggiungere
// uno sport: una voce in Sport e la sua finestra di registrazione.
// ============================================================

import 'package:balance/features/oggi/diario.dart'; // formattaKg
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settimana.freezed.dart';
part 'settimana.g.dart';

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
@freezed
abstract class Impegno with _$Impegno {
  const Impegno._();

  const factory Impegno(
    Sport sport, {
    @Default(false) bool facoltativo,
  }) = _Impegno;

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
@freezed
abstract class SedutaFatta with _$SedutaFatta {
  const SedutaFatta._();

  const factory SedutaFatta({
    required DateTime data, // solo giorno/mese/anno
    required int minuti,
    @Default('corsa') String sport, // id dello sport
    @Default(0) double km, // solo corsa
    @Default(0) int fatica, // 1-10, solo altri sport (0 = non indicata)
    @Default('') String note,
  }) = _SedutaFatta;

  String get riassunto => sport == 'corsa'
      ? '${formattaKg(km)} km · $minuti min'
      : '${km > 0 ? '${formattaKg(km)} km · ' : ''}'
          '$minuti min · fatica $fatica/10';

  factory SedutaFatta.fromJson(Map<String, dynamic> json) =>
      _$SedutaFattaFromJson(json);
}
