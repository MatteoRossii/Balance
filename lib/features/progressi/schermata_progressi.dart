// ============================================================
// schermata_progressi.dart – sezione "Progressi" della barra in basso
//
// Titolo, riquadri della settimana e della programmazione e, in fondo, il backup dei dati. Grafici e
// andamento dei carichi arriveranno sopra il backup.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Clipboard: gli "appunti" del telefono

import 'package:balance/comune/archivio.dart';
import 'backup.dart';
import 'pagina_diario.dart';
import 'card_andamento.dart';
import 'package:balance/comune/spazio_sicuro.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/comune/versione.dart';
import 'package:balance/comune/dati.dart';
import 'package:balance/features/oggi/regole.dart'; // seduteDellaSettimana
import 'package:balance/features/scheda/settimana.dart'; // Sport

class SchermataProgressi extends StatelessWidget {
  const SchermataProgressi({super.key});

  // Raccoglie tutti i dati che oggi l'app tiene in memoria.
  DatiBackup _datiAttuali() {
    return DatiBackup(
      scheda: schedaAttuale,
      checkIn: elencoCheckIn,
      daFare: elencoDaFare,
      diario: elencoDiario,
      bozza: bozzaOggi,
      corse: elencoSedute,
      eventi: elencoEventi,
    );
  }

  // "Copia backup": mette il testo del backup negli appunti del telefono.
  Future<void> _copiaBackup(BuildContext context) async {
    final testo = creaBackup(_datiAttuali(), DateTime.now());
    final messaggi = ScaffoldMessenger.of(context);
    try {
      await Clipboard.setData(ClipboardData(text: testo));
      final kb = (testo.length / 1024).ceil();
      messaggi.showSnackBar(
        SnackBar(
          content: Text(
            'Backup copiato ($kb KB). Conservalo in un luogo sicuro, '
            'ad esempio nell\'app Note.',
          ),
        ),
      );
    } catch (errore) {
      // Se il telefono non lascia copiare, mostriamo il testo da
      // selezionare e copiare a mano.
      if (context.mounted) {
        _mostraTestoDaCopiare(context, testo);
      }
    }
  }

