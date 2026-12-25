// ============================================================
// schermata_oggi.dart – sezione "Oggi" della barra in basso
// ============================================================

import 'package:flutter/cupertino.dart'; // interruttore No/Sì stile iPhone
import 'package:flutter/material.dart';

import 'package:balance/comune/tema.dart';
import 'check_in.dart';
import 'package:balance/comune/archivio.dart';
import 'card_riposo.dart';
import 'card_allenamento.dart';
import 'card_scarico.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'stile_allenamento.dart'; // GiornoAllenamento
import 'riquadri_oggi.dart';
import 'diario.dart';
import 'regole.dart';
import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/calendario/regole_eventi.dart';
import 'package:balance/comune/dati.dart';
import 'package:balance/comune/date.dart';

// Livello di energia (scala del check-in): posizione 0 = voto 1 ... 4 = voto 5.
const _nomiSensazioni = [
  'Molto basso',
  'Basso',
  'Medio',
  'Buono',
  'Ottimo',
];

// StatefulWidget: la schermata deve ricordare le scelte del check-in.
class SchermataOggi extends StatefulWidget {
  const SchermataOggi({super.key, this.onApriCalendario});

  // Toccando il riquadro dell'esame si passa alla sezione Calendario.
  final VoidCallback? onApriCalendario;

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
          color: context.colori.testoSecondario,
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
                dataEstesa(checkIn.data),
                style: testi.bodyMedium
                    ?.copyWith(color: context.colori.testoSecondario),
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
                  color: context.colori.verdeChiaro,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    // Cerchio verde pieno con il voto in bianco.
                    Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: context.colori.accento,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${checkIn.sensazione}',
                        style: testi.headlineSmall?.copyWith(
                          color: context.colori.suAccento,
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
                              color: context.colori.accentoScuro,
                            ),
                          ),
                          Text(
                            'livello di energia, da 1 a 5',
                            style: testi.bodySmall?.copyWith(
                              color: context.colori.testoSecondario,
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
                        backgroundColor: context.colori.promemoriaSfondo,
                        labelStyle: TextStyle(
                          color: context.colori.promemoriaTesto,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                      ),
                  ],
                )
              else
                Row(
                  children: [
                    Icon(Icons.check_circle, color: context.colori.accento),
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

  // Etichetta di un'opzione dell'interruttore No/Sì: un po' di spazio
  // intorno (così è comoda da toccare) e il font Inter del nostro tema.
  // Scelta → testo scuro in grassetto; non scelta → testo grigio.
  Widget _etichettaInterruttore(String testo, bool scelta, TextTheme testi) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Text(
        testo,
        style: testi.labelLarge?.copyWith(
          color: scelta ? context.colori.testo : context.colori.testoSecondario,
          fontWeight: scelta ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }

  // Un impegno di oggi: una riga sola, sopra i due riquadri.
  Widget _rigaImpegno(Evento e, TextTheme testi) {
    final colore = context.colori.impegno;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.colori.impegnoSfondo,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.event, size: 20, color: colore),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              e.nome,
              style: testi.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colore,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    // L'allenamento segnato oggi (null se non ancora fatto).
    final allenamentoOggi = allenamentoDiOggi(elencoDiario, DateTime.now());
    final scarico = statoScarico(schedaAttuale, DateTime.now());
    final inScarico = scarico == StatoScarico.attivo;
    final muscoloScarico = schedaAttuale.muscoloScarico;
    // Il muscolo per cui proporre lo scarico mirato (o null).
    final proposta = muscoloDaScaricare(
      schedaAttuale,
      elencoCheckIn,
      elencoDiario,
      DateTime.now(),
    );
    // Il giorno della scheda che tocca oggi.
    // Con esercizi già registrati il giorno è quello della bozza.
    var giornoOggi = giornoScelto(schedaAttuale, elencoDiario, DateTime.now());
    for (final giorno in schedaAttuale.giorni) {
      if (bozzaDiOggi(bozzaOggi, giorno, DateTime.now()) != null) {
        giornoOggi = giorno;
      }
    }
    final bozza = bozzaDiOggi(bozzaOggi, giornoOggi, DateTime.now());
    final piano = pianoDi(schedaAttuale, DateTime.now());
    // Senza palestra spariscono scarico e allenamento con i pesi.
    final conPalestra = schedaAttuale.sport.contains(Sport.palestra);
    SedutaFatta? sedutaOggi;
    for (final corsa in elencoSedute) {
      if (stessoGiorno(corsa.data, DateTime.now())) {
        sedutaOggi = corsa;
      }
    }

    // ListView come nella Scheda: si può scorrere su schermi piccoli.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Data di oggi, piccola e grigia, sopra il titolo.
        Text(
          conMaiuscola(dataEstesa(DateTime.now())),
          style:
              testi.bodyLarge?.copyWith(color: context.colori.testoSecondario),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                'Oggi',
                style: testi.headlineMedium?.copyWith(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (_checkInOggi != null)
              IconButton.filledTonal(
                onPressed: _mostraCheckIn,
                icon: const Icon(Icons.check),
                tooltip: 'Visualizza check-in',
              ),
          ],
        ),
        const SizedBox(height: 16),

        // ---- CHECK-IN ----
        // Il modulo c'è solo finché non hai salvato il check-in di oggi.
        if (_checkInOggi == null) ...[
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
                      color: context.colori.testoSecondario,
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
                        selectedBackgroundColor: context.colori.accento,
                        selectedForegroundColor: context.colori.suAccento,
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
                  Divider(height: 32, color: context.colori.bordo),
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
                        backgroundColor: context.colori.bordo, // binario grigio
                        thumbColor:
                            context.colori.selettore, // riquadro che scorre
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
                          for (final muscolo in elencoMuscoli)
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
                        'Seleziona almeno un muscolo',
                        style: testi.bodyMedium?.copyWith(
                          color: context.colori.testoSecondario,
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
                      disabledBackgroundColor: context.colori.accento,
                      disabledForegroundColor: context.colori.suAccento,
                    ),
                    child: const Text('Salva check-in'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        // ---- IMPEGNI DI OGGI ----
        for (final e in impegniDiOggi(elencoEventi, DateTime.now())) ...[
          _rigaImpegno(e, testi),
          const SizedBox(height: 12),
        ],
        // ---- DA FARE e PROSSIMO ESAME, affiancati ----
        // IntrinsicHeight + stretch: i due riquadri hanno la stessa altezza.
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: RiquadroDaFare(onCambiato: () => setState(() {})),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: RiquadroEsame(
                  onTap: () => widget.onApriCalendario?.call(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Oggi già fatto → card "✓ fatto"; altrimenti il giorno che tocca
        // (quello dopo l'ultimo nel diario), con la bozza di oggi se c'è.
        // Scarico: proposta, settimana in corso o ripartenza.
        if (conPalestra && scarico != StatoScarico.nessuno) ...[
          CardScarico(stato: scarico, onCambiato: () => setState(() {})),
          const SizedBox(height: 16),
        ],
        if (conPalestra && proposta != null) ...[
          CardIndolenzimento(
            muscolo: proposta,
            onCambiato: () => setState(() {}),
          ),
          const SizedBox(height: 16),
        ],
        if (schedaAttuale.sport.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: TestataCard(
                icona: Icons.sports,
                titolo: 'Scegli i tuoi sport',
                sottotitolo: 'Impostali nella sezione Scheda.',
              ),
            ),
          )
        else if (allenamentoOggi != null)
          CardAllenamentoFatto(allenamento: allenamentoOggi)
        else if (sedutaOggi != null)
          CardSportFatto(seduta: sedutaOggi)
        // Se hai già registrato un esercizio, resta la palestra.
        else if (bozza == null && piano != null && piano != Sport.palestra)
          CardSport(sport: piano, onCambiato: () => setState(() {}))
        else if (bozza == null && piano == null)
          CardRiposo(onCambiato: () => setState(() {}))
        else
          CardAllenamento(
            // Durante lo scarico: la copia alleggerita del giorno.
            giorno: !inScarico
                ? giornoOggi
                : muscoloScarico == null
                    ? giornoDiScarico(giornoOggi)
                    : giornoDiScaricoMirato(giornoOggi, muscoloScarico),
            originale: giornoOggi,
            alleggeriti: {
              if (inScarico)
                for (final esercizio in giornoOggi.esercizi)
                  if (muscoloScarico == null ||
                      esercizio.muscoli.contains(muscoloScarico))
                    esercizio.nome,
            },
            scaricoTotale: inScarico && muscoloScarico == null,
            bozza: bozza,
            consiglio: consiglioDiOggi(_checkInOggi),
            // Ogni esercizio segnato e il salvataggio finale ridisegnano Oggi.
            onCambiato: () => setState(() {}),
          ),
        // Cambiare attività o giorno della scheda, finché non hai iniziato.
        if (schedaAttuale.sport.isNotEmpty &&
            allenamentoOggi == null &&
            sedutaOggi == null &&
            bozza == null)
          PulsanteCambia(onCambiato: () => setState(() {})),
        // Lo scarico si può anche decidere da soli.
        if (conPalestra && scarico == StatoScarico.nessuno) ...[
          const SizedBox(height: 8),
          PulsanteScarico(onCambiato: () => setState(() {})),
        ],
      ],
    );
  }
}
