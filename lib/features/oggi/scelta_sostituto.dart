// ============================================================
// scelta_sostituto.dart – la finestra "con cosa lo sostituisci?"
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/features/scheda/catalogo.dart';
import 'package:balance/features/scheda/scheda.dart';

// Restituisce il nome scelto, o null se annulli. Senza testo propone gli
// esercizi con gli stessi muscoli; scrivendo cerca in tutto il catalogo e
// accetta anche un nome nuovo. Quelli già nel giorno (`delGiorno`) no:
// hanno il loro riquadro.
Future<String?> scegliSostituto(
  BuildContext context,
  Esercizio esercizio,
  Iterable<String> delGiorno,
) {
  final esclusi = {for (final nome in delGiorno) nome.toLowerCase()};
  var testo = '';
  return showDialog<String>(
    context: context,
    builder: (contextFinestra) => StatefulBuilder(
      builder: (contextFinestra, aggiornaFinestra) {
        final scritto = testo.trim();
        final voci = scritto.isEmpty
            ? eserciziSimili(esercizio.muscoli, esclusi).take(8)
            : cercaNelCatalogo(scritto)
                .where((v) => !esclusi.contains(v.nome.toLowerCase()));
        return AlertDialog(
          scrollable: true,
          title: const Text('Sostituisci per oggi'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Cerca o scrivi'),
                onChanged: (valore) => aggiornaFinestra(() => testo = valore),
              ),
              for (final voce in voci)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(voce.nome),
                  onTap: () => Navigator.pop(contextFinestra, voce.nome),
                ),
              if (scritto.isNotEmpty &&
                  voceDelCatalogo(scritto) == null &&
                  !esclusi.contains(scritto.toLowerCase()))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.add),
                  title: Text('Usa "$scritto"'),
                  onTap: () => Navigator.pop(contextFinestra, scritto),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(contextFinestra),
              child: const Text('Annulla'),
            ),
          ],
        );
      },
    ),
  );
}
