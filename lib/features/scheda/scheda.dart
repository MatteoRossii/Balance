import 'package:freezed_annotation/freezed_annotation.dart';

import 'settimana.dart';

part 'scheda.freezed.dart';
part 'scheda.g.dart';

// I muscoli dell'app: usati nel check-in e negli esercizi.
const elencoMuscoli = [
  'Petto',
  'Schiena',
  'Spalle',
  'Bicipiti',
  'Tricipiti',
  'Addome',
  'Quadricipiti',
  'Femorali',
  'Glutei',
  'Polpacci',
];

// Un blocco di serie uguali: es. "2 serie da 8 ripetizioni con 40 kg".
// Un esercizio normale (4 × 8 con 60 kg) ha un blocco solo; un esercizio
// con serie diverse (back-off, dropset, piramide) ne ha di più.
//
// Le classi di dati usano freezed: scriviamo solo i campi e build_runner
// genera copyWith, ==, toString e il JSON (vedi CLAUDE.md, "Comandi utili").
// makeCollectionsUnmodifiable: false = le liste restano modificabili
// (il codice fa .add e .remove su esercizi e giorni).
@freezed
abstract class BloccoSerie with _$BloccoSerie {
  const BloccoSerie._();

  const factory BloccoSerie({
    required int serie,
    required int ripetizioni,
    @Default(0) double carico, // in kg; 0 = corpo libero
  }) = _BloccoSerie;

  // Kg totali sollevati dal blocco: serie × ripetizioni × carico.
  double volume() {
    return serie * ripetizioni * carico;
  }

  factory BloccoSerie.fromJson(Map<String, dynamic> json) =>
      _$BloccoSerieFromJson(json);
}

// Un esercizio della scheda: es. T-bar, con i suoi blocchi di serie
// (2 × 8 con 40 kg, poi 1 × 12 con 30 kg) e una nota facoltativa.
@Freezed(makeCollectionsUnmodifiable: false)
abstract class Esercizio with _$Esercizio {
  const Esercizio._();

  const factory Esercizio({
    required String nome,
    required List<BloccoSerie> blocchi,
    @Default('') String note, // es. "superset con curl"; '' = nessuna nota
    @Default([]) List<String> muscoli, // muscoli principali (elencoMuscoli)
    @Default(false) bool multiarticolare, // squat, panca...
  }) = _Esercizio;

  // Volume = kg totali sollevati: somma dei volumi dei blocchi.
  // Servirà nella sezione Progressi per il carico settimanale.
  double volume() {
    var totale = 0.0;
    for (final blocco in blocchi) {
      totale += blocco.volume();
    }
    return totale;
  }

  // Il JSON lo genera freezed. Prima, però, sistemiamo il formato VECCHIO
  // (prima dei blocchi): serie, ripetizioni e carico stavano direttamente
  // nell'esercizio. Diventano un blocco solo, così la scheda già salvata
  // sul telefono non si perde.
  factory Esercizio.fromJson(Map<String, dynamic> json) => _$EsercizioFromJson(
        json.containsKey('blocchi') ? json : {...json, 'blocchi': [json]},
      );
}

// Un giorno della scheda: es. giorno "A" con i suoi esercizi.
// È il contenuto mostrato quando scegli A / B / C nella sezione Scheda.
@Freezed(makeCollectionsUnmodifiable: false)
abstract class GiornoAllenamento with _$GiornoAllenamento {
  // Nessun valore predefinito: un giorno ha sempre un nome e una lista
  // di esercizi (al limite vuota, ma MODIFICABILE: [] e non const []).
  const factory GiornoAllenamento({
    required String nome, // es. "A" oppure "Petto e tricipiti"
    required String tipo,
    required List<Esercizio> esercizi, // nell'ordine in cui si eseguono
  }) = _GiornoAllenamento;

  factory GiornoAllenamento.fromJson(Map<String, dynamic> json) =>
      _$GiornoAllenamentoFromJson(json);
}

// Una programmazione già chiusa: basta sapere quando è iniziata e quanto
// doveva durare, le sedute stanno nel diario.
@freezed
abstract class Periodo with _$Periodo {
  const factory Periodo(
    DateTime inizio,
    int durata, // settimane
  ) = _Periodo;

