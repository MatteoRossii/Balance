// ============================================================
// diario.dart – il diario degli allenamenti (solo dati e regole, niente grafica)
// ============================================================

import 'package:freezed_annotation/freezed_annotation.dart';

import 'check_in.dart'; // stessoGiorno
import 'package:balance/features/scheda/scheda.dart'; // Scheda, GiornoAllenamento

part 'diario.freezed.dart';
part 'diario.g.dart';

// Un blocco di serie come l'hai fatto DAVVERO: kg e ripetizioni di ogni serie.
@Freezed(makeCollectionsUnmodifiable: false)
abstract class BloccoFatto with _$BloccoFatto {
  const factory BloccoFatto({
    required double carico, // kg usati
    required int ripetizioniPreviste, // quelle del piano, es. 6
    // Una per serie: [6, 5, 4] = 3 serie, la terza da 4 ripetizioni.
    required List<int> ripetizioniFatte,
  }) = _BloccoFatto;

  factory BloccoFatto.fromJson(Map<String, dynamic> json) =>
      _$BloccoFattoFromJson(json);
}

// Un esercizio come l'hai fatto DAVVERO: un BloccoFatto per ogni blocco.
@Freezed(makeCollectionsUnmodifiable: false)
abstract class EsercizioFatto with _$EsercizioFatto {
  const EsercizioFatto._();

  const factory EsercizioFatto({
    required String nome,
    required List<BloccoFatto> blocchi,
    // Spuntato "La prossima volta aumento": lo decidi tu (l'app non può
    // sapere se la tecnica era buona).
    @Default(false) bool aumenta,
    // true = fatto alleggerito (scarico).
    @Default(false) bool diScarico,
    // Nota di quel giorno ("dolore alla spalla"): '' = nessuna.
    @Default('') String note,
    // Se l'hai fatto al posto di un altro (macchina occupata), il nome di
    // quello della scheda; '' = nessuna sostituzione.
    @Default('') String alPostoDi,
  }) = _EsercizioFatto;

  // Quale esercizio della scheda "copre".
  String get posto => alPostoDi.isEmpty ? nome : alPostoDi;

  // Riassunto in una riga: "40 kg · 8-8  +  30 kg · 12".
  String get riassunto {
    return [
      for (final blocco in blocchi)
        '${formattaKg(blocco.carico)} kg · ${blocco.ripetizioniFatte.join('-')}',
    ].join('  +  ');
  }

  // Formato vecchio (prima dei blocchi): un solo blocco, scritto
  // direttamente nell'esercizio. Lo trasformiamo prima di leggerlo.
  factory EsercizioFatto.fromJson(Map<String, dynamic> json) =>
      _$EsercizioFattoFromJson(
        json.containsKey('blocchi') ? json : {...json, 'blocchi': [json]},
      );
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class AllenamentoFatto with _$AllenamentoFatto {
  const factory AllenamentoFatto({
    // Solo giorno/mese/anno (senza ore), come nel CheckIn.
    required DateTime data,
    // Nome del giorno della scheda: "A", "B"... (il nome, non la posizione:
    // se riordini o elimini giorni, il nome resta giusto).
    required String nomeGiorno,
    // Gli esercizi con i kg usati DAVVERO quel giorno: una copia,
    // così se la scheda cambia, lo storico resta com'era.
    required List<EsercizioFatto> esercizi,
    // true = fatto durante la settimana di scarico.
    @Default(false) bool diScarico,
  }) = _AllenamentoFatto;

  factory AllenamentoFatto.fromJson(Map<String, dynamic> json) =>
      _$AllenamentoFattoFromJson(json);
}

// La BOZZA dell'allenamento di oggi: gli esercizi già segnati mentre ti
// alleni, in attesa del "Salva allenamento" finale. Si salva sul telefono
// a ogni esercizio, così non perdi niente se l'iPhone si blocca o Safari
// ricarica la pagina. Vale solo per oggi e per quel giorno della scheda.
@Freezed(makeCollectionsUnmodifiable: false)
abstract class BozzaAllenamento with _$BozzaAllenamento {
  const BozzaAllenamento._();

  const factory BozzaAllenamento({
    required DateTime data, // solo giorno/mese/anno
    required String nomeGiorno, // il giorno della scheda: "Giorno A"...
    required List<EsercizioFatto> fatti, // solo gli esercizi già segnati
  }) = _BozzaAllenamento;

  // Una bozza NUOVA con questo esercizio dentro: se era già segnato
  // (lo stai correggendo) prende il suo posto, altrimenti si aggiunge.
  BozzaAllenamento conEsercizio(EsercizioFatto nuovo) {
    final lista = [
      for (final fatto in fatti)
        if (fatto.posto != nuovo.posto) fatto,
      nuovo,
    ];
    return copyWith(fatti: lista);
  }

