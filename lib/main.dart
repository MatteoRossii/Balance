// ============================================================
// main.dart – punto di ingresso dell'app Balance
//
// Il file ha 3 parti, dall'alto verso il basso:
//   1. main()            -> avvia l'app
//   2. MyApp             -> impostazioni generali (titolo, tema)
//   3. Navigazione       -> barra in basso + schermata mostrata
// ============================================================

import 'package:flutter/material.dart';
// Traduzioni di Flutter (calendario, pulsanti di sistema...).
import 'package:flutter_localizations/flutter_localizations.dart';

// Importa i colori e lo stile (card, pulsanti, barra) da lib/tema.dart.
import 'package:balance/comune/tema.dart';
import 'package:balance/comune/spazio_sicuro.dart';
import 'package:balance/features/scheda/schermata_scheda.dart';
import 'package:balance/features/oggi/schermata_oggi.dart';
import 'package:balance/features/calendario/schermata_calendario.dart';
import 'package:balance/features/progressi/schermata_progressi.dart';
// Lettura dei dati salvati sul telefono.
import 'package:balance/comune/archivio.dart';
import 'package:balance/comune/vecchi_dati.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/comune/dati.dart';

// --- 1. AVVIO -------------------------------------------------
// Flutter parte sempre da main(). runApp() mette MyApp sullo schermo.
// async: prima di mostrare l'app ASPETTIAMO (await) di leggere
// la scheda salvata sul telefono.
Future<void> main() async {
  // Serve prima di aprire il database, quando runApp non è
  // ancora stato chiamato: "prepara Flutter".
  WidgetsFlutterBinding.ensureInitialized();

  // Se il database non si apre ci si ferma qui: partire con dati vuoti
  // rischierebbe di sovrascrivere quelli veri.
  try {
    // Solo la prima volta: porta in SQLite i dati salvati prima.
    await copiaDatiVecchi();
    temaScelto.value = await caricaTema();

    // Se c'è una scheda salvata, diventa la scheda attuale;
    // altrimenti (prima apertura) resta quella vuota.
    final salvata = await caricaScheda();
    if (salvata != null) {
      schedaAttuale = salvata;
    }

// Anche l'elenco dei check-in (lista vuota se non ce ne sono).
    elencoCheckIn = await caricaCheckIn();
// La lista "Da fare", senza le voci spuntate prima di oggi.
    elencoDiario = await caricaDiario();
    // La bozza dell'allenamento in corso (se ne avevi iniziato uno).
    bozzaOggi = await caricaBozza();
    elencoSedute = await caricaSedute();
    elencoEventi = await caricaEventi();
    elencoDaFare = await caricaDaFare();
    elencoDaFare.removeWhere(
      (attivita) => !daMostrare(attivita, DateTime.now()),
    );
  } catch (errore) {
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Non riesco ad aprire i tuoi dati. Chiudi e riapri Balance.'
              '\n\n$errore',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ));
    return;
  }
  runApp(const MyApp());
}

// --- 2. IMPOSTAZIONI GENERALI ---------------------------------
// Qui NON si disegnano schermate: si configurano solo le cose
// che valgono per tutta l'app.
// DOVE OPERARE: titolo della scheda del browser, tema, prima schermata.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Si ridisegna quando cambi tema da Progressi.
    return ValueListenableBuilder(
      valueListenable: temaScelto,
      builder: (context, tema, _) => _app(context, tema),
    );
  }

  Widget _app(BuildContext context, ThemeMode tema) {
    final scuro = tema == ThemeMode.dark ||
        (tema == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    return MaterialApp(
      // Toglie il nastro "DEBUG" in alto a destra durante lo sviluppo.
      debugShowCheckedModeBanner: false,
      // Nome che compare nella scheda del browser.
      title: 'BALANCE',
      // Sul web diventa il colore della fascia dell'ora e della batteria
      // sull'iPhone. Senza, Flutter userebbe sempre il verde del tema chiaro.
      color: scuro ? Colori.scuro.sfondo : Colori.chiaro.accento,
      // Colori e stile: sono definiti in lib/tema.dart.
      theme: temaChiaro,
      darkTheme: temaScuro,
      themeMode: tema, // Automatico = segue l'iPhone
      // ---- LINGUA: tutta l'app in italiano ----
      // I "delegates" sono i dizionari con le traduzioni dei testi di
      // sistema: Material (calendario, pulsanti), widget base, Cupertino.
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Le lingue che l'app sa parlare (per ora solo italiano)...
      supportedLocales: const [Locale('it')],
      // ...e quella da usare sempre, qualunque sia la lingua del telefono.
      locale: const Locale('it'),
      // Prima schermata mostrata all'avvio: la nostra barra di navigazione.
      home: const Navigazione(),
    );
  }
}

