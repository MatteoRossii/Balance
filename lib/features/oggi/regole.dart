// ============================================================
// regole.dart – le regole "se... allora..." (solo logica, niente grafica)
//
// Specifica completa: regole.md. Qui c'è solo ciò che è già costruito.
// Sono funzioni "pure": ricevono i dati e restituiscono un risultato.
// Niente widget, niente salvataggio, niente DateTime.now() qui dentro.
// ============================================================

import 'dart:math';

import 'check_in.dart';
import 'diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';

// Tutti i valori che si possono cambiare, in un posto solo (regole.md §7).
// Per cambiare una soglia si modifica il numero qui sotto, non le regole.
class ConfigRegole {
  const ConfigRegole();

  // --- Regola 3: energia (§4) ---
  // Energia di oggi "bassa" se il voto è questo o meno (1 = molto basso).
  final int energiaBassaMassimo = 2;

  // --- Aumento dei carichi ---
  // Di quanti kg proporre di salire.
  final double passoAumento = 2.5;

  // --- Settimana di scarico (§2) ---
  final double riduzioneSerie = 0.5; // -50%
  final double riduzioneCarico = 0.1; // -10%, solo multiarticolari
  final double riduzioneRipetizioni = 0.25; // -25%, solo corpo libero
  final double passoCarico = 2.5; // kg
  final int durataScaricoGiorni = 7;

  // --- Scarico mirato per indolenzimento (§3) ---
  final int sogliaIndolenzimento = 4;
  final double riduzioneCaricoMirato = 0.25; // -25%
}

// Il consiglio di oggi: una frase, oppure null se non c'è niente da dire.
//
// Principio 3 di regole.md: l'energia di UN giorno non cambia mai
// l'allenamento (né serie, né kg). Può solo dare un consiglio a parole.
String? consiglioDiOggi(
  CheckIn? checkIn, [
  ConfigRegole config = const ConfigRegole(),
]) {
  // Niente check-in oggi → niente consiglio.
  if (checkIn == null) {
    return null;
  }
  if (checkIn.sensazione <= config.energiaBassaMassimo) {
    return 'Livello di energia basso: prolunga il riscaldamento e regola '
        'l\'intensità in base alle prime serie.';
  }
  return null;
}

// Suggerimento di aumento: i kg da provare (uno per blocco), oppure null.
//
// Vale solo se l'ultima volta hai spuntato "La prossima volta aumento".
// È una proposta: la scheda cambia solo con i kg che usi davvero.
List<double>? kgDaProvare(
  EsercizioFatto? ultima,
  Esercizio esercizio, [
  ConfigRegole config = const ConfigRegole(),
]) {
  if (ultima == null ||
      !ultima.aumenta ||
      ultima.blocchi.length != esercizio.blocchi.length) {
    return null;
  }
  final proposti = [
    for (final blocco in ultima.blocchi) blocco.carico + config.passoAumento,
  ];
  // Se nella scheda hai già messo quei kg (o di più), non c'è niente da dire.
  for (var j = 0; j < proposti.length; j++) {
    if (proposti[j] > esercizio.blocchi[j].carico) {
      return proposti;
    }
  }
  return null;
}

// La versione di scarico di un esercizio: una COPIA, la scheda non cambia.
Esercizio esercizioDiScarico(
  Esercizio esercizio, [
  ConfigRegole config = const ConfigRegole(),
]) {
  return Esercizio(
    nome: esercizio.nome,
    note: esercizio.note,
    muscoli: esercizio.muscoli,
    multiarticolare: esercizio.multiarticolare,
    blocchi: [
      for (final blocco in esercizio.blocchi)
        _bloccoDiScarico(blocco, esercizio.multiarticolare, config),
    ],
  );
}

BloccoSerie _bloccoDiScarico(
  BloccoSerie blocco,
  bool multiarticolare,
  ConfigRegole config,
) {
  final serie = max(1, (blocco.serie * (1 - config.riduzioneSerie)).floor());
  var ripetizioni = blocco.ripetizioni;
  var carico = blocco.carico;

  if (carico == 0) {
    // Corpo libero: niente kg da togliere, si tolgono ripetizioni.
    ripetizioni =
        max(1, (ripetizioni * (1 - config.riduzioneRipetizioni)).floor());
  } else if (multiarticolare) {
    final passi = carico * (1 - config.riduzioneCarico) / config.passoCarico;
    final ridotto = passi.floor() * config.passoCarico;
    // Con carichi piccolissimi verrebbe 0: teniamo il minimo.
    carico = ridotto > 0 ? ridotto : min(carico, config.passoCarico);
  }

  return BloccoSerie(serie: serie, ripetizioni: ripetizioni, carico: carico);
}