  factory BozzaAllenamento.fromJson(Map<String, dynamic> json) =>
      _$BozzaAllenamentoFromJson(json);
}

// ============================================================
// REGOLE sul diario (solo logica, niente grafica)
// ============================================================

// 60.0 → "60", 62.5 → "62.5": i kg senza ".0" inutile.
String formattaKg(double kg) {
  return kg == kg.roundToDouble() ? kg.toInt().toString() : kg.toString();
}

// REGOLA: il giorno di oggi è quello DOPO l'ultimo fatto (A → B → C → A).
// Se il diario è vuoto, o il giorno dell'ultimo allenamento non esiste
// più nella scheda, si riparte dal primo.
GiornoAllenamento giornoDiOggi(Scheda scheda, List<AllenamentoFatto> diario) {
  if (diario.isEmpty) {
    return scheda.giorni.first;
  }
  final posizione = scheda.giorni.indexWhere(
    (giorno) => giorno.nome == diario.last.nomeGiorno,
  );
  if (posizione == -1) {
    return scheda.giorni.first;
  }
  // % = resto della divisione: dopo l'ultimo giorno si torna al primo.
  return scheda.giorni[(posizione + 1) % scheda.giorni.length];
}

// L'allenamento segnato oggi, oppure null se oggi non hai ancora fatto.
AllenamentoFatto? allenamentoDiOggi(
  List<AllenamentoFatto> diario,
  DateTime oggi,
) {
  for (final allenamento in diario) {
    if (stessoGiorno(allenamento.data, oggi)) {
      return allenamento;
    }
  }
  return null;
}

// L'ultima volta che hai fatto quell'esercizio (cercando dal più recente),
// oppure null se non l'hai mai fatto. Gli allenamenti di scarico si saltano:
// dopo lo scarico si riparte dai kg veri.
EsercizioFatto? ultimaVolta(List<AllenamentoFatto> diario, String nome) {
  for (final allenamento in diario.reversed) {
    if (allenamento.diScarico) {
      continue;
    }
    for (final esercizio in allenamento.esercizi) {
      if (esercizio.nome == nome && !esercizio.diScarico) {
        return esercizio;
      }
    }
  }
  return null;
}

// Legge i kg scritti dall'utente ("62,5" o "62.5"). null se non validi.
double? leggiKg(String testo) {
  final kg = double.tryParse(testo.trim().replaceAll(',', '.'));
  if (kg == null || kg < 0) {
    return null;
  }
  return kg;
}

// Legge le ripetizioni "6-5-4" → [6, 5, 4]. null se qualcosa non va:
// un pezzo non è un numero, oppure i numeri non sono tanti quante le serie.
List<int>? leggiRipetizioni(String testo, int serie) {
  final numeri = <int>[];
  for (final pezzo in testo.split('-')) {
    final numero = int.tryParse(pezzo.trim());
    if (numero == null || numero < 0) {
      return null;
    }
    numeri.add(numero);
  }
  if (numeri.length != serie) {
    return null;
  }
  return numeri;
}

// Una copia dell'esercizio con i kg a zero (stesse serie e ripetizioni).
Esercizio conKgAZero(Esercizio e) => Esercizio(
      nome: e.nome,
      blocchi: [
        for (final b in e.blocchi)
          BloccoSerie(serie: b.serie, ripetizioni: b.ripetizioni, carico: 0),
      ],
    );

// REGOLA: la bozza conta solo se è di OGGI e del giorno della scheda che
// tocca adesso. Una bozza di ieri (o di un altro giorno) si ignora.
BozzaAllenamento? bozzaDiOggi(
  BozzaAllenamento? bozza,
  GiornoAllenamento giorno,
  DateTime oggi,
) {
  if (bozza == null) {
    return null;
  }
  if (!stessoGiorno(bozza.data, oggi) || bozza.nomeGiorno != giorno.nome) {
    return null;
  }
  return bozza;
}

// L'esercizio della scheda dopo che l'hai fatto: ogni blocco prende i kg
// fatti SOLO se sono maggiori, mai meno. Serie e ripetizioni non cambiano.
// Se non l'hai fatto (null) o i blocchi sono cambiati, resta com'è.
Esercizio conKgSaliti(Esercizio vecchio, EsercizioFatto? fatto) {
  if (fatto == null || fatto.blocchi.length != vecchio.blocchi.length) {
    return vecchio;
  }
  return Esercizio(
    nome: vecchio.nome,
    note: vecchio.note,
    muscoli: vecchio.muscoli,
    multiarticolare: vecchio.multiarticolare,
    blocchi: [
      for (var j = 0; j < vecchio.blocchi.length; j++)
        BloccoSerie(
          serie: vecchio.blocchi[j].serie,
          ripetizioni: vecchio.blocchi[j].ripetizioni,
          carico: fatto.blocchi[j].carico > vecchio.blocchi[j].carico
              ? fatto.blocchi[j].carico
              : vecchio.blocchi[j].carico,
        ),
    ],
  );
}