// --- 3. NAVIGAZIONE -------------------------------------------
// È uno StatefulWidget perché deve ricordare quale sezione è
// selezionata, e quel valore cambia quando tocchi la barra.
// Un StatefulWidget si scrive sempre in due classi:
//   - Navigazione       -> la "configurazione" (sotto)
//   - _NavigazioneState -> i dati che cambiano + il metodo build
class Navigazione extends StatefulWidget {
  const Navigazione({super.key});

  @override
  State<Navigazione> createState() => _NavigazioneState();
}

class _NavigazioneState extends State<Navigazione> {
  // Sezione selezionata: 0 = Oggi, 1 = Scheda, 2 = Calendario, 3 = Progressi.
  // L'ordine deve coincidere con quello delle voci in `destinations`.
  int _indiceSelezionato = 0;

  // Per ora ogni sezione è solo un testo segnaposto.
  // DOVE OPERARE: quando crei le schermate vere (es. SchermataScheda),
  // questa lista di testi diventerà una lista di widget, nello stesso ordine.
  final List<String> _titoli = ['Oggi', 'Scheda', 'Calendario', 'Progressi'];

  @override
  Widget build(BuildContext context) {
    // Scaffold = scheletro di una schermata: un corpo (body)
    // e, in basso, la barra di navigazione.
    return Scaffold(
      // Quando si apre la tastiera la pagina resta ferma: non si
      // accorcia e la barra in basso non sale. Le finestre (AlertDialog)
      // si spostano da sole sopra la tastiera.
      resizeToAvoidBottomInset: false,
      // ---- CORPO: la schermata della sezione selezionata ----
      // SafeArea tiene il contenuto lontano da notch e barra di sistema dell'iPhone.
      body: SafeArea(
        // Su schermi larghi il contenuto non supera 500 e resta centrato.
        // Il Center esterno mette la colonna da 500 al centro dello schermo;
        // ConstrainedBox pone il limite di larghezza.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            // DOVE OPERARE: qui dentro va il contenuto della sezione scelta.
            // Il Center interno serve solo per il testo segnaposto: con una
            // ListView di card si toglie.
            // Se è selezionata "Scheda" (indice 1) mostra la schermata vera,
            // altrimenti ancora il testo segnaposto.
            // `? :` è un if/else in forma breve: condizione ? se vero : se falso
            child: switch (_indiceSelezionato) {
              0 => SchermataOggi(
                  onApriCalendario: () =>
                      setState(() => _indiceSelezionato = 2),
                ),
              1 => const SchermataScheda(),
              2 => const SchermataCalendario(),
              3 => const SchermataProgressi(),
              _ => Center(child: Text(_titoli[_indiceSelezionato])),
            },
          ),
        ),
      ),

      // ---- BARRA IN BASSO ----
      // Sta fuori dal body, quindi resta larga quanto lo schermo.
      bottomNavigationBar: _BarraInBasso(
        child: NavigationBar(
          // Quale voce è evidenziata.
          selectedIndex: _indiceSelezionato,
          // Chiamata quando tocchi una voce; `indice` è la posizione toccata.
          // setState dice a Flutter di ridisegnare con il nuovo valore:
          // senza setState il numero cambierebbe ma lo schermo no.
          onDestinationSelected: (indice) {
            setState(() => _indiceSelezionato = indice);
          },
          // Le 4 voci. DOVE OPERARE: per cambiare icone o nomi delle sezioni.
          // Se ne aggiungi o togli una, aggiorna anche `_titoli` sopra.
          destinations: const [
            NavigationDestination(icon: Icon(Icons.wb_sunny), label: 'Oggi'),
            NavigationDestination(
                icon: Icon(Icons.fitness_center), label: 'Scheda'),
            NavigationDestination(
                icon: Icon(Icons.calendar_month), label: 'Calendario'),
            NavigationDestination(
                icon: Icon(Icons.show_chart), label: 'Progressi'),
          ],
        ),
      ),
    );
  }
}

// Aggiunge sotto la barra lo spazio per la barretta dell'iPhone, dello
// stesso colore della barra (così sembra un pezzo unico). Flutter 3.27.4 sul
// web non sa quanto è alta (vedi lib/spazio_sicuro.dart).
class _BarraInBasso extends StatelessWidget {
  const _BarraInBasso({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Se Flutter (in una versione più nuova) già riserva lo spazio, la
    // NavigationBar lo aggiunge da sola: noi mettiamo solo quello che manca,
    // altrimenti verrebbe contato due volte.
    final giaRiservato = MediaQuery.paddingOf(context).bottom;
    final mancante = spazioSicuroInBasso() - giaRiservato;

    return Container(
      color: context.colori.card,
      padding: EdgeInsets.only(bottom: mancante > 0 ? mancante : 0),
      child: child,
    );
  }
}