  // Piano B: il testo del backup in una finestra, da selezionare a mano.
  void _mostraTestoDaCopiare(BuildContext context, String testo) {
    showDialog(
      context: context,
      builder: (contextFinestra) => AlertDialog(
        title: const Text('Copia manuale del backup'),
        scrollable: true,
        content: SelectableText(testo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextFinestra),
            child: const Text('Chiudi'),
          ),
        ],
      ),
    );
  }

  // "Ripristina da backup": finestra dove incollare il testo.
  void _apriRipristino(BuildContext context) {
    final messaggi = ScaffoldMessenger.of(context);
    final controllerTesto = TextEditingController();
    // Messaggio d'errore mostrato nella finestra (null = nessuno).
    String? errore;

    showDialog(
      context: context,
      builder: (contextFinestra) => StatefulBuilder(
        builder: (contextFinestra, aggiornaFinestra) => AlertDialog(
          title: const Text('Ripristina da backup'),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Incolla il testo del backup. I dati attuali verranno '
                'sostituiti.',
                style: TextStyle(color: context.colori.testoSecondario),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controllerTesto,
                minLines: 4,
                maxLines: 8,
                keyboardType: TextInputType.multiline,
                decoration: const InputDecoration(
                  hintText: 'Incolla il backup',
                  border: OutlineInputBorder(),
                ),
              ),
              TextButton.icon(
                // Mette nella casella il testo copiato in precedenza.
                onPressed: () async {
                  final appunti = await Clipboard.getData(Clipboard.kTextPlain);
                  controllerTesto.text = appunti?.text ?? '';
                },
                icon: const Icon(Icons.content_paste),
                label: const Text('Incolla dagli appunti'),
              ),
              if (errore != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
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
                // 1) Leggiamo e controlliamo TUTTO il testo prima di toccare
                // qualsiasi dato: se c'è un problema, non cambia niente.
                final DatiBackup dati;
                try {
                  dati = leggiBackup(controllerTesto.text);
                } on FormatException catch (problema) {
                  aggiornaFinestra(() => errore = problema.message);
                  return;
                }
                // 2) Il testo è valido: chiediamo conferma.
                _chiediConferma(contextFinestra, dati, () {
                  Navigator.pop(contextFinestra); // chiude la finestra
                  messaggi.showSnackBar(
                    const SnackBar(
                        content: Text('Dati ripristinati correttamente')),
                  );
                });
              },
              child: const Text('Ripristina'),
            ),
          ],
        ),
      ),
    );
  }

  // Ultima conferma: dice cosa c'è nel backup e che i dati attuali
  // verranno sostituiti. Se confermi, applica e poi chiama `alTermine`.
  void _chiediConferma(
    BuildContext context,
    DatiBackup dati,
    VoidCallback alTermine,
  ) {
    showDialog(
      context: context,
      builder: (contextConferma) => AlertDialog(
        title: const Text('Sostituire i dati?'),
        content: Text(
          'Il backup contiene ${dati.scheda.giorni.length} giorni di scheda, '
          '${dati.diario.length} allenamenti nel diario e '
          '${dati.checkIn.length} check-in.\n\n'
          'I dati attualmente presenti nell\'app verranno sostituiti.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextConferma),
            child: const Text('Annulla'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(contextConferma).colorScheme.error,
            ),
            onPressed: () async {
              Navigator.pop(contextConferma);
              await _applica(dati);
              alTermine();
            },
            child: const Text('Sostituisci'),
          ),
        ],
      ),
    );
  }

  // Mette i dati del backup al posto di quelli attuali, in memoria e sul
  // telefono. Le altre sezioni (Oggi, Scheda) rileggono i dati quando le
  // apri, quindi non serve altro.
  Future<void> _applica(DatiBackup dati) async {
    schedaAttuale = dati.scheda;
    elencoCheckIn = dati.checkIn;
    elencoDaFare = dati.daFare;
    elencoDiario = dati.diario;
    bozzaOggi = dati.bozza;
    elencoSedute = [...dati.corse];
    await salvaSedute(elencoSedute);
    elencoEventi = [...dati.eventi];
    await salvaEventi(elencoEventi);

    await salvaScheda(schedaAttuale);
    await salvaCheckIn(elencoCheckIn);
    await salvaDaFare(elencoDaFare);
    await salvaDiario(elencoDiario);
    final bozza = bozzaOggi;
    if (bozza != null) {
      await salvaBozza(bozza);
    } else {
      await cancellaBozza();
    }
  }

  // Un riquadro: etichetta, numero grande, unità.
  Widget _riquadro(
    BuildContext context,
    TextTheme testi,
    String etichetta,
    String valore,
    String unita,
  ) {
    final grigio =
        testi.bodySmall?.copyWith(color: context.colori.testoSecondario);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(etichetta, style: grigio),
            const SizedBox(height: 4),
            Text(
              valore,
              style: testi.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(unita, style: grigio),
          ],
        ),
      ),
    );
  }

  // Automatico (segue l'iPhone), chiaro o scuro.
  Widget _cardTema(TextTheme testi) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Aspetto',
              style: testi.titleMedium?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ValueListenableBuilder(
                valueListenable: temaScelto,
                builder: (context, tema, _) => SegmentedButton<ThemeMode>(
                  showSelectedIcon: false,
                  style: SegmentedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                  segments: const [
                    ButtonSegment(value: ThemeMode.system, label: Text('Auto')),
                    ButtonSegment(
                        value: ThemeMode.light, label: Text('Chiaro')),
                    ButtonSegment(value: ThemeMode.dark, label: Text('Scuro')),
                  ],
                  selected: {tema},
                  onSelectionChanged: (scelti) {
                    temaScelto.value = scelti.first;
                    salvaTema(scelti.first);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final (fatte, previste) = seduteDellaSettimana(
        schedaAttuale, elencoDiario, elencoSedute, DateTime.now());
    final haScheda = schedaAttuale.sport.contains(Sport.palestra) &&
        schedaAttuale.giorni.any((giorno) => giorno.esercizi.isNotEmpty);
    final avvisi = haScheda
        ? avvisiScarico(
            schedaAttuale, elencoCheckIn, elencoDiario, DateTime.now())
        : [
            ('Nessuna scheda di palestra con esercizi', ''),
            (
              'Giorni di indolenzimento di fila ',
              '0/${const ConfigRegole().sogliaIndolenzimento}',
            ),
          ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Titolo a sinistra, icona del diario a destra.
        Row(
          children: [
            Expanded(
              child: Text(
                'Progressi',
                style: testi.headlineMedium?.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaginaDiario()),
              ),
              tooltip: 'Diario degli allenamenti',
              icon: const Icon(Icons.menu_book_outlined),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _riquadro(
                context,
                testi,
                'Questa settimana',
                previste == 0 ? '$fatte' : '$fatte/$previste',
                'allenamenti fatti',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _riquadro(
                context,
                testi,
                'Programmazione',
                haScheda
                    ? '${schedaAttuale.settimanaCorrente.clamp(1, schedaAttuale.durataSettimane)}'
                        '/${schedaAttuale.durataSettimane}'
                    : '0',
                'settimane',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          color: context.colori.verdeChiaro,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Scarico',
                  style: testi.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                for (final (testo, grassetto) in avvisi) ...[
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      text: testo,
                      children: [
                        TextSpan(
                          text: grassetto,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    style: testi.bodyMedium,
                  ),
                ],
                const SizedBox(height: 12),
                // Legenda.
                Text(
                  'Quando uno dei due scatta, Balance calcola la settimana '
                  'di scarico della tua scheda.',
                  style: testi.bodySmall?.copyWith(
                    color: context.colori.testoSecondario,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const CardAndamento(),
        const SizedBox(height: 16),

        // ---- BACKUP ----
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Backup dei dati',
                  style: testi.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Scheda, diario e check-in sono salvati solo su questo '
                  'dispositivo e vanno persi se l\'app viene reinstallata '
                  'o se iOS ne cancella i dati. Copia periodicamente il '
                  'backup e conservalo, ad esempio nell\'app Note.',
                  style: testi.bodyMedium?.copyWith(
                    color: context.colori.testoSecondario,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => _copiaBackup(context),
                  child: const Text('Copia backup'),
                ),
                const SizedBox(height: 12),
                FilledButton.tonal(
                  onPressed: () => _apriRipristino(context),
                  child: const Text('Ripristina da backup'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _cardTema(testi),
        // Riga informativa piccola: quale versione sta girando e quanto
        // spazio lascia libero l'iPhone in basso. Serve per capire i problemi.
        const SizedBox(height: 16),
        Center(
          child: Text(
            'Versione $versioneApp · spazio in basso '
            '${spazioSicuroInBasso().round()} px',
            style: testi.bodySmall
                ?.copyWith(color: context.colori.testoSecondario),
          ),
        ),
      ],
    );
  }
}
