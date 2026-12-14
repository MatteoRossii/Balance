// ============================================================
// backup.dart – copia di sicurezza di TUTTI i dati dell'app (solo dati)
//
// I dati (scheda, check-in, da fare, diario, bozza) stanno solo sul
// telefono: se iOS li cancella, o se reinstalli l'app, si perdono.
// Qui li trasformiamo in UN unico testo JSON che si può copiare e
// conservare (Note, email...) e poi rimettere dentro l'app.
//
// Niente grafica e niente salvataggio sul telefono qui: due funzioni
//   creaBackup(...)  -> dati  -> testo
//   leggiBackup(...) -> testo -> dati (o errore, senza toccare niente)
// ============================================================

import 'dart:convert';

import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'package:balance/features/calendario/evento.dart';

// Il nome con cui il testo si riconosce come backup di Balance.
const _nomeApp = 'balance';
// Il "formato" del testo. Se un giorno cambiamo struttura, aumentiamo il
// numero e sappiamo come leggere anche i backup vecchi.
const _versioneFormato = 1;

// Tutti i dati dell'app, raccolti in un solo oggetto.
class DatiBackup {
  final Scheda scheda;
  final List<CheckIn> checkIn;
  final List<Attivita> daFare;
  final List<AllenamentoFatto> diario;
  final BozzaAllenamento? bozza; // null = nessun allenamento iniziato

  final List<SedutaFatta> corse;
  final List<Evento> eventi;

  const DatiBackup({
    required this.scheda,
    required this.checkIn,
    required this.daFare,
    required this.diario,
    required this.bozza,
    this.corse = const [],
    this.eventi = const [],
  });
}

// Dai dati al testo JSON. `indent` rende il testo ordinato e leggibile
// (a capo e rientri) invece di una riga sola illeggibile.
String creaBackup(DatiBackup dati, DateTime adesso) {
  final mappa = {
    'app': _nomeApp,
    'versione': _versioneFormato,
    'creatoIl': adesso.toIso8601String(),
    'scheda': dati.scheda.toJson(),
    'checkin': [for (final c in dati.checkIn) c.toJson()],
    'dafare': [for (final a in dati.daFare) a.toJson()],
    'diario': [for (final d in dati.diario) d.toJson()],
    'bozza': dati.bozza?.toJson(),
    'corse': [for (final c in dati.corse) c.toJson()],
    'eventi': [for (final e in dati.eventi) e.toJson()],
  };
  return const JsonEncoder.withIndent(' ').convert(mappa);
}

// Dal testo ai dati. Se qualcosa non va (testo incompleto, non è un backup
// di Balance, dati rovinati) lancia una FormatException con un messaggio
// in italiano: CHI CHIAMA decide cosa mostrare e non cambia nessun dato.
// Importante: legge TUTTO prima di restituire, così non si applica mai
// un backup a metà.
DatiBackup leggiBackup(String testo) {
  final Object? decodificato;
  try {
    decodificato = jsonDecode(testo.trim());
  } catch (errore) {
    throw const FormatException(
      'Il testo non è un backup valido. Verifica di averlo copiato '
      'per intero.',
    );
  }
  if (decodificato is! Map<String, dynamic> ||
      decodificato['app'] != _nomeApp) {
    throw const FormatException('Questo testo non è un backup di Balance.');
  }
  final versione = decodificato['versione'];
  if (versione is! int || versione > _versioneFormato) {
    throw const FormatException(
      'Questo backup viene da una versione più nuova dell\'app: '
      'aggiorna Balance e riprova.',
    );
  }

  try {
    return DatiBackup(
      // Nei backup vecchi le corse non ci sono.
      corse: [
        for (final m in decodificato['corse'] as List? ?? const [])
          SedutaFatta.fromJson(m as Map<String, dynamic>),
      ],
      // Nei backup vecchi gli eventi non ci sono.
      eventi: [
        for (final m in decodificato['eventi'] as List? ?? const [])
          Evento.fromJson(m as Map<String, dynamic>),
      ],
      scheda: Scheda.fromJson(decodificato['scheda'] as Map<String, dynamic>),
      checkIn: [
        for (final m in decodificato['checkin'] as List)
          CheckIn.fromJson(m as Map<String, dynamic>),
      ],
      daFare: [
        for (final m in decodificato['dafare'] as List)
          Attivita.fromJson(m as Map<String, dynamic>),
      ],
      diario: [
        for (final m in decodificato['diario'] as List)
          AllenamentoFatto.fromJson(m as Map<String, dynamic>),
      ],
      bozza: decodificato['bozza'] == null
          ? null
          : BozzaAllenamento.fromJson(
              decodificato['bozza'] as Map<String, dynamic>,
            ),
    );
  } catch (errore) {
    throw const FormatException(
      'Il backup è danneggiato o incompleto. Nessun dato è stato modificato.',
    );
  }
}
