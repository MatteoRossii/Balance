// ============================================================
// dati.dart – i dati dell'app, tenuti in memoria
//
// Tutte le schermate leggono e modificano queste variabili. main() le
// riempie all'avvio con quelle salvate sul telefono (archivio.dart).
// Stanno qui, e non dentro una schermata, così nessuna schermata ha
// bisogno di importarne un'altra solo per leggere i dati.
// ============================================================

import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'archivio.dart'; // schedaVuota

// Tutti i check-in salvati (uno per giorno). Non si mostra mai come
// elenco: serve alle regole.
List<CheckIn> elencoCheckIn = [];
// La lista "Da fare" (persistente). main() toglie le voci spuntate nei
// giorni precedenti.
List<Attivita> elencoDaFare = [];
List<AllenamentoFatto> elencoDiario = [];
// La bozza dell'allenamento in corso (null = niente di iniziato). La card
// Allenamento la aggiorna a ogni esercizio.
BozzaAllenamento? bozzaOggi;
// Le sedute degli altri sport (corsa, ecc.).
List<SedutaFatta> elencoSedute = [];
// Esami e impegni del Calendario.
List<Evento> elencoEventi = [];
// La scheda attuale, quella mostrata e modificata sullo schermo. È `var`
// perché quando cambi data o durata la sostituiamo con una nuova (i campi
// di Scheda sono final).
var schedaAttuale = schedaVuota();
