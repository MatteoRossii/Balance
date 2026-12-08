// ============================================================
// card_riposo.dart – la card di Oggi nei giorni di riposo
// (le regole stanno in regole.dart)
// ============================================================

import 'package:flutter/material.dart';

import 'archivio.dart';
import 'regole.dart';
import 'scheda.dart';
import 'schermata_oggi.dart'; // elencoDiario
import 'schermata_scheda.dart'; // schedaAttuale
import 'stile_allenamento.dart';
import 'tema.dart';

const _giorni = [
  'Lunedì',
  'Martedì',
  'Mercoledì',
  'Giovedì',
  'Venerdì',
  'Sabato',
  'Domenica',
];

class CardRiposo extends StatelessWidget {
  const CardRiposo({
    super.key,
    required this.giorno,
    required this.onCambiato,
  });

  // L'allenamento che tocca (il prossimo del giro A → B → C).
  final GiornoAllenamento giorno;
  final VoidCallback onCambiato;

  void _cambia(Scheda nuova) {
    schedaAttuale = nuova;
    salvaScheda(schedaAttuale);
    onCambiato();
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final adesso = DateTime.now();
    final oggi = DateTime(adesso.year, adesso.month, adesso.day);
    final saltata = sedutaSaltata(schedaAttuale, elencoDiario, oggi);
    final domaniSiAllena =
        schedaAttuale.giorniAllenamento.contains(oggi.weekday % 7 + 1);
    final nome = '${giorno.nome} · ${giorno.tipo}';

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TestataCard(
              icona: Icons.bedtime_outlined,
              titolo: 'Oggi riposo',
              sottotitolo: saltata == null
                  ? 'Giornata di recupero'
                  : 'Seduta da recuperare',
            ),
            const SizedBox(height: 16),
            Text(
              saltata == null
                  ? 'Prossimo allenamento: $nome.'
                  : '${_giorni[saltata.weekday - 1]} non è stato registrato '
                      '$nome. Vuoi recuperarlo oggi?',
              style: testi.bodyMedium,
            ),
            if (domaniSiAllena) ...[
              const SizedBox(height: 8),
              Text(
                'Domani è già previsto un allenamento.',
                style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
              ),
            ],
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.end,
                children: [
                  if (saltata != null) ...[
                    TextButton(
                      onPressed: () => _cambia(
                        schedaAttuale.conRecuperoRifiutato(saltata),
                      ),
                      child: const Text('No, riposo'),
                    ),
                    TextButton(
                      onPressed: () =>
                          _cambia(schedaAttuale.conAllenamentoExtra(oggi)),
                      child: const Text('Sì, recupera'),
                    ),
                  ] else
                    TextButton(
                      onPressed: () =>
                          _cambia(schedaAttuale.conAllenamentoExtra(oggi)),
                      child: const Text('Allenati comunque'),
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
