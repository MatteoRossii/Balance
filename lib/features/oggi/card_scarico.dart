// ============================================================
// card_scarico.dart – quello che si vede in Oggi riguardo allo scarico
// (le regole stanno in regole.dart: qui solo grafica e salvataggio)
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/comune/archivio.dart';
import 'regole.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/comune/dati.dart';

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
        final muscolo = schedaAttuale.muscoloScarico;
        titolo = 'Scarico${muscolo == null ? '' : ' $muscolo'} · '
            'giorno $giorno di ${config.durataScaricoGiorni}';
        testo = muscolo == null
            ? 'Mantieni 3–4 ripetizioni di margine in ogni serie. Evita drop '
                'set e superserie a cedimento.'
            : 'Sono ridotti solo gli esercizi che coinvolgono $muscolo. '
                'Eseguili con uno sforzo molto contenuto.';
        pulsanti = [
          TextButton(
            // Se la programmazione è già finita non va riproposto.
            onPressed: () => _cambiaScheda(
              schedaAttuale.conScarico(
                rifiutato: muscolo == null
                    ? schedaAttuale.programmazioneFinita
                    : schedaAttuale.scaricoRifiutato,
                azzeramenti: muscolo == null
                    ? null
                    : {...schedaAttuale.azzeramenti, muscolo: _oggi()},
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
                passate: schedaAttuale.passateCon(_oggi(), nuova: true),
                sport: schedaAttuale.sport,
                settimana: schedaAttuale.settimana,
                giorniDal: schedaAttuale.giorniDal,
                // Si riparte: l'indolenzimento si conta da capo.
                azzeramenti: {
                  for (final muscolo in elencoMuscoli) muscolo: _oggi(),
                },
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
      color: context.colori.verdeChiaro,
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

// Proposta di scarico mirato: un muscolo spesso indolenzito.
class CardIndolenzimento extends StatelessWidget {
  const CardIndolenzimento({
    super.key,
    required this.muscolo,
    required this.onCambiato,
  });

  final String muscolo;
  final VoidCallback onCambiato;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    const config = ConfigRegole();

    return Card(
      color: context.colori.verdeChiaro,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recupero incompleto: $muscolo',
              style: testi.titleMedium?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Hai segnalato indolenzimento per ${config.sogliaIndolenzimento} '
              'allenamenti consecutivi. È consigliata una settimana di scarico '
              'per gli esercizi che coinvolgono questo muscolo.',
              style: testi.bodyMedium,
            ),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.end,
                children: [
                  TextButton(
                    // Rifiutata: il conteggio di quel muscolo riparte.
                    onPressed: () => _cambiaScheda(
                      schedaAttuale.conScarico(
                        inizio: schedaAttuale.inizioScarico,
                        rifiutato: schedaAttuale.scaricoRifiutato,
                        muscolo: schedaAttuale.muscoloScarico,
                        azzeramenti: {
                          ...schedaAttuale.azzeramenti,
                          muscolo: _oggi(),
                        },
                      ),
                      onCambiato,
                    ),
                    child: const Text('Rifiuta'),
                  ),
                  TextButton(
                    // Accettata: si conta di nuovo solo dopo i 7 giorni.
                    onPressed: () => _cambiaScheda(
                      schedaAttuale.conScarico(
                        inizio: _oggi(),
                        muscolo: muscolo,
                        rifiutato: schedaAttuale.scaricoRifiutato,
                        azzeramenti: {
                          ...schedaAttuale.azzeramenti,
                          muscolo: _oggi().add(
                            Duration(days: config.durataScaricoGiorni - 1),
                          ),
                        },
                      ),
                      onCambiato,
                    ),
                    child: const Text('Accetta'),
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