// A che punto siamo con lo scarico.
enum StatoScarico {
  nessuno, // allenamento normale
  daProporre, // programmazione finita: Accetta o Rifiuta
  attivo, // settimana di scarico in corso
  concluso, // scarico di fine programmazione finito: si riparte
}

// Giorni interi da una data all'altra (le ore non contano; in UTC, così
// il cambio dell'ora legale non fa perdere un giorno).
int giorniTra(DateTime da, DateTime a) {
  return DateTime.utc(a.year, a.month, a.day)
      .difference(DateTime.utc(da.year, da.month, da.day))
      .inDays;
}

StatoScarico statoScarico(
  Scheda scheda,
  DateTime oggi, [
  ConfigRegole config = const ConfigRegole(),
]) {
  final finita =
      giorniTra(scheda.dataInizio, oggi) >= scheda.durataSettimane * 7;
  final inizio = scheda.inizioScarico;
  if (inizio != null) {
    if (giorniTra(inizio, oggi) < config.durataScaricoGiorni) {
      return StatoScarico.attivo;
    }
    // Era lo scarico di fine programmazione se è iniziato alla fine (o
    // nell'ultima settimana). Uno fatto a metà scheda non conta.
    final aFine = giorniTra(scheda.dataInizio, inizio) >=
        scheda.durataSettimane * 7 - config.durataScaricoGiorni;
    if (finita && aFine && scheda.muscoloScarico == null) {
      return StatoScarico.concluso;
    }
  }
  if (finita && !scheda.scaricoRifiutato) {
    return StatoScarico.daProporre;
  }
  return StatoScarico.nessuno;
}

// Il giorno di allenamento alleggerito (una copia).
GiornoAllenamento giornoDiScarico(GiornoAllenamento giorno) {
  return GiornoAllenamento(
    nome: giorno.nome,
    tipo: giorno.tipo,
    esercizi: [
      for (final esercizio in giorno.esercizi) esercizioDiScarico(esercizio),
    ],
  );
}

// Lo scarico mirato di un esercizio: meno serie e meno kg (anche nei
// complementari), ripetizioni invariate.
Esercizio esercizioDiScaricoMirato(
  Esercizio esercizio, [
  ConfigRegole config = const ConfigRegole(),
]) {
  double ridotto(double carico) {
    if (carico == 0) {
      return 0;
    }
    final passi =
        carico * (1 - config.riduzioneCaricoMirato) / config.passoCarico;
    final nuovo = passi.floor() * config.passoCarico;
    return nuovo > 0 ? nuovo : min(carico, config.passoCarico);
  }

  return Esercizio(
    nome: esercizio.nome,
    note: esercizio.note,
    muscoli: esercizio.muscoli,
    multiarticolare: esercizio.multiarticolare,
    blocchi: [
      for (final blocco in esercizio.blocchi)
        BloccoSerie(
          serie: max(1, (blocco.serie * (1 - config.riduzioneSerie)).floor()),
          ripetizioni: blocco.ripetizioni,
          carico: ridotto(blocco.carico),
        ),
    ],
  );
}

// Il giorno con alleggeriti solo gli esercizi di quel muscolo.
GiornoAllenamento giornoDiScaricoMirato(
  GiornoAllenamento giorno,
  String muscolo,
) {
  return GiornoAllenamento(
    nome: giorno.nome,
    tipo: giorno.tipo,
    esercizi: [
      for (final esercizio in giorno.esercizi)
        esercizio.muscoli.contains(muscolo)
            ? esercizioDiScaricoMirato(esercizio)
            : esercizio,
    ],
  );
}

