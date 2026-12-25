// ============================================================
// stile_allenamento.dart – i pezzi grafici delle card di allenamento
// ============================================================

import 'package:flutter/material.dart';

import 'diario.dart'; // formattaKg
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/comune/tema.dart';

// Testata delle card: icona nel cerchio verde chiaro, titolo e sottotitolo.
class TestataCard extends StatelessWidget {
  const TestataCard({
    super.key,
    required this.icona,
    required this.titolo,
    required this.sottotitolo,
  });

  final IconData icona;
  final String titolo;
  final String sottotitolo;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.colori.verdeChiaro,
            shape: BoxShape.circle,
          ),
          child: Icon(icona, color: context.colori.accento, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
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
              Text(
                sottotitolo,
                style: testi.bodyMedium
                    ?.copyWith(color: context.colori.testoSecondario),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Il riquadro toccabile di un esercizio:
//
//   (1)  Panca piana                  >
//        4 × 8   70 kg
//
// Quando è registrato diventa verde chiaro, con la spunta e i dati fatti.
class RiquadroEsercizio extends StatelessWidget {
  const RiquadroEsercizio({
    super.key,
    required this.numero,
    required this.esercizio,
    required this.fatto,
    required this.inAumento,
    required this.onTap,
    this.onAnnulla,
  });

  final int numero;
  final Esercizio esercizio;
  final EsercizioFatto? fatto; // null = ancora da fare
  final bool inAumento;
  final VoidCallback onTap;
  // Toccando la spunta verde: l'esercizio torna "da fare" (null = non si può).
  final VoidCallback? onAnnulla;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final completato = fatto != null;
    final grigio =
        testi.bodyMedium?.copyWith(color: context.colori.testoSecondario);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      // Material (e non Container): così l'onda del tocco si vede.
      child: Material(
        color: completato ? context.colori.verdeChiaro : context.colori.sfondo,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            // Meno spazio a sinistra e in verticale: lo recupera il padding
            // attorno al cerchio, così l'area da toccare è più grande (44).
            padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
            child: Row(
              children: [
                // Il cerchio con la spunta è un pulsante a sé: se è verde,
                // toccarlo annulla "Fatto" (il resto del riquadro riapre
                // l'esercizio per correggerlo).
                GestureDetector(
                  onTap: completato ? onAnnulla : onTap,
                  behavior: HitTestBehavior.opaque,
                  child: Semantics(
                    button: completato && onAnnulla != null,
                    label: completato ? 'Annulla esercizio fatto' : null,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: completato
                              ? context.colori.accento
                              : context.colori.card,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: completato
                                ? context.colori.accento
                                : context.colori.bordo,
                          ),
                        ),
                        child: completato
                            ? Icon(Icons.check,
                                size: 18, color: context.colori.suAccento)
                            : Text(
                                '$numero',
                                style: testi.labelLarge?.copyWith(
                                  color: context.colori.accentoScuro,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fatto?.nome ?? esercizio.nome,
                          style: testi.titleMedium?.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (completato) ...[
                          if (fatto!.alPostoDi.isNotEmpty)
                            Text('Al posto di ${fatto!.alPostoDi}',
                                style: grigio),
                          Text(fatto!.riassunto, style: grigio),
                        ] else
                          for (final blocco in esercizio.blocchi)
                            Row(
                              children: [
                                Text(
                                  '${blocco.serie} × ${blocco.ripetizioni}',
                                  style: grigio,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '${formattaKg(blocco.carico)} kg',
                                  style: testi.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (inAumento) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_upward,
                                    size: 16,
                                    color: context.colori.accento,
                                    semanticLabel:
                                        'Aumento di carico suggerito',
                                  ),
                                ],
                              ],
                            ),
                        if (!completato && esercizio.note.isNotEmpty)
                          Text(
                            esercizio.note,
                            style:
                                grigio?.copyWith(fontStyle: FontStyle.italic),
                          ),
                      ],
                    ),
                  ),
                ),
                if (!completato)
                  Icon(Icons.chevron_right,
                      color: context.colori.testoSecondario),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
