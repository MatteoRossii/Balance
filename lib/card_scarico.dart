// ============================================================
// card_scarico.dart – quello che si vede in Oggi riguardo allo scarico
// (le regole stanno in regole.dart: qui solo grafica e salvataggio)
// ============================================================

import 'package:flutter/material.dart';

import 'archivio.dart';
import 'regole.dart';
import 'scheda.dart';
import 'schermata_scheda.dart'; // schedaAttuale
import 'tema.dart';

DateTime _oggi() {
  final adesso = DateTime.now();
  return DateTime(adesso.year, adesso.month, adesso.day);
}

void _cambiaScheda(Scheda nuova, VoidCallback onCambiato) {
  schedaAttuale = nuova;
  salvaScheda(schedaAttuale);
  onCambiato();
}

// La card: proposta, settimana in corso, oppure ripartenza.
class CardScarico extends StatelessWidget {
  const CardScarico({
    super.key,
    required this.stato,
    required this.onCambiato,
  });

  final StatoScarico stato;
  final VoidCallback onCambiato;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    const config = ConfigRegole();

    final String titolo;
    final String testo;
    final List<Widget> pulsanti;

    switch (stato) {
      case StatoScarico.daProporre:
        titolo = 'Programmazione completata';
        testo =
            'È consigliata una settimana di scarico: volume ridotto e carichi '
            'inferiori negli esercizi multiarticolari.';
        pulsanti = [
          TextButton(
            onPressed: () => _cambiaScheda(
              schedaAttuale.conScarico(rifiutato: true),
              onCambiato,
            ),
            child: const Text('Rifiuta'),
          ),
          TextButton(
            onPressed: () => _cambiaScheda(
              schedaAttuale.conScarico(inizio: _oggi()),
              onCambiato,
            ),
            child: const Text('Accetta'),
          ),
        ];
      case StatoScarico.attivo:
        final giorno =
            giorniTra(schedaAttuale.inizioScarico!, DateTime.now()) + 1;
        titolo = 'Scarico · giorno $giorno di ${config.durataScaricoGiorni}';
        testo =
            'Mantieni 3–4 ripetizioni di margine in ogni serie. Evita drop set '
            'e superserie a cedimento.';
        pulsanti = [
          TextButton(
            // Se la programmazione è già finita non va riproposto.
            onPressed: () => _cambiaScheda(
              schedaAttuale.conScarico(
                rifiutato: schedaAttuale.programmazioneFinita,
              ),
              onCambiato,
            ),
            child: const Text('Termina scarico'),
          ),
        ];
      case StatoScarico.concluso:
        titolo = 'Scarico completato';
        testo = 'Puoi ripartire con la stessa scheda, oppure aggiornarla nella '
            'sezione Scheda e impostare una nuova data di inizio.';
        pulsanti = [
          TextButton(
            onPressed: () => _cambiaScheda(
              Scheda(
                giorni: schedaAttuale.giorni,
                dataInizio: _oggi(),
                durataSettimane: schedaAttuale.durataSettimane,
              ),
              onCambiato,
            ),
            child: const Text('Riparti da oggi'),
          ),
        ];
      case StatoScarico.nessuno:
        return const SizedBox.shrink();
    }

    return Card(
      color: coloreVerdeChiaro,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titolo,
              style: testi.titleMedium?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(testo, style: testi.bodyMedium),
            // Wrap: i pulsanti vanno a capo sugli schermi stretti.
            SizedBox(
              width: double.infinity,
              child: Wrap(alignment: WrapAlignment.end, children: pulsanti),
            ),
          ],
        ),
      ),
    );
  }
}

// Per decidere da soli di fare lo scarico (con conferma).
class PulsanteScarico extends StatelessWidget {
  const PulsanteScarico({super.key, required this.onCambiato});

  final VoidCallback onCambiato;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => showDialog(
        context: context,
        builder: (contextFinestra) => AlertDialog(
          title: const Text('Avviare la settimana di scarico?'),
          content: const Text(
            'Per 7 giorni il carico di allenamento sarà ridotto. '
            'La scheda non verrà modificata.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(contextFinestra),
              child: const Text('Annulla'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(contextFinestra);
                _cambiaScheda(
                  schedaAttuale.conScarico(inizio: _oggi()),
                  onCambiato,
                );
              },
              child: const Text('Avvia'),
            ),
          ],
        ),
      ),
      child: const Text('Avvia una settimana di scarico'),
    );
  }
}