// Per ogni muscolo: quante volte DI FILA era indolenzito in un giorno in
// cui andava allenato (§3). Contano i giorni del diario e oggi.
Map<String, int> contaIndolenzimento(
  Scheda scheda,
  List<CheckIn> checkIn,
  List<AllenamentoFatto> diario,
  DateTime oggi,
) {
  // (data, nome del giorno della scheda, era scarico di tutta la scheda)
  final sedute = [
    for (final fatto in diario) (fatto.data, fatto.nomeGiorno, fatto.diScarico),
    if (allenamentoDiOggi(diario, oggi) == null &&
        scheda.giorni.isNotEmpty &&
        pianoDi(scheda, oggi) == Sport.palestra)
      (oggi, giornoScelto(scheda, diario, oggi).nome, false),
  ];

  final conteggi = <String, int>{};
  for (final (data, nomeGiorno, diScarico) in sedute) {
    if (diScarico) {
      conteggi.clear(); // dopo uno scarico si riparte da zero
      continue;
    }
    CheckIn? quelGiorno;
    for (final c in checkIn) {
      if (stessoGiorno(c.data, data)) {
        quelGiorno = c;
      }
    }
    if (quelGiorno == null) {
      continue; // senza check-in il conteggio non cambia
    }
    final allenati = <String>{
      for (final giorno in scheda.giorni)
        if (giorno.nome == nomeGiorno)
          for (final esercizio in giorno.esercizi) ...esercizio.muscoli,
    };
    for (final muscolo in allenati) {
      final azzerato = scheda.azzeramenti[muscolo];
      if (azzerato != null && giorniTra(azzerato, data) <= 0) {
        continue;
      }
      conteggi[muscolo] = quelGiorno.muscoliDoloranti.contains(muscolo)
          ? (conteggi[muscolo] ?? 0) + 1
          : 0;
    }
  }
  return conteggi;
}

// Il muscolo per cui proporre lo scarico mirato, oppure null.
String? muscoloDaScaricare(
  Scheda scheda,
  List<CheckIn> checkIn,
  List<AllenamentoFatto> diario,
  DateTime oggi, [
  ConfigRegole config = const ConfigRegole(),
]) {
  // Uno scarico alla volta: niente proposta se ce n'è già uno, o se quello
  // di fine programmazione arriva entro una settimana.
  if (statoScarico(scheda, oggi, config) != StatoScarico.nessuno) {
    return null;
  }
  final mancano =
      scheda.durataSettimane * 7 - giorniTra(scheda.dataInizio, oggi);
  if (!scheda.scaricoRifiutato && mancano > 0 && mancano <= 7) {
    return null;
  }
  final conteggi = contaIndolenzimento(scheda, checkIn, diario, oggi);
  for (final muscolo in elencoMuscoli) {
    if ((conteggi[muscolo] ?? 0) >= config.sogliaIndolenzimento) {
      return muscolo;
    }
  }
  return null;
}

// ---------------- La settimana: cosa si fa oggi ----------------

// La scelta fatta con "Cambia attività", se vale per quel giorno.
String? cambioDi(Scheda scheda, DateTime giorno) {
  final data = scheda.cambioData;
  return data != null && stessoGiorno(data, giorno) ? scheda.cambio : null;
}

// Lo sport di quel giorno, oppure null = riposo.
Sport? pianoDi(Scheda scheda, DateTime giorno) {
  final cambio = cambioDi(scheda, giorno);
  if (cambio != null) {
    if (cambio == 'riposo') {
      return null;
    }
    return cambio.startsWith('palestra:') ? Sport.palestra : Sport.daId(cambio);
  }
  if (scheda.settimana.isEmpty) {
    // Settimana non impostata: ogni giorno il primo sport (palestra se c'è).
    if (scheda.sport.contains(Sport.palestra)) {
      return Sport.palestra;
    }
    return scheda.sport.isEmpty ? null : scheda.sport.first;
  }
  return scheda.settimana[giorno.weekday]?.sport;
}

// Il giorno della scheda da fare: quello scelto a mano, altrimenti il
// prossimo del giro A → B → C.
GiornoAllenamento giornoScelto(
  Scheda scheda,
  List<AllenamentoFatto> diario,
  DateTime oggi,
) {
  final cambio = cambioDi(scheda, oggi);
  for (final giorno in scheda.giorni) {
    if (cambio == 'palestra:${giorno.nome}') {
      return giorno;
    }
  }
  return giornoDiOggi(scheda, diario);
}

