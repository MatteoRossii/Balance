// ============================================================
// schermata_oggi.dart – sezione "Oggi" della barra in basso
// ============================================================

import 'package:flutter/cupertino.dart'; // interruttore No/Sì stile iPhone
import 'package:flutter/material.dart';

import 'tema.dart';
import 'check_in.dart';
import 'archivio.dart';
import 'scheda.dart'; // GiornoAllenamento
import 'schermata_scheda.dart'; // schedaAttuale
import 'da_fare.dart';
import 'dettaglio_esercizio.dart';
import 'diario.dart';

// Nomi in italiano. DateTime.weekday va da 1 (lunedì) a 7 (domenica),
// DateTime.month da 1 (gennaio) a 12: le liste partono da 0, quindi -1.
const _nomiGiorni = [
  'lunedì',
  'martedì',
  'mercoledì',
  'giovedì',
  'venerdì',
  'sabato',
  'domenica',
];
const _nomiMesi = [
  'gennaio',
  'febbraio',
  'marzo',
  'aprile',
  'maggio',
  'giugno',
  'luglio',
  'agosto',
  'settembre',
  'ottobre',
  'novembre',
  'dicembre',
];

// Scrive una data come "sabato 28 novembre".
String _dataEstesa(DateTime data) {
  final giorno = _nomiGiorni[data.weekday - 1];
  final mese = _nomiMesi[data.month - 1];
  return '$giorno ${data.day} $mese';
}

// Livello di energia (scala del check-in): posizione 0 = voto 1 ... 4 = voto 5.
const _nomiSensazioni = [
  'Molto basso',
  'Basso',
  'Medio',
  'Buono',
  'Ottimo',
];
// I muscoli che si possono segnare come doloranti (CLAUDE.md, "Grafica").
const _muscoli = [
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

// Tutti i check-in salvati (uno per giorno). All'avvio main() la riempie
// con quelli dell'archivio. Non si mostra mai come elenco: serve alle regole.
List<CheckIn> elencoCheckIn = [];
// La lista "Da fare" (persistente). All'avvio main() la riempie
// togliendo le voci spuntate nei giorni precedenti.
List<Attivita> elencoDaFare = [];
List<AllenamentoFatto> elencoDiario = [];

// StatefulWidget: la schermata deve ricordare le scelte del check-in.
class SchermataOggi extends StatefulWidget {
  const SchermataOggi({super.key});

  @override
  State<SchermataOggi> createState() => _SchermataOggiState();
}

class _SchermataOggiState extends State<SchermataOggi> {
  // Come ti senti oggi, da 1 a 5. null = non hai ancora scelto.
  int? _sensazione;
// Hai dolori muscolari? false = No (valore di partenza), true = Sì.
  bool _dolori = false;
  // Muscoli doloranti scelti. Set = insieme: ogni muscolo al massimo una volta.
  // final: il Set resta lo stesso, cambiamo solo cosa contiene.
  final Set<String> _muscoliDoloranti = {};
  // Il check-in di oggi, se è già stato salvato; null = non ancora fatto.
  // Decide cosa mostrare: il modulo (null) o la card compatta (non null).
  CheckIn? _checkInOggi;

  // initState: eseguito UNA volta, quando la schermata viene creata
  // (prima del primo build). Qui cerchiamo il check-in di oggi.
  @override
  void initState() {
    super.initState();
    for (final checkIn in elencoCheckIn) {
      if (stessoGiorno(checkIn.data, DateTime.now())) {
        _checkInOggi = checkIn;
      }
    }
  }

  // Apre una finestra (solo lettura) con i dettagli del check-in di oggi.
  void _mostraCheckIn() {
    final checkIn = _checkInOggi!; // c'è: il pulsante si vede solo allora
    showDialog(
      context: context,
      builder: (context) {
        final testi = Theme.of(context).textTheme;
        // Stile delle due "etichette" di sezione: piccole, grigie, maiuscole.
        final stileEtichetta = testi.labelMedium?.copyWith(
          color: coloreTestoSecondario,
          letterSpacing: 0.8,
        );
        return AlertDialog(
          // Su schermi bassi il contenuto si può scorrere invece di uscire.
          scrollable: true,
          title: const Text('Check-in di oggi'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Data, sotto il titolo.
              Text(
                _dataEstesa(checkIn.data),
                style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
              ),
              const SizedBox(height: 20),

              // ---- COME TI SENTI: riquadro verde chiaro ----
              Text('COME TI SENTI', style: stileEtichetta),
              const SizedBox(height: 8),
              // Container: una "scatola" a cui dare colore, bordi
              // arrotondati e spazio interno (decoration + padding).
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: coloreVerdeChiaro,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    // Cerchio verde pieno con il voto in bianco.
                    Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: coloreAccento,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${checkIn.sensazione}',
                        style: testi.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _nomiSensazioni[checkIn.sensazione - 1],
                            style: testi.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: coloreAccentoScuro,
                            ),
                          ),
                          Text(
                            'livello di energia, da 1 a 5',
                            style: testi.bodySmall?.copyWith(
                              color: coloreTestoSecondario,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ---- DOLORI: pastiglie dei muscoli, o "Nessun dolore" ----
              Text('DOLORI MUSCOLARI', style: stileEtichetta),
              const SizedBox(height: 8),
              if (checkIn.haDolori)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    // Chip: pastiglia solo da guardare (non si tocca).
                    for (final muscolo in checkIn.muscoliDoloranti)
                      Chip(
                        label: Text(muscolo),
                        backgroundColor: colorePromemoriaSfondo,
                        labelStyle: const TextStyle(
                          color: colorePromemoriaTesto,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                      ),
                  ],
                )
              else
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: coloreAccento),
                    const SizedBox(width: 8),
                    // Expanded: se lo spazio è poco il testo va a capo
                    // invece di uscire dalla finestra.
                    Expanded(
                      child: Text('Nessun dolore', style: testi.bodyLarge),
                    ),
                  ],
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Chiudi'),
            ),
          ],
        );
      },
    );
  }

  // Getter: si può salvare solo se hai scelto un voto e, se hai detto
  // di avere dolori, almeno un muscolo ("Sì" senza muscoli non ha senso).
  bool get _puoiSalvare {
    if (_sensazione == null) {
      return false;
    }
    if (_dolori && _muscoliDoloranti.isEmpty) {
      return false;
    }
    return true;
  }

  // Salva il check-in di oggi (si fa una volta sola al giorno).
  void _salvaCheckIn() {
    final adesso = DateTime.now();
    final nuovo = CheckIn(
      // Solo giorno/mese/anno, senza ore.
      data: DateTime(adesso.year, adesso.month, adesso.day),
      // `!`: il pulsante funziona solo se hai scelto un voto (_puoiSalvare).
      sensazione: _sensazione!,
      // Il Set diventa una lista (il JSON non conosce i Set).
      muscoliDoloranti: _muscoliDoloranti.toList(),
    );
    setState(() {
      // Sicurezza: mai due righe per lo stesso giorno.
      elencoCheckIn.removeWhere(
        (vecchio) => stessoGiorno(vecchio.data, adesso),
      );
      elencoCheckIn.add(nuovo);
      // Da ora la schermata mostra la card compatta invece del modulo.
      _checkInOggi = nuovo;
    });
    salvaCheckIn(elencoCheckIn);
    // Messaggio di conferma in basso, sparisce da solo.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Check-in salvato')),
    );
  }

