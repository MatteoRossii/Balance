// ============================================================
// dettaglio_esercizio.dart – come si mostra un esercizio della scheda
//
// Usato sia nella sezione Scheda sia nella card "Allenamento di oggi",
// così l'aspetto è identico e si cambia in un posto solo:
//
//   T-bar
//   2 × 8                    40 kg
//   1 × 12                   30 kg
//   superset con curl            ← nota (se c'è)
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/features/oggi/diario.dart'; // formattaKg
import 'scheda.dart'; // Esercizio
import 'package:balance/comune/tema.dart';

class DettaglioEsercizio extends StatelessWidget {
  const DettaglioEsercizio({
    super.key,
    required this.esercizio,
    this.inAumento = false,
  });

  final Esercizio esercizio;
  // true → freccia verde accanto ai kg: eri pronto a salire (solo in Oggi).
  final bool inAumento;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          esercizio.nome,
          style: testi.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        // Una riga per blocco: serie × ripetizioni a sinistra, kg a destra.
        for (final blocco in esercizio.blocchi)
          Row(
            children: [
              Expanded(
                child: Text(
                  '${blocco.serie} × ${blocco.ripetizioni}',
                  style: testi.bodyMedium?.copyWith(
                    color: context.colori.testoSecondario,
                  ),
                ),
              ),
              if (inAumento)
                Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(
                    Icons.arrow_upward,
                    size: 18,
                    color: context.colori.accento,
                    semanticLabel: 'Aumento di carico suggerito',
                  ),
                ),
              Text(
                '${formattaKg(blocco.carico)} kg',
                style: testi.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        if (esercizio.note.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              esercizio.note,
              style: testi.bodyMedium?.copyWith(
                color: context.colori.testoSecondario,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
      ],
    );
  }
}