// La seduta FISSA saltata più recente (ultimi 7 giorni), oppure null.
// `fatte`: per ogni sport, le date delle sedute salvate.
(DateTime, Sport)? sedutaSaltata(
  Scheda scheda,
  Map<Sport, List<DateTime>> fatte,
  DateTime oggi,
) {
  final viste = <Sport>{};
  for (var indietro = 1; indietro <= 7; indietro++) {
    final giorno = DateTime(oggi.year, oggi.month, oggi.day - indietro);
    final impegno = scheda.settimana[giorno.weekday];
    // Di ogni sport conta solo l'ultimo giorno fisso.
    if (impegno == null || impegno.facoltativo || !viste.add(impegno.sport)) {
      continue;
    }
    final dal = scheda.giorniDal;
    if (dal != null && giorniTra(dal, giorno) < 0) {
      continue; // la settimana non era ancora impostata
    }
    final date = fatte[impegno.sport] ?? const [];
    // Chi non ha mai salvato niente non ha niente da recuperare.
    if (date.isEmpty || date.any((d) => giorniTra(giorno, d) >= 0)) {
      continue;
    }
    // Fatta in anticipo: due sedute dal giorno fisso precedente.
    var prima = DateTime(giorno.year, giorno.month, giorno.day - 1);
    for (var i = 0; i < 6; i++) {
      final altro = scheda.settimana[prima.weekday];
      if (altro?.sport == impegno.sport && !altro!.facoltativo) {
        break;
      }
      prima = DateTime(prima.year, prima.month, prima.day - 1);
    }
    if (date.where((d) => giorniTra(prima, d) >= 0).length >= 2) {
      continue;
    }
    final rifiutato = scheda.recuperoRifiutato;
    if (rifiutato != null && stessoGiorno(rifiutato, giorno)) {
      return null;
    }
    return (giorno, impegno.sport);
  }
  return null;
}

// "Questa settimana": sedute fatte da lunedì a oggi (ogni sport) e
// previste (giorni della settimana tipo, senza i facoltativi).
(int, int) seduteDellaSettimana(
  Scheda scheda,
  List<AllenamentoFatto> diario,
  List<SedutaFatta> sedute,
  DateTime oggi,
) {
  // weekday: 1 = lunedì ... 7 = domenica.
  final lunedi = DateTime(oggi.year, oggi.month, oggi.day - (oggi.weekday - 1));
  final date = [
    for (final allenamento in diario) allenamento.data,
    for (final seduta in sedute) seduta.data,
  ];
  final fatte = date
      .where((d) => giorniTra(lunedi, d) >= 0 && giorniTra(d, oggi) >= 0)
      .length;
  final previste = scheda.settimana.values.where((i) => !i.facoltativo).length;
  return (fatte, previste);
}

// Le righe della card "Scarico" in Progressi: quanto manca allo scarico di
// fine scheda e i giorni di indolenzimento di fila.
// Ogni riga è (testo, parte da mettere in grassetto).
List<(String, String)> avvisiScarico(
  Scheda scheda,
  List<CheckIn> checkIn,
  List<AllenamentoFatto> diario,
  DateTime oggi, [
  ConfigRegole config = const ConfigRegole(),
]) {
  final stato = statoScarico(scheda, oggi, config);
  final mancano =
      scheda.durataSettimane * 7 - giorniTra(scheda.dataInizio, oggi);
  final settimane = (mancano + 6) ~/ 7; // arrotondate per eccesso
  final righe = <(String, String)>[
    if (stato == StatoScarico.attivo)
      ('Settimana di scarico in corso', '')
    else if (stato == StatoScarico.daProporre)
      ('Programmazione completata: scarico consigliato', '')
    else if (stato == StatoScarico.concluso)
      ('Scarico completato', '')
    else if (mancano <= 0)
      ('Programmazione completata', '')
    else
      (
        'Scarico di fine scheda ',
        'tra ${settimane == 1 ? '1 settimana' : '$settimane settimane'}',
      ),
  ];

  const testo = 'Giorni di indolenzimento di fila';
  final soglia = config.sogliaIndolenzimento;
  final conteggi = contaIndolenzimento(scheda, checkIn, diario, oggi);
  for (final voce in conteggi.entries) {
    if (voce.value > 0) {
      righe
          .add(('$testo (${voce.key}) ', '${min(voce.value, soglia)}/$soglia'));
    }
  }
  if (righe.length == 1) {
    righe.add(('$testo ', '0/$soglia'));
  }
  return righe;
}