  factory Periodo.fromJson(Map<String, dynamic> json) =>
      _$PeriodoFromJson(json);
}

// La scheda completa: i giorni (A, B, C...) e la durata della programmazione.
// Il JSON di Scheda resta scritto a mano (toJson / fromJson qui sotto):
// legge ancora i formati vecchi e salva sport e settimana come testi.
// Per questo freezed qui NON lo genera (fromJson/toJson: false).
@Freezed(makeCollectionsUnmodifiable: false, fromJson: false, toJson: false)
abstract class Scheda with _$Scheda {
  const Scheda._();

  const factory Scheda({
    required List<GiornoAllenamento> giorni,
    required DateTime dataInizio, // primo giorno della programmazione
    required int durataSettimane, // es. 8 → "Settimana X di 8"
    // Le programmazioni chiuse, dalla più vecchia.
    @Default([]) List<Periodo> passate,

    // Scarico: quando è iniziata l'ultima settimana di scarico (null = mai)
    // e se hai rifiutato quella di fine programmazione.
    DateTime? inizioScarico,
    @Default(false) bool scaricoRifiutato,

    // Se lo scarico è mirato, il muscolo (null = tutta la scheda).
    String? muscoloScarico,
    // Per ogni muscolo: fino a questa data l'indolenzimento non si conta più.
    @Default({}) Map<String, DateTime> azzeramenti,

    // Gli sport che pratichi.
    @Default(Sport.pronti) List<Sport> sport,

    // La settimana tipo: 1 = lunedì ... 7 = domenica. Giorno assente =
    // riposo. Vuota = non impostata: ogni giorno è di palestra.
    @Default({}) Map<int, Impegno> settimana,
    DateTime? giorniDal, // da quando vale
    DateTime? recuperoRifiutato, // la seduta saltata a cui hai detto no
    // "Cambia attività": vale solo nel giorno cambioData.
    // 'riposo', 'corsa' oppure 'palestra:Giorno B'.
    DateTime? cambioData,
    String? cambio,
  }) = _Scheda;

  // copyWith (generato) = "la stessa scheda, ma con questi campi diversi".
  // Anche copyWith(cambio: null) mette davvero null.
  Scheda conSettimana(Map<int, Impegno> nuova, DateTime dal) {
    return copyWith(settimana: nuova, giorniDal: dal);
  }

  // Togliere uno sport lo toglie anche dalla settimana.
  Scheda conSport(List<Sport> nuovi) {
    return copyWith(
      sport: nuovi,
      settimana: {
        for (final voce in settimana.entries)
          if (nuovi.contains(voce.value.sport)) voce.key: voce.value,
      },
      cambioData: null,
      cambio: null,
    );
  }

  Scheda conRecuperoRifiutato(DateTime saltato) {
    return copyWith(recuperoRifiutato: saltato);
  }

  // scelta null = si torna alla settimana tipo.
  Scheda conCambio(DateTime giorno, String? scelta) {
    return scelta == null
        ? copyWith(cambioData: null, cambio: null)
        : copyWith(cambioData: giorno, cambio: scelta);
  }

  // Una copia della scheda con lo scarico cambiato (il resto è uguale).
  Scheda conScarico({
    DateTime? inizio,
    bool rifiutato = false,
    String? muscolo,
    Map<String, DateTime>? azzeramenti,
  }) {
    return copyWith(
      inizioScarico: inizio,
      scaricoRifiutato: rifiutato,
      muscoloScarico: muscolo,
      azzeramenti: azzeramenti ?? this.azzeramenti,
    );
  }

  // Le programmazioni passate dopo aver cambiato quella attuale. `nuova` =
  // quella di prima è finita e va ricordata; altrimenti stai solo correggendo.
  // Quelle che iniziano dal nuovo inizio in poi spariscono (si accavallano).
  List<Periodo> passateCon(DateTime nuovoInizio, {required bool nuova}) => [
        for (final p in [
          ...passate,
          if (nuova) Periodo(dataInizio, durataSettimane),
        ])
          if (p.inizio.isBefore(nuovoInizio)) p,
      ];

