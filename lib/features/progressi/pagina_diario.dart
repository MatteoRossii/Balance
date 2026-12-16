import 'package:flutter/material.dart';

import 'package:balance/comune/dati.dart';
import 'package:balance/comune/date.dart';
import 'package:balance/comune/spazio_sicuro.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'regole_diario.dart';

class PaginaDiario extends StatelessWidget {
  const PaginaDiario({super.key});

  // La seconda riga della card: cosa hai fatto quel giorno.
  String _descrizione(Object seduta) {
    if (seduta is AllenamentoFatto) {
      return 'Palestra · giorno ${seduta.nomeGiorno}';
    }
    final altra = seduta as SedutaFatta;
    return '${Sport.daId(altra.sport).nome} · ${altra.riassunto}';
  }

// Toccando una card: cosa hai fatto quel giorno.
  void _apriDettaglio(BuildContext context, DateTime data, Object seduta) {
    showDialog(
      context: context,
      builder: (contextFinestra) => AlertDialog(
        title: Text(conMaiuscola(dataEstesa(data))),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_descrizione(seduta)),
            if (seduta is AllenamentoFatto)
              for (final esercizio in seduta.esercizi) ...[
                const SizedBox(height: 12),
                Text(
                  esercizio.nome,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(esercizio.riassunto),
                if (esercizio.note.isNotEmpty)
                  Text(
                    esercizio.note,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
              ],
            if (seduta is SedutaFatta && seduta.note.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(seduta.note),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextFinestra),
            child: const Text('Chiudi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final settimane = sedutePerSettimana(elencoDiario, elencoSedute);

    return Scaffold(
      appBar: AppBar(title: const Text('Diario')),
      body: settimane.isEmpty
          ? const Center(child: Text('Nessuna seduta registrata'))
          : ListView(
              padding:
                  EdgeInsets.fromLTRB(16, 16, 16, 16 + spazioSicuroInBasso()),
              children: [
                for (final settimana in settimane.entries) ...[
                  Text(
                    'Settimana del ${settimana.key.day} '
                    '${nomiMesi[settimana.key.month - 1]}',
                    style: testi.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final voce in settimana.value)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          title: Text(conMaiuscola(dataEstesa(voce.$1))),
                          subtitle: Text(_descrizione(voce.$2)),
                          onTap: () =>
                              _apriDettaglio(context, voce.$1, voce.$2),
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
    );
  }
}
