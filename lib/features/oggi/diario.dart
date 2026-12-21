// ============================================================
// diario.dart – il diario degli allenamenti (solo dati e regole, niente grafica)
// ============================================================

import 'check_in.dart'; // stessoGiorno
import 'package:balance/features/scheda/scheda.dart'; // Scheda, GiornoAllenamento

// Un blocco di serie come l'hai fatto DAVVERO: kg e ripetizioni di ogni serie.
class BloccoFatto {
  final double carico; // kg usati
  final int ripetizioniPreviste; // quelle del piano, es. 6
  // Una per serie: [6, 5, 4] = 3 serie, la terza da 4 ripetizioni.
  final List<int> ripetizioniFatte;

  const BloccoFatto({
    required this.carico,
    required this.ripetizioniPreviste,
    required this.ripetizioniFatte,
  });

  Map<String, dynamic> toJson() {
    return {
      'carico': carico,
      'ripetizioniPreviste': ripetizioniPreviste,
      'ripetizioniFatte': ripetizioniFatte,
    };
  }

  factory BloccoFatto.fromJson(Map<String, dynamic> json) {
    return BloccoFatto(
      carico: (json['carico'] as num).toDouble(),
      ripetizioniPreviste: json['ripetizioniPreviste'] as int,
      // Dal JSON arriva List<dynamic>: .cast<int>() la trasforma in List<int>.
      ripetizioniFatte: (json['ripetizioniFatte'] as List).cast<int>(),
    );
  }
}

// Un esercizio come l'hai fatto DAVVERO: un BloccoFatto per ogni blocco.
class EsercizioFatto {
  final String nome;
  final List<BloccoFatto> blocchi;

  // Spuntato "La prossima volta aumento": lo decidi tu (l'app non può
  // sapere se la tecnica era buona).
  final bool aumenta;

  // true = fatto alleggerito (scarico).
  final bool diScarico;

  // Nota di quel giorno ("dolore alla spalla"): '' = nessuna.
  final String note;

  // Se l'hai fatto al posto di un altro (macchina occupata), il nome di
  // quello della scheda; '' = nessuna sostituzione.
  final String alPostoDi;

  const EsercizioFatto({
    required this.nome,
    required this.blocchi,
    this.aumenta = false,
    this.diScarico = false,
    this.note = '',
    this.alPostoDi = '',
  });

  // Quale esercizio della scheda "copre".
  String get posto => alPostoDi.isEmpty ? nome : alPostoDi;

  // Riassunto in una riga: "40 kg · 8-8  +  30 kg · 12".
  String get riassunto {
    return [
      for (final blocco in blocchi)
        '${formattaKg(blocco.carico)} kg · ${blocco.ripetizioniFatte.join('-')}',
    ].join('  +  ');
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'blocchi': [for (final blocco in blocchi) blocco.toJson()],
      'aumenta': aumenta,
      'diScarico': diScarico,
      'note': note,
      'alPostoDi': alPostoDi,
    };
  }

  factory EsercizioFatto.fromJson(Map<String, dynamic> json) {
    final List<BloccoFatto> blocchi;
    if (json.containsKey('blocchi')) {
      blocchi = [
        for (final mappa in json['blocchi'] as List)
          BloccoFatto.fromJson(mappa as Map<String, dynamic>),
      ];
    } else {
      // Formato vecchio (prima dei blocchi): un solo blocco.
      blocchi = [BloccoFatto.fromJson(json)];
    }
    return EsercizioFatto(
      nome: json['nome'] as String,
      blocchi: blocchi,
      // I dati salvati prima non hanno questa voce: vale "no".
      aumenta: json['aumenta'] as bool? ?? false,
      diScarico: json['diScarico'] as bool? ?? false,
      note: json['note'] as String? ?? '',
      alPostoDi: json['alPostoDi'] as String? ?? '',
    );
  }
}

class AllenamentoFatto {
  // Solo giorno/mese/anno (senza ore), come nel CheckIn.
  final DateTime data;
  // Nome del giorno della scheda: "A", "B"... (il nome, non la posizione:
  // se riordini o elimini giorni, il nome resta giusto).
  final String nomeGiorno;
  // Gli esercizi con i kg usati DAVVERO quel giorno: una copia,
  // così se la scheda cambia, lo storico resta com'era.
  final List<EsercizioFatto> esercizi;

  // true = fatto durante la settimana di scarico.
  final bool diScarico;

  const AllenamentoFatto({
    required this.data,
    required this.nomeGiorno,
    required this.esercizi,
    this.diScarico = false,
  });

  // --- SALVATAGGIO (JSON) ---
  Map<String, dynamic> toJson() {
    return {
      'data': data.toIso8601String(),
      'nomeGiorno': nomeGiorno,
      'diScarico': diScarico,
      // Ogni esercizio sa già trasformarsi in mappa: lo chiediamo a lui.
      'esercizi': [for (final esercizio in esercizi) esercizio.toJson()],
    };
  }

  factory AllenamentoFatto.fromJson(Map<String, dynamic> json) {
    return AllenamentoFatto(
      data: DateTime.parse(json['data'] as String),
      nomeGiorno: json['nomeGiorno'] as String,
      diScarico: json['diScarico'] as bool? ?? false,
      // Il viaggio inverso: da ogni mappa salvata ricostruiamo un Esercizio.
      esercizi: [
        for (final mappa in json['esercizi'] as List)
          EsercizioFatto.fromJson(mappa as Map<String, dynamic>),
      ],
    );
  }
}

// La BOZZA dell'allenamento di oggi: gli esercizi già segnati mentre ti
// alleni, in attesa del "Salva allenamento" finale. Si salva sul telefono
// a ogni esercizio, così non perdi niente se l'iPhone si blocca o Safari
// ricarica la pagina. Vale solo per oggi e per quel giorno della scheda.
class BozzaAllenamento {
  final DateTime data; // solo giorno/mese/anno
  final String nomeGiorno; // il giorno della scheda: "Giorno A"...
  final List<EsercizioFatto> fatti; // solo gli esercizi già segnati

  const BozzaAllenamento({
    required this.data,
    required this.nomeGiorno,
    required this.fatti,
  });

  // Una bozza NUOVA con questo esercizio dentro: se era già segnato
  // (lo stai correggendo) prende il suo posto, altrimenti si aggiunge.
  // I campi sono final: non si modifica la bozza, se ne crea una nuova.
  BozzaAllenamento conEsercizio(EsercizioFatto nuovo) {
    final lista = [
      for (final fatto in fatti)
        if (fatto.posto != nuovo.posto) fatto,
      nuovo,
    ];
    return BozzaAllenamento(data: data, nomeGiorno: nomeGiorno, fatti: lista);
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toIso8601String(),
      'nomeGiorno': nomeGiorno,
      'fatti': [for (final fatto in fatti) fatto.toJson()],
    };
  }

  factory BozzaAllenamento.fromJson(Map<String, dynamic> json) {
    return BozzaAllenamento(
      data: DateTime.parse(json['data'] as String),
      nomeGiorno: json['nomeGiorno'] as String,
      fatti: [
        for (final mappa in json['fatti'] as List)
          EsercizioFatto.fromJson(mappa as Map<String, dynamic>),
      ],
    );
  }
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