  // Settimana in cui siamo, contando da 1 (non da 0).
  // È un getter: si legge come un campo (scheda.settimanaCorrente),
  // ma il valore viene ricalcolato ogni volta, quindi è sempre aggiornato.
  int get settimanaCorrente {
    final now = DateTime.now();
    // Tempo trascorso dall'inizio (un oggetto Duration).
    final differenza = now.difference(dataInizio);
    // Solo i giorni interi passati: il primo giorno vale 0.
    final giorniPassati = differenza.inDays;
    // ~/ è la divisione intera: 0-6 giorni → 0, 7-13 → 1, ...
    final settimane = giorniPassati ~/ 7;
    // +1 perché per noi la prima settimana è la "settimana 1".
    return settimane + 1;
  }

  // REGOLA: la programmazione è finita quando abbiamo superato l'ultima
  // settimana (es. settimana 9 di una scheda da 8).
  // Servirà per proporre la settimana di scarico, caso (a) del CLAUDE.md.
  bool get programmazioneFinita {
    return settimanaCorrente > durataSettimane;
  }

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      // Una data non è testo: la scriviamo nel formato standard
      // "2026-11-03T00:00:00.000", che poi DateTime.parse sa rileggere.
      'dataInizio': dataInizio.toIso8601String(),
      'durataSettimane': durataSettimane,
      'passate': [for (final p in passate) p.toJson()],
      'inizioScarico': inizioScarico?.toIso8601String(),
      'scaricoRifiutato': scaricoRifiutato,
      'muscoloScarico': muscoloScarico,
      'sport': [for (final s in sport) s.id],
      'settimana': {
        for (final voce in settimana.entries) '${voce.key}': voce.value.codice,
      },
      'giorniDal': giorniDal?.toIso8601String(),
      'recuperoRifiutato': recuperoRifiutato?.toIso8601String(),
      'cambioData': cambioData?.toIso8601String(),
      'cambio': cambio,
      'azzeramenti': {
        for (final voce in azzeramenti.entries)
          voce.key: voce.value.toIso8601String(),
      },
      'giorni': [for (final giorno in giorni) giorno.toJson()],
    };
  }

  factory Scheda.fromJson(Map<String, dynamic> json) {
    return Scheda(
      dataInizio: DateTime.parse(json['dataInizio'] as String),
      durataSettimane: json['durataSettimane'] as int,
      passate: [
        for (final m in json['passate'] as List? ?? const [])
          Periodo.fromJson(m as Map<String, dynamic>),
      ],
      // Nei dati vecchi queste voci non ci sono.
      inizioScarico: DateTime.tryParse(json['inizioScarico'] as String? ?? ''),
      scaricoRifiutato: json['scaricoRifiutato'] as bool? ?? false,
      muscoloScarico: json['muscoloScarico'] as String?,
      // Dati salvati prima della scelta degli sport: palestra e corsa.
      sport: (json['sport'] as List?)
              ?.map((id) => Sport.daId(id as String))
              .toList() ??
          Sport.pronti,
      settimana: _leggiSettimana(json),
      giorniDal: DateTime.tryParse(json['giorniDal'] as String? ?? ''),
      recuperoRifiutato:
          DateTime.tryParse(json['recuperoRifiutato'] as String? ?? ''),
      cambioData: DateTime.tryParse(json['cambioData'] as String? ?? ''),
      cambio: json['cambio'] as String?,
      azzeramenti: {
        for (final voce in (json['azzeramenti'] as Map? ?? const {}).entries)
          voce.key as String: DateTime.parse(voce.value as String),
      },
      giorni: [
        for (final mappa in json['giorni'] as List)
          GiornoAllenamento.fromJson(mappa as Map<String, dynamic>),
      ],
    );
  }
}

Map<int, Impegno> _leggiSettimana(Map<String, dynamic> json) {
  final salvata = json['settimana'] as Map?;
  if (salvata == null) {
    // Formato vecchio: solo i giorni di allenamento, tutti di palestra.
    return {
      for (final g in json['giorniAllenamento'] as List? ?? const [])
        g as int: const Impegno(Sport.palestra),
    };
  }
  final settimana = <int, Impegno>{};
  for (final voce in salvata.entries) {
    final impegno = Impegno.daCodice(voce.value as String);
    if (impegno != null) {
      settimana[int.parse(voce.key as String)] = impegno;
    }
  }
  return settimana;
}
