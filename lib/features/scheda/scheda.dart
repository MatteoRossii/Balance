import 'settimana.dart';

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
class BloccoSerie {
  final int serie;
  final int ripetizioni;
  final double carico; // in kg; 0 = corpo libero

  const BloccoSerie({
    required this.serie,
    required this.ripetizioni,
    this.carico = 0,
  });

  // Kg totali sollevati dal blocco: serie × ripetizioni × carico.
  double volume() {
    return serie * ripetizioni * carico;
  }

  Map<String, dynamic> toJson() {
    return {'serie': serie, 'ripetizioni': ripetizioni, 'carico': carico};
  }

  factory BloccoSerie.fromJson(Map<String, dynamic> json) {
    return BloccoSerie(
      serie: json['serie'] as int,
      ripetizioni: json['ripetizioni'] as int,
      // Nel JSON 60.0 diventa 60: `num` accetta sia interi sia decimali,
      // toDouble() lo riporta a double.
      carico: (json['carico'] as num).toDouble(),
    );
  }
}

// Un esercizio della scheda: es. T-bar, con i suoi blocchi di serie
// (2 × 8 con 40 kg, poi 1 × 12 con 30 kg) e una nota facoltativa.
class Esercizio {
  final String nome;
  final List<BloccoSerie> blocchi;
  final String note; // es. "superset con curl"; '' = nessuna nota

  final List<String> muscoli; // muscoli principali (da elencoMuscoli)
  final bool multiarticolare; // muove più articolazioni (squat, panca...)

  const Esercizio({
    required this.nome,
    required this.blocchi,
    this.note = '',
    this.muscoli = const [],
    this.multiarticolare = false,
  });

  // Volume = kg totali sollevati: somma dei volumi dei blocchi.
  // Servirà nella sezione Progressi per il carico settimanale.
  double volume() {
    var totale = 0.0;
    for (final blocco in blocchi) {
      totale += blocco.volume();
    }
    return totale;
  }

  // --- SALVATAGGIO (JSON) ---
  // Trasforma l'esercizio in una "mappa" (etichetta → valore):
  // il formato che si può scrivere come testo JSON e salvare.
  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'blocchi': [for (final blocco in blocchi) blocco.toJson()],
      'note': note,
      'muscoli': muscoli,
      'multiarticolare': multiarticolare,
    };
  }

  // Il viaggio inverso: ricostruisce un esercizio da una mappa letta dal JSON.
  // `factory` = un costruttore che prepara i valori e poi crea l'oggetto.
  factory Esercizio.fromJson(Map<String, dynamic> json) {
    final List<BloccoSerie> blocchi;
    if (json.containsKey('blocchi')) {
      // Formato nuovo: una mappa per ogni blocco.
      blocchi = [
        for (final mappa in json['blocchi'] as List)
          BloccoSerie.fromJson(mappa as Map<String, dynamic>),
      ];
    } else {
      // Formato VECCHIO (prima dei blocchi): serie, ripetizioni e carico
      // stavano direttamente nell'esercizio. Diventano un blocco solo,
      // così la scheda già salvata sul telefono non si perde.
      blocchi = [BloccoSerie.fromJson(json)];
    }
    return Esercizio(
      nome: json['nome'] as String,
      blocchi: blocchi,
      // Nei dati vecchi la nota non c'è: ?? '' = "se manca, vuota".
      note: (json['note'] as String?) ?? '',
      muscoli: (json['muscoli'] as List?)?.cast<String>() ?? const [],
      multiarticolare: json['multiarticolare'] as bool? ?? false,
    );
  }
}

// Un giorno della scheda: es. giorno "A" con i suoi esercizi.
// È il contenuto mostrato quando scegli A / B / C nella sezione Scheda.
class GiornoAllenamento {
  final String nome; // es. "A" oppure "Petto e tricipiti"
  final String tipo;
  final List<Esercizio> esercizi; // nell'ordine in cui si eseguono

  // Nessun valore predefinito: un giorno ha sempre un nome e una lista
  // di esercizi (al limite vuota, ma MODIFICABILE: [] e non const []).
  const GiornoAllenamento({
    required this.nome,
    required this.tipo,
    required this.esercizi,
  });

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'tipo': tipo,
      // Ogni esercizio si trasforma da solo ("collection for").
      'esercizi': [for (final esercizio in esercizi) esercizio.toJson()],
    };
  }

  factory GiornoAllenamento.fromJson(Map<String, dynamic> json) {
    return GiornoAllenamento(
      nome: json['nome'] as String,
      tipo: json['tipo'] as String,
      // Lista nuova (quindi modificabile) con un Esercizio per ogni mappa.
      esercizi: [
        for (final mappa in json['esercizi'] as List)
          Esercizio.fromJson(mappa as Map<String, dynamic>),
      ],
    );
  }
}

