// ============================================================
// archivio.dart – salvataggio della scheda sul dispositivo
//
// La scheda viene trasformata in un testo JSON e salvata con
// shared_preferences (sul web: il localStorage del browser),
// sotto l'etichetta 'scheda'. All'avvio si rilegge da qui.
// Niente grafica in questo file: solo dati.
// ============================================================

import 'dart:convert'; // jsonEncode / jsonDecode: mappa ⇄ testo JSON

import 'package:shared_preferences/shared_preferences.dart';

import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/calendario/evento.dart';

// L'etichetta sotto cui salviamo la scheda nell'"armadietto".
const _chiaveScheda = 'scheda';

// Scheda di partenza per chi apre l'app la prima volta:
// un solo giorno, vuoto, da rinominare e riempire.
Scheda schedaVuota() {
  final adesso = DateTime.now();
  return Scheda(
    // Solo giorno/mese/anno di oggi (senza ore e minuti).
    dataInizio: DateTime(adesso.year, adesso.month, adesso.day),
    durataSettimane: 8,
    // Al primo avvio gli sport li scegli tu.
    sport: const [],
    giorni: [
      GiornoAllenamento(nome: 'Giorno A', tipo: 'Allenamento', esercizi: []),
    ],
  );
}

// Legge la scheda salvata. Restituisce null se non c'è niente
// (prima apertura) o se i dati salvati sono rovinati.
// Future<...> + async: la lettura richiede un attimo, va "aspettata".
Future<Scheda?> caricaScheda() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveScheda);
  if (testo == null) {
    return null; // niente di salvato
  }
  // try / catch: "prova a fare questo; se qualcosa va storto,
  // invece di bloccare l'app esegui il blocco catch".
  try {
    final mappa = jsonDecode(testo) as Map<String, dynamic>;
    return Scheda.fromJson(mappa);
  } catch (errore) {
    return null; // testo illeggibile: si riparte da una scheda vuota
  }
}

// Salva la scheda: la trasforma in testo JSON e la scrive nell'archivio.
Future<void> salvaScheda(Scheda scheda) async {
  final archivio = await SharedPreferences.getInstance();
  await archivio.setString(_chiaveScheda, jsonEncode(scheda.toJson()));
}

// ---- CHECK-IN ----
// Etichetta sotto cui salviamo l'elenco dei check-in (uno per giorno).
const _chiaveCheckIn = 'checkin';

// Legge l'elenco dei check-in. Lista vuota se non c'è niente
// (prima apertura) o se i dati salvati sono rovinati.
Future<List<CheckIn>> caricaCheckIn() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveCheckIn);
  if (testo == null) {
    return []; // niente di salvato
  }
  try {
    // Dal testo a una lista di mappe...
    final listaMappe = jsonDecode(testo) as List;
    // ...e da ogni mappa a un CheckIn.
    return [
      for (final mappa in listaMappe)
        CheckIn.fromJson(mappa as Map<String, dynamic>),
    ];
  } catch (errore) {
    return []; // testo illeggibile: si riparte da un elenco vuoto
  }
}

// Salva tutto l'elenco: ogni CheckIn → mappa, poi la lista → testo JSON.
Future<void> salvaCheckIn(List<CheckIn> elenco) async {
  final archivio = await SharedPreferences.getInstance();
  final listaMappe = [for (final checkIn in elenco) checkIn.toJson()];
  await archivio.setString(_chiaveCheckIn, jsonEncode(listaMappe));
}

// ---- DA FARE ----
const _chiaveDaFare = 'dafare';

// Legge la lista "Da fare". Lista vuota se non c'è niente o se è rovinata.
Future<List<Attivita>> caricaDaFare() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveDaFare);
  if (testo == null) {
    return [];
  }
  try {
    final listaMappe = jsonDecode(testo) as List;
    return [
      for (final mappa in listaMappe)
        Attivita.fromJson(mappa as Map<String, dynamic>),
    ];
  } catch (errore) {
    return [];
  }
}

// Salva tutta la lista "Da fare".
Future<void> salvaDaFare(List<Attivita> elenco) async {
  final archivio = await SharedPreferences.getInstance();
  final listaMappe = [for (final attivita in elenco) attivita.toJson()];
  await archivio.setString(_chiaveDaFare, jsonEncode(listaMappe));
}

// ---- DIARIO ----
const _chiaveDiario = 'diario';

// Legge il diario degli allenamenti. Lista vuota se non c'è niente o se è rovinato.
Future<List<AllenamentoFatto>> caricaDiario() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveDiario);
  if (testo == null) {
    return [];
  }
  try {
    final listaMappe = jsonDecode(testo) as List;
    return [
      for (final mappa in listaMappe)
        AllenamentoFatto.fromJson(mappa as Map<String, dynamic>),
    ];
  } catch (errore) {
    return [];
  }
}

// Salva tutto il diario.
Future<void> salvaDiario(List<AllenamentoFatto> elenco) async {
  final archivio = await SharedPreferences.getInstance();
  final listaMappe = [for (final allenamento in elenco) allenamento.toJson()];
  await archivio.setString(_chiaveDiario, jsonEncode(listaMappe));
}

// ---- BOZZA DELL'ALLENAMENTO DI OGGI ----
const _chiaveBozza = 'bozza';

// Legge la bozza salvata. null se non c'è o se è rovinata.
Future<BozzaAllenamento?> caricaBozza() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveBozza);
  if (testo == null) {
    return null;
  }
  try {
    final mappa = jsonDecode(testo) as Map<String, dynamic>;
    return BozzaAllenamento.fromJson(mappa);
  } catch (errore) {
    return null;
  }
}

// Salva la bozza (a ogni esercizio segnato).
Future<void> salvaBozza(BozzaAllenamento bozza) async {
  final archivio = await SharedPreferences.getInstance();
  await archivio.setString(_chiaveBozza, jsonEncode(bozza.toJson()));
}

// Cancella la bozza (dopo il "Salva allenamento" finale).
Future<void> cancellaBozza() async {
  final archivio = await SharedPreferences.getInstance();
  await archivio.remove(_chiaveBozza);
}

// ---- CORSE ----
const _chiaveCorse = 'corse';

Future<List<SedutaFatta>> caricaSedute() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveCorse);
  if (testo == null) {
    return [];
  }
  try {
    return [
      for (final mappa in jsonDecode(testo) as List)
        SedutaFatta.fromJson(mappa as Map<String, dynamic>),
    ];
  } catch (errore) {
    return [];
  }
}

Future<void> salvaSedute(List<SedutaFatta> elenco) async {
  final archivio = await SharedPreferences.getInstance();
  await archivio.setString(
    _chiaveCorse,
    jsonEncode([for (final corsa in elenco) corsa.toJson()]),
  );
}

// ---- EVENTI (Calendario) ----
const _chiaveEventi = 'eventi';

// Legge gli eventi. Lista vuota se non c'è niente o se è rovinata.
Future<List<Evento>> caricaEventi() async {
  final archivio = await SharedPreferences.getInstance();
  final testo = archivio.getString(_chiaveEventi);
  if (testo == null) {
    return [];
  }
  try {
    return [
      for (final mappa in jsonDecode(testo) as List)
        Evento.fromJson(mappa as Map<String, dynamic>),
    ];
  } catch (errore) {
    return [];
  }
}

// Salva tutti gli eventi.
Future<void> salvaEventi(List<Evento> elenco) async {
  final archivio = await SharedPreferences.getInstance();
  await archivio.setString(
    _chiaveEventi,
    jsonEncode([for (final evento in elenco) evento.toJson()]),
  );
}
