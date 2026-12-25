// ============================================================
// riquadri_oggi.dart – i due riquadri affiancati di Oggi:
// "Da fare" a sinistra e il prossimo esame a destra
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/comune/archivio.dart';
import 'package:balance/comune/dati.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/calendario/regole_eventi.dart';
import 'da_fare.dart';
import 'regole.dart'; // giorniTra

// Quante voci si vedono nel riquadro "Da fare": le altre si aprono toccandolo.
const _vociNelRiquadro = 2;

// Lo scheletro comune: una card toccabile con il suo colore.
class _Riquadro extends StatelessWidget {
  const _Riquadro({required this.onTap, required this.child, this.colore});

  final VoidCallback onTap;
  final Widget child;
  final Color? colore; // null = colore normale delle card

  @override
  Widget build(BuildContext context) {
    return Card(
      color: colore,
      clipBehavior: Clip.antiAlias, // il tocco resta dentro gli angoli tondi
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(14), child: child),
      ),
    );
  }
}

class RiquadroEsame extends StatelessWidget {
  const RiquadroEsame({super.key, required this.onTap});

  final VoidCallback onTap; // porta al Calendario

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final oggi = DateTime.now();
    final esami = prossimiEsami(elencoEventi, oggi);
    final Evento? esame = esami.isEmpty ? null : esami.first;
    final giorni = esame == null ? null : giorniTra(oggi, esame.data);
    // Arancio solo quando è ora di studiare.
    final vicino = giorni != null && giorni <= giorniAvvisoEsame;
    final colori = context.colori;
    final colore = vicino ? colori.promemoriaTesto : colori.testo;
    final secondario = vicino ? colori.promemoriaTesto : colori.testoSecondario;
    final piccolo = testi.bodyMedium?.copyWith(color: secondario);

    return _Riquadro(
      onTap: onTap,
      colore: vicino ? colori.promemoriaSfondo : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Esame',
            style: testi.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colore,
            ),
          ),
          const SizedBox(height: 8),
          if (esame == null) ...[
            Text('Nessun esame', style: testi.bodyLarge),
            Text('Tocca per aggiungerlo', style: piccolo),
          ] else ...[
            // FittedBox: con i caratteri grandi il numero si rimpicciolisce
            // invece di uscire dal riquadro.
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                giorni == 0 ? 'Oggi' : '$giorni',
                style: testi.displaySmall?.copyWith(
                  fontSize: 40,
                  height: 1.1,
                  fontWeight: FontWeight.bold,
                  color: colore,
                ),
              ),
            ),
            if (giorni != 0)
              Text(giorni == 1 ? 'giorno' : 'giorni', style: piccolo),
            const SizedBox(height: 4),
            Text(
              esame.nome,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: testi.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colore,
              ),
            ),
            if (esami.length > 1)
              Text(
                esami.length == 2 ? '+1 altro' : '+${esami.length - 1} altri',
                style: piccolo,
              ),
            if (vicino)
              Text(
                giorni == 0 ? 'In bocca al lupo!' : 'Concentrati sullo studio',
                style: piccolo,
              ),
          ],
        ],
      ),
    );
  }
}

class RiquadroDaFare extends StatelessWidget {
  const RiquadroDaFare({super.key, required this.onCambiato});

  final VoidCallback onCambiato; // ridisegna Oggi

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final grigio = context.colori.testoSecondario;
    // Prima quelle ancora da fare, poi quelle già spuntate.
    final voci = [
      ...elencoDaFare.where((a) => !a.fatta),
      ...elencoDaFare.where((a) => a.fatta),
    ];
    final altre = voci.length - _vociNelRiquadro;

    return _Riquadro(
      onTap: () => _apriElenco(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Da fare',
                  style: testi.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                onPressed: () async {
                  await _aggiungi(context);
                  onCambiato();
                },
                icon: const Icon(Icons.add),
                tooltip: 'Aggiungi',
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (voci.isEmpty)
            Text('Niente in lista',
                style: testi.bodyMedium?.copyWith(color: grigio)),
          for (final attivita in voci.take(_vociNelRiquadro))
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  Icon(
                    attivita.fatta ? Icons.check_circle : Icons.circle_outlined,
                    size: 16,
                    color: attivita.fatta ? context.colori.accento : grigio,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      attivita.testo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: testi.bodyMedium?.copyWith(
                        color: attivita.fatta ? grigio : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (altre > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                altre == 1 ? 'un\'altra' : 'altre $altre',
                style: testi.bodySmall?.copyWith(color: grigio),
              ),
            ),
        ],
      ),
    );
  }

  // La lista completa: qui si spunta, si elimina e si aggiunge.
  void _apriElenco(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, ridisegnaFinestra) {
          // Dopo ogni modifica si aggiornano sia la finestra sia Oggi.
          void aggiorna() {
            ridisegnaFinestra(() {});
            onCambiato();
          }

          final grigio = context.colori.testoSecondario;
          return AlertDialog(
            scrollable: true,
            title: const Text('Da fare'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (elencoDaFare.isEmpty) const Text('Nessuna attività.'),
                for (final attivita in elencoDaFare)
                  Row(
                    children: [
                      Checkbox(
                        value: attivita.fatta,
                        onChanged: (valore) {
                          _cambiaSpunta(attivita, valore ?? false);
                          aggiorna();
                        },
                      ),
                      Expanded(
                        child: Text(
                          attivita.testo,
                          style: TextStyle(
                            color: attivita.fatta ? grigio : null,
                          ),
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        icon:
                            Icon(Icons.delete_outline, size: 20, color: grigio),
                        tooltip: 'Elimina',
                        onPressed: () {
                          elencoDaFare.remove(attivita);
                          salvaDaFare(elencoDaFare);
                          aggiorna();
                        },
                      ),
                    ],
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  await _aggiungi(context);
                  if (context.mounted) aggiorna();
                },
                child: const Text('Aggiungi'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Chiudi'),
              ),
            ],
          );
        },
      ),
    );
  }

  // Spunta (o toglie la spunta): si salva il giorno, così domani sparisce.
  void _cambiaSpunta(Attivita attivita, bool spuntata) {
    final adesso = DateTime.now();
    elencoDaFare[elencoDaFare.indexOf(attivita)] = Attivita(
      testo: attivita.testo,
      completataIl:
          spuntata ? DateTime(adesso.year, adesso.month, adesso.day) : null,
    );
    salvaDaFare(elencoDaFare);
  }

  // Finestra per una voce nuova.
  Future<void> _aggiungi(BuildContext context) {
    var testo = '';
    final chiaveModulo = GlobalKey<FormState>();

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nuova attività'),
          content: Form(
            key: chiaveModulo,
            child: TextFormField(
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Descrizione'),
              onChanged: (scritto) => testo = scritto,
              validator: (scritto) {
                if (scritto == null || scritto.trim().isEmpty) {
                  return 'Inserisci una descrizione';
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
                if (!chiaveModulo.currentState!.validate()) return;
                elencoDaFare.add(Attivita(testo: testo.trim()));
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
}
