// ============================================================
// schermata_oggi.dart – sezione "Oggi" della barra in basso
// ============================================================

import 'package:flutter/material.dart';

import 'tema.dart';
import 'check_in.dart';
import 'archivio.dart';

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

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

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
                  const SizedBox(height: 12),
                  // SizedBox largo quanto la card: i 5 pulsanti si dividono
                  // tutto lo spazio invece di stare stretti a sinistra.
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<int>(
                      // Pulsanti più alti e con poco margine ai lati,
                      // così il nome dello stato ci sta anche su iPhone SE.
                      style: SegmentedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 12,
                        ),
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
                                Text(
                                  '$voto',
                                  style: testi.titleLarge?.copyWith(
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
                                  style: testi.labelSmall,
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
                  const SizedBox(height: 20),
                  Text(
                    'Hai dolori muscolari?',
                    style: testi.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // <bool>: il valore di ogni pulsante è vero o falso.
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('No')),
                      ButtonSegment(value: true, label: Text('Sì')),
                    ],
                    selected: {_dolori},
                    onSelectionChanged: (nuovi) {
                      setState(() {
                        _dolori = nuovi.first;
                        // Tornando su "No" togliamo i muscoli scelti.
                        if (!_dolori) {
                          _muscoliDoloranti.clear();
                        }
                      });
                    },
                    showSelectedIcon: false,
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
                    child: const Text('Salva check-in'),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
