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