// Una programmazione già chiusa: basta sapere quando è iniziata e quanto
// doveva durare, le sedute stanno nel diario.
class Periodo {
  final DateTime inizio;
  final int durata; // settimane

  const Periodo(this.inizio, this.durata);

  Map<String, dynamic> toJson() =>
      {'inizio': inizio.toIso8601String(), 'durata': durata};

  factory Periodo.fromJson(Map<String, dynamic> json) => Periodo(
        DateTime.parse(json['inizio'] as String),
        json['durata'] as int,
      );
}

// La scheda completa: i giorni (A, B, C...) e la durata della programmazione.
class Scheda {
  final List<GiornoAllenamento> giorni;
  final DateTime dataInizio; // primo giorno della programmazione
  final int durataSettimane; // es. 8 → "Settimana X di 8"
  final List<Periodo> passate; // le programmazioni chiuse, dalla più vecchia

  // Scarico: quando è iniziata l'ultima settimana di scarico (null = mai)
  // e se hai rifiutato quella di fine programmazione.
  final DateTime? inizioScarico;
  final bool scaricoRifiutato;

  // Se lo scarico è mirato, il muscolo (null = tutta la scheda).
  final String? muscoloScarico;
  // Per ogni muscolo: fino a questa data l'indolenzimento non si conta più.
  final Map<String, DateTime> azzeramenti;

  // La settimana tipo: 1 = lunedì ... 7 = domenica. Giorno assente = riposo.
  // Vuota = non impostata: ogni giorno è di palestra.
  final Map<int, Impegno> settimana;
  final DateTime? giorniDal; // da quando vale
  final DateTime? recuperoRifiutato; // la seduta saltata a cui hai detto no
  // "Cambia attività": vale solo nel giorno cambioData.
  // 'riposo', 'corsa' oppure 'palestra:Giorno B'.
  final DateTime? cambioData;
  final String? cambio;

  // Gli sport che pratichi.
  final List<Sport> sport;

  const Scheda({
    required this.giorni,
    required this.dataInizio,
    required this.durataSettimane,
    this.passate = const [],
    this.inizioScarico,
    this.scaricoRifiutato = false,
    this.muscoloScarico,
    this.azzeramenti = const {},
    this.sport = Sport.pronti,
    this.settimana = const {},
    this.giorniDal,
    this.recuperoRifiutato,
    this.cambioData,
    this.cambio,
  });

  Scheda conSettimana(Map<int, Impegno> nuova, DateTime dal) {
    return _copia(settimana: nuova, giorniDal: dal);
  }

  // Togliere uno sport lo toglie anche dalla settimana.
  Scheda conSport(List<Sport> nuovi) {
    return _copia(
      sport: nuovi,
      settimana: {
        for (final voce in settimana.entries)
          if (nuovi.contains(voce.value.sport)) voce.key: voce.value,
      },
      togliCambio: true,
    );
  }

  Scheda conRecuperoRifiutato(DateTime saltato) {
    return _copia(recuperoRifiutato: saltato);
  }

  // scelta null = si torna alla settimana tipo.
  Scheda conCambio(DateTime giorno, String? scelta) {
    return _copia(
      cambioData: giorno,
      cambio: scelta,
      togliCambio: scelta == null,
    );
  }

  Scheda _copia({
    List<Sport>? sport,
    Map<int, Impegno>? settimana,
    DateTime? giorniDal,
    DateTime? recuperoRifiutato,
    DateTime? cambioData,
    String? cambio,
    bool togliCambio = false,
  }) {
    return Scheda(
      giorni: giorni,
      dataInizio: dataInizio,
      durataSettimane: durataSettimane,
      passate: passate,
      inizioScarico: inizioScarico,
      scaricoRifiutato: scaricoRifiutato,
      muscoloScarico: muscoloScarico,
      azzeramenti: azzeramenti,
      sport: sport ?? this.sport,
      settimana: settimana ?? this.settimana,
      giorniDal: giorniDal ?? this.giorniDal,
      recuperoRifiutato: recuperoRifiutato ?? this.recuperoRifiutato,
      cambioData: togliCambio ? null : cambioData ?? this.cambioData,
      cambio: togliCambio ? null : cambio ?? this.cambio,
    );
  }

  // Una copia della scheda con lo scarico cambiato (il resto è uguale).
  Scheda conScarico({
    DateTime? inizio,
    bool rifiutato = false,
    String? muscolo,
    Map<String, DateTime>? azzeramenti,
  }) {
    return Scheda(
      giorni: giorni,
      dataInizio: dataInizio,
      durataSettimane: durataSettimane,
      passate: passate,
      inizioScarico: inizio,
      scaricoRifiutato: rifiutato,
      muscoloScarico: muscolo,
      azzeramenti: azzeramenti ?? this.azzeramenti,
      sport: sport,
      settimana: settimana,
      giorniDal: giorniDal,
      recuperoRifiutato: recuperoRifiutato,
      cambioData: cambioData,
      cambio: cambio,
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
