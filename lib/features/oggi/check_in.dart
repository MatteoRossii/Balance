// ============================================================
// check_in.dart – il check-in giornaliero (solo dati, niente grafica)
//
// Ogni giorno ha al massimo un CheckIn. Lo storico NON si mostra
// all'utente: serve alle regole (scarico per indolenzimento,
// consiglio di oggi).
// ============================================================

import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_in.freezed.dart';
part 'check_in.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class CheckIn with _$CheckIn {
  const CheckIn._();

  const factory CheckIn({
    // Solo giorno/mese/anno (senza ore): così "oggi alle 8" e
    // "oggi alle 21" sono lo stesso giorno.
    required DateTime data,
    // Come ti senti: 1 (Distrutto) ... 5 (Al top).
    required int sensazione,
    // Muscoli indolenziti. Lista vuota = nessun dolore.
    // Lista e non Set: il JSON conosce le liste ma non i Set.
    required List<String> muscoliDoloranti,
  }) = _CheckIn;

  // Getter: "c'era indolenzimento quel giorno?"
  // isNotEmpty = la lista ha almeno un elemento.
  bool get haDolori => muscoliDoloranti.isNotEmpty;

  factory CheckIn.fromJson(Map<String, dynamic> json) =>
      _$CheckInFromJson(json);
}

// true se due date cadono nello stesso giorno (le ore non contano).
bool stessoGiorno(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
