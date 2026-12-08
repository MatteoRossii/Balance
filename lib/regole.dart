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
import 'scheda.dart';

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
    if (finita && aFine) {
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
