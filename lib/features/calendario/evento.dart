// ============================================================
// evento.dart – esami e impegni del Calendario (solo dati)
//
// Un evento ha un nome, un giorno e un tipo. Il giorno basta:
// niente ora (per ora).
//
// Questa classe usa freezed: scriviamo solo i campi, e
// `dart run build_runner build` genera in evento.freezed.dart
// copyWith, ==, hashCode, toString e in evento.g.dart il JSON.
// ============================================================

import 'package:freezed_annotation/freezed_annotation.dart';

// "part" = questo file è completato da altri due file generati.
// Se non esistono ancora, l'editor segna errore: lancia build_runner.
part 'evento.freezed.dart';
part 'evento.g.dart';

// enum = elenco chiuso di valori. Un evento è un esame OPPURE un impegno.
// Nel JSON finisce come testo: "esame" o "impegno" (come prima).
enum TipoEvento { esame, impegno }

@freezed
abstract class Evento with _$Evento {
  const factory Evento({
    required String nome,
    required DateTime data, // solo giorno/mese/anno (ore a zero)
    required TipoEvento tipo,
  }) = _Evento;

  // Il JSON è generato: legge/scrive nome, data (testo ISO) e tipo.
  factory Evento.fromJson(Map<String, dynamic> json) => _$EventoFromJson(json);
}