// Finestra per aggiungere una voce alla lista "Da fare".
  void _apriAggiungiAttivita() {
    var testo = '';
    final chiaveModulo = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          alignment: Alignment.topCenter, // per la tastiera dell'iPhone
          title: const Text('Nuova cosa da fare'),
          content: Form(
            key: chiaveModulo,
            child: TextFormField(
              autofocus: true,
              // Prima lettera maiuscola automatica sulla tastiera del telefono.
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Cosa devi fare?',
              ),
              onChanged: (scritto) => testo = scritto,
              validator: (scritto) {
                if (scritto == null || scritto.trim().isEmpty) {
                  return 'Scrivi qualcosa';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annulla'),
            ),
            TextButton(
              onPressed: () {
                final tuttoOk = chiaveModulo.currentState!.validate();
                if (!tuttoOk) {
                  return;
                }
                setState(() {
                  // Nuova voce, ancora da fare (completataIl = null).
                  elencoDaFare.add(Attivita(testo: testo.trim()));
                });
                salvaDaFare(elencoDaFare);
                Navigator.pop(context);
              },
              child: const Text('Aggiungi'),
            ),
          ],
        );
      },
    );
  }

  // Spunta (o toglie la spunta a) una voce: la sostituiamo con una nuova
  // nella stessa posizione, perché i campi di Attivita sono final.
  void _cambiaSpunta(Attivita attivita, bool spuntata) {
    final adesso = DateTime.now();
    final posizione = elencoDaFare.indexOf(attivita);
    setState(() {
      elencoDaFare[posizione] = Attivita(
        testo: attivita.testo,
        // Spuntata → data di oggi (solo giorno); tolta la spunta → null.
        completataIl:
            spuntata ? DateTime(adesso.year, adesso.month, adesso.day) : null,
      );
    });
    salvaDaFare(elencoDaFare);
  }

  // Etichetta di un'opzione dell'interruttore No/Sì: un po' di spazio
  // intorno (così è comoda da toccare) e il font Inter del nostro tema.
  // Scelta → testo scuro in grassetto; non scelta → testo grigio.
  Widget _etichettaInterruttore(String testo, bool scelta, TextTheme testi) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Text(
        testo,
        style: testi.labelLarge?.copyWith(
          color: scelta ? coloreTesto : coloreTestoSecondario,
          fontWeight: scelta ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }

  // Costruisce la card "Da fare". È un metodo che RESTITUISCE un widget:
  // così il build resta più corto e leggibile.
  Widget _cardDaFare(TextTheme testi) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titolo a sinistra, + a destra (come i giorni nella Scheda).
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Da fare',
                    style: testi.titleMedium?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: _apriAggiungiAttivita,
                  icon: const Icon(Icons.add),
                  tooltip: 'Aggiungi',
                ),
              ],
            ),
            // Un po' di spazio tra il titolo (con il +) e l'elenco.
            const SizedBox(height: 8),
            if (elencoDaFare.isEmpty)
              Text(
                'Niente da fare: tocca + per aggiungere',
                style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
              ),
            for (final attivita in elencoDaFare)
              Row(
                children: [
                  Checkbox(
                    value: attivita.fatta,
                    // `valore` è bool? (vero/falso/null): ?? false per sicurezza.
                    onChanged: (valore) =>
                        _cambiaSpunta(attivita, valore ?? false),
                  ),
                  Expanded(
                    child: Text(
                      attivita.testo,
                      // Fatta → grigia (senza barra); da fare → testo normale.
                      style: attivita.fatta
                          ? testi.bodyLarge?.copyWith(
                              color: coloreTestoSecondario,
                            )
                          : testi.bodyLarge,
                    ),
                  ),
                  IconButton(
                    // visualDensity compact: pulsante più piccolo e discreto.
                    visualDensity: VisualDensity.compact,
                    // Cestino piccolo e grigio (outlined = solo contorno).
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: coloreTestoSecondario,
                    ),
                    tooltip: 'Elimina',
                    onPressed: () {
                      setState(() => elencoDaFare.remove(attivita));
                      salvaDaFare(elencoDaFare);
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    // L'allenamento segnato oggi (null se non ancora fatto).
    final allenamentoOggi = allenamentoDiOggi(elencoDiario, DateTime.now());

    // ListView come nella Scheda: si può scorrere su schermi piccoli.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Data di oggi, piccola e grigia, sopra il titolo.
        Text(
          _dataEstesa(DateTime.now()),
          style: testi.bodyLarge?.copyWith(color: coloreTestoSecondario),
        ),
        const SizedBox(height: 4),
        // Titolo pagina: 28 grassetto (CLAUDE.md, "Grafica").
        Text(
          'Bentornato in Balance',
          style: testi.headlineMedium?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // ---- CHECK-IN ----
        // Check-in già fatto oggi → card compatta; altrimenti il modulo.
        if (_checkInOggi != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Check-in di oggi fatto',
                          style: testi.titleMedium?.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _mostraCheckIn,
                    child: const Text('Visualizza check-in'),
                  ),
                ],
              ),
            ),
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Come ti senti oggi?',
                    style: testi.titleMedium?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Sottotitolo: dice cosa misurano i voti, così
                  // "Molto basso … Ottimo" si legge come livello di energia.
                  Text(
                    'Il tuo livello di energia',
                    style: testi.bodyMedium?.copyWith(
                      color: coloreTestoSecondario,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // SizedBox largo quanto la card: i 5 pulsanti si dividono
                  // tutto lo spazio invece di stare stretti a sinistra.
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<int>(
                      // Pulsanti più alti e con poco margine ai lati,
                      // così il nome dello stato ci sta anche su iPhone SE.
                      // Voto scelto: verde pieno con testo bianco,
                      // come il pulsante "Salva check-in".
                      style: SegmentedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 12,
                        ),
                        selectedBackgroundColor: coloreAccento,
                        selectedForegroundColor: Colors.white,
                      ),
                      // Un pulsante per ogni voto da 1 a 5:
                      // sopra il numero, sotto il nome dello stato.
                      segments: [
                        for (var voto = 1; voto <= 5; voto++)
                          ButtonSegment(
                            value: voto,
                            label: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // TextStyle "nuovo" (non dal TextTheme):
                                // dice solo grandezza e spessore, il colore
                                // lo eredita dal pulsante (bianco se scelto).
                                Text(
                                  '$voto',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _nomiSensazioni[voto - 1],
                                  // Al centro, al massimo su 2 righe
                                  // ("Molto basso" può andare a capo).
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                      // Set con il voto scelto, oppure vuoto se non hai scelto.
                      selected: {if (_sensazione != null) _sensazione!},
                      // Permette di non avere nulla selezionato (all'inizio,
                      // o se ritocchi il voto già scelto).
                      emptySelectionAllowed: true,
                      onSelectionChanged: (nuovi) {
                        setState(() {
                          _sensazione = nuovi.isEmpty ? null : nuovi.first;
                        });
                      },
                      showSelectedIcon: false,
                    ),
                  ),
                  // Linea grigia che separa energia e dolori.
                  // height: spazio totale occupato (la linea sta al centro).
                  const Divider(height: 32, color: coloreBordo),
                  // Domanda a sinistra, No/Sì a destra sulla stessa riga.
                  Row(
                    children: [
                      // Expanded: la domanda prende lo spazio libero e,
                      // se serve, va a capo invece di spingere fuori i pulsanti.
                      Expanded(
                        child: Text(
                          'Hai dolori muscolari?',
                          style: testi.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Interruttore stile iPhone: binario grigio, e un
                      // riquadro bianco in rilievo che scorre sull'opzione
                      // scelta. <bool>: le opzioni valgono false (No) e true (Sì).
                      CupertinoSlidingSegmentedControl<bool>(
                        backgroundColor: coloreBordo, // binario grigio
                        thumbColor: Colors.white, // riquadro che scorre
                        groupValue: _dolori,
                        // Map: a ogni valore la sua etichetta.
                        children: {
                          false: _etichettaInterruttore('No', !_dolori, testi),
                          true: _etichettaInterruttore('Sì', _dolori, testi),
                        },
                        // `valore` è bool? (può essere null): ?? false.
                        onValueChanged: (valore) {
                          setState(() {
                            _dolori = valore ?? false;
                            // Tornando su "No" togliamo i muscoli scelti.
                            if (!_dolori) {
                              _muscoliDoloranti.clear();
                            }
                          });
                        },
                      ),
                    ],
                  ),
                  // I muscoli compaiono solo se hai risposto Sì.
                  if (_dolori)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      // Wrap: mette i figli in fila e va a capo da solo.
                      child: Wrap(
                        spacing: 8, // spazio orizzontale tra le pastiglie
                        runSpacing: 8, // spazio tra una riga e l'altra
                        children: [
                          for (final muscolo in _muscoli)
                            FilterChip(
                              label: Text(muscolo),
                              // Accesa se il muscolo è nel Set.
                              selected: _muscoliDoloranti.contains(muscolo),
                              // `scelto`: true se l'hai appena acceso,
                              // false se l'hai appena spento.
                              onSelected: (scelto) {
                                setState(() {
                                  if (scelto) {
                                    _muscoliDoloranti.add(muscolo);
                                  } else {
                                    _muscoliDoloranti.remove(muscolo);
                                  }
                                });
                              },
                            ),
                        ],
                      ),
                    ),
                  // Avviso se hai detto "Sì" ma non hai scelto nessun muscolo.
                  if (_dolori && _muscoliDoloranti.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'Scegli almeno un muscolo',
                        style: testi.bodyMedium?.copyWith(
                          color: coloreTestoSecondario,
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),
                  FilledButton(
                    // onPressed null = pulsante disattivato (grigio).
                    onPressed: _puoiSalvare ? _salvaCheckIn : null,
                    // Verde anche quando è disattivato, così l'app resta
                    // colorata. Il pulsante però non si può premere finché
                    // il check-in non è completo.
                    style: FilledButton.styleFrom(
                      disabledBackgroundColor: coloreAccento,
                      disabledForegroundColor: Colors.white,
                    ),
                    child: const Text('Salva check-in'),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        _cardDaFare(testi),
        const SizedBox(height: 16),
        // Oggi già fatto → card "✓ fatto"; altrimenti il giorno che tocca
        // (quello dopo l'ultimo nel diario).
        if (allenamentoOggi != null)
          _CardAllenamentoFatto(allenamento: allenamentoOggi)
        else
          _CardAllenamento(
            giorno: giornoDiOggi(schedaAttuale, elencoDiario),
            // Dopo il salvataggio ridisegniamo Oggi: compare la card "fatto".
            onSalvato: () => setState(() {}),
          ),
      ],
    );
  }
}

// Card "Allenamento di oggi": il giorno da fare, con esercizi e carichi
// attuali presi dalla scheda.
class _CardAllenamento extends StatelessWidget {
  const _CardAllenamento({required this.giorno, required this.onSalvato});

  final GiornoAllenamento giorno;
  // Funzione da chiamare dopo il salvataggio (la dà la schermata Oggi).
  final VoidCallback onSalvato;

  // Apre la finestra "Segna come fatto": per ogni blocco di ogni esercizio
  // i kg e le ripetizioni (già compilati col piano). Salva nel diario e
  // aggiorna i kg della scheda, ma solo se sono saliti.
  void _apriSegnaComeFatto(BuildContext context) {
    // Lo prendiamo ORA: dopo il salvataggio questa card sparisce e il
    // suo context non sarebbe più valido per mostrare il messaggio.
    final messaggi = ScaffoldMessenger.of(context);

    // Un "telecomando" per ogni campo. Sono liste dentro liste:
    // controllerKg[i][j] = kg del blocco j dell'esercizio i.
    final controllerKg = [
      for (final esercizio in giorno.esercizi)
        [
          for (final blocco in esercizio.blocchi)
            TextEditingController(text: formattaKg(blocco.carico)),
        ],
    ];
    final controllerRip = [
      for (final esercizio in giorno.esercizi)
        [
          for (final blocco in esercizio.blocchi)
            // Piano ripetuto per ogni serie: 3 × 6 → "6-6-6".
            TextEditingController(
              text: List.filled(blocco.serie, blocco.ripetizioni).join('-'),
            ),
        ],
    ];
    // Per ogni esercizio: cosa hai fatto l'ultima volta (o null).
    final ultime = [
      for (final esercizio in giorno.esercizi)
        ultimaVolta(elencoDiario, esercizio.nome),
    ];
    // Messaggio di errore mostrato nella finestra (null = nessun errore).
    String? errore;

    // I due campi (Kg e Ripetizioni) del blocco j dell'esercizio i.
    Widget campiBlocco(int i, int j) {
      final blocco = giorno.esercizi[i].blocchi[j];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            // Con più blocchi: "Blocco 2 · 1 × 12"; con uno solo: "3 × 6".
            giorno.esercizi[i].blocchi.length > 1
                ? 'Blocco ${j + 1} · ${blocco.serie} × ${blocco.ripetizioni}'
                : '${blocco.serie} × ${blocco.ripetizioni}',
            style: const TextStyle(
              color: coloreTesto,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controllerKg[i][j],
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Kg'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: controllerRip[i][j],
                  decoration: const InputDecoration(labelText: 'Ripetizioni'),
                ),
              ),
            ],
          ),
        ],
      );
    }

    showDialog(
      context: context,
      // StatefulBuilder: la finestra si può ridisegnare da sola
      // (serve per far comparire il messaggio di errore).
      builder: (contextFinestra) => StatefulBuilder(
        builder: (contextFinestra, aggiornaFinestra) => AlertDialog(
          alignment: Alignment.topCenter,
          // Margini più stretti del solito: i riquadri e i campi hanno
          // più spazio sugli iPhone piccoli.
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          // scrollable: se gli esercizi sono tanti, la finestra scorre.
          scrollable: true,
          title: const Text('Segna come fatto'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // i = posizione dell'esercizio, j = posizione del blocco.
              for (var i = 0; i < giorno.esercizi.length; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                // Ogni esercizio in un suo riquadro: sfondo grigio chiaro
                // e bordo, così si vede dove finisce uno e inizia l'altro.
                Container(
                  // Larghezza piena, anche se il contenuto è stretto.
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: coloreSfondo,
                    border: Border.all(color: coloreBordo),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        giorno.esercizi[i].nome,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      if (ultime[i] != null)
                        Text(
                          'Ultima volta: ${ultime[i]!.riassunto}',
                          style: const TextStyle(color: coloreTestoSecondario),
                        ),
                      for (var j = 0;
                          j < giorno.esercizi[i].blocchi.length;
                          j++) ...[
                        const SizedBox(height: 12),
                        campiBlocco(i, j),
                      ],
                    ],
                  ),
                ),
              ],
              if (errore != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    errore!,
                    style: TextStyle(
                      color: Theme.of(contextFinestra).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(contextFinestra),
              child: const Text('Annulla'),
            ),
            TextButton(
              onPressed: () {
                // 1) Leggiamo e controlliamo i campi di ogni blocco.
                final fatti = <EsercizioFatto>[];
                for (var i = 0; i < giorno.esercizi.length; i++) {
                  final esercizio = giorno.esercizi[i];
                  final blocchiFatti = <BloccoFatto>[];
                  for (var j = 0; j < esercizio.blocchi.length; j++) {
                    final blocco = esercizio.blocchi[j];
                    final kg = leggiKg(controllerKg[i][j].text);
                    final rip = leggiRipetizioni(
                      controllerRip[i][j].text,
                      blocco.serie,
                    );
                    if (kg == null || rip == null) {
                      final esempio = List.filled(
                        blocco.serie,
                        blocco.ripetizioni,
                      ).join('-');
                      aggiornaFinestra(() {
                        errore = '${esercizio.nome} (${blocco.serie} × '
                            '${blocco.ripetizioni}): controlla i dati. I kg '
                            'devono essere un numero e le ripetizioni '
                            '${blocco.serie} numeri separati da "-" '
                            '(es. $esempio).';
                      });
                      return; // ci fermiamo: niente viene salvato
                    }
                    blocchiFatti.add(
                      BloccoFatto(
                        carico: kg,
                        ripetizioniPreviste: blocco.ripetizioni,
                        ripetizioniFatte: rip,
                      ),
                    );
                  }
                  fatti.add(
                    EsercizioFatto(nome: esercizio.nome, blocchi: blocchiFatti),
                  );
                }

                // 2) Una riga nel diario.
                final adesso = DateTime.now();
                elencoDiario.add(
                  AllenamentoFatto(
                    data: DateTime(adesso.year, adesso.month, adesso.day),
                    nomeGiorno: giorno.nome,
                    esercizi: fatti,
                  ),
                );
                salvaDiario(elencoDiario);

                // 3) Kg della scheda: ogni blocco si aggiorna SOLO se i kg
                // sono saliti. Serie e ripetizioni del piano non cambiano.
                for (var i = 0; i < giorno.esercizi.length; i++) {
                  final vecchio = giorno.esercizi[i];
                  giorno.esercizi[i] = Esercizio(
                    nome: vecchio.nome,
                    note: vecchio.note,
                    blocchi: [
                      for (var j = 0; j < vecchio.blocchi.length; j++)
                        BloccoSerie(
                          serie: vecchio.blocchi[j].serie,
                          ripetizioni: vecchio.blocchi[j].ripetizioni,
                          carico: fatti[i].blocchi[j].carico >
                                  vecchio.blocchi[j].carico
                              ? fatti[i].blocchi[j].carico
                              : vecchio.blocchi[j].carico,
                        ),
                    ],
                  );
                }
                salvaScheda(schedaAttuale);

                Navigator.pop(contextFinestra);
                onSalvato();
                messaggi.showSnackBar(
                  const SnackBar(content: Text('Allenamento salvato')),
                );
              },
              child: const Text('Salva'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Allenamento di oggi',
              style: testi.titleMedium?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            // · è il "puntino" di separazione: "Giorno A · Upper".
            Text(
              '${giorno.nome} · ${giorno.tipo}',
              style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
            ),
            const SizedBox(height: 12),
            if (giorno.esercizi.isEmpty)
              Text(
                'Nessun esercizio: aggiungili nella sezione Scheda.',
                style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
              ),
            for (final esercizio in giorno.esercizi) ...[
              // Linea sottile tra un esercizio e l'altro (non prima del primo).
              if (esercizio != giorno.esercizi.first) const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: DettaglioEsercizio(esercizio: esercizio),
              ),
            ],
            // Il pulsante serve solo se c'è qualcosa da segnare.
            if (giorno.esercizi.isNotEmpty) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => _apriSegnaComeFatto(context),
                child: const Text('Segna come fatto'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Card mostrata al posto dell'allenamento quando oggi hai già segnato "fatto".
class _CardAllenamentoFatto extends StatelessWidget {
  const _CardAllenamentoFatto({required this.allenamento});

  final AllenamentoFatto allenamento;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: coloreAccento),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Allenamento di oggi fatto',
                    style: testi.titleMedium?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    allenamento.nomeGiorno,
                    style: testi.bodyMedium?.copyWith(
                      color: coloreTestoSecondario,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
