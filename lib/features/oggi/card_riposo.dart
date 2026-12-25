// ============================================================
// card_riposo.dart – le card di Oggi per riposo e corsa, e "Cambia"
// (le regole stanno in regole.dart)
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/comune/archivio.dart';
import 'diario.dart';
import 'regole.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'stile_allenamento.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/comune/dati.dart';

const _giorni = [
  'Lunedì',
  'Martedì',
  'Mercoledì',
  'Giovedì',
  'Venerdì',
  'Sabato',
  'Domenica',
];

DateTime _oggi() {
  final adesso = DateTime.now();
  return DateTime(adesso.year, adesso.month, adesso.day);
}

void _salva(Scheda nuova, VoidCallback onCambiato) {
  schedaAttuale = nuova;
  salvaScheda(schedaAttuale);
  onCambiato();
}

// La forma comune: testata, testo e pulsanti in basso a destra.
Widget _card({
  required IconData icona,
  required String titolo,
  required String sottotitolo,
  required List<Widget> contenuto,
  required List<Widget> pulsanti,
}) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TestataCard(
            icona: icona,
            titolo: titolo,
            sottotitolo: sottotitolo,
          ),
          ...contenuto,
          SizedBox(
            width: double.infinity,
            child: Wrap(alignment: WrapAlignment.end, children: pulsanti),
          ),
        ],
      ),
    ),
  );
}

class CardRiposo extends StatelessWidget {
  const CardRiposo({super.key, required this.onCambiato});

  final VoidCallback onCambiato;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final oggi = _oggi();
    // Se hai scelto tu il riposo non c'è niente da proporre.
    final saltata = cambioDi(schedaAttuale, oggi) != null
        ? null
        : sedutaSaltata(
            schedaAttuale,
            {
              for (final sport in schedaAttuale.sport)
                sport: sport == Sport.palestra
                    ? [for (final a in elencoDiario) a.data]
                    : [
                        for (final c in elencoSedute)
                          if (c.sport == sport.id) c.data,
                      ],
            },
            oggi,
          );
    final giorno = giornoDiOggi(schedaAttuale, elencoDiario);
    final domani = schedaAttuale.settimana[oggi.weekday % 7 + 1];

    String? messaggio;
    if (saltata != null) {
      final (data, sport) = saltata;
      final cosa = sport == Sport.palestra
          ? '${giorno.nome} · ${giorno.tipo}'
          : sport.nome;
      messaggio = '${_giorni[data.weekday - 1]} non risulta registrato: $cosa. '
          'Vuoi recuperare oggi?';
    }

    return _card(
      icona: Icons.bedtime_outlined,
      titolo: 'Oggi riposo',
      sottotitolo:
          saltata == null ? 'Giornata di recupero' : 'Seduta da recuperare',
      contenuto: [
        if (messaggio != null) ...[
          const SizedBox(height: 16),
          Text(messaggio, style: testi.bodyMedium),
        ],
        if (domani != null) ...[
          const SizedBox(height: 12),
          Text(
            'Domani: ${domani.sport.nome}'
            '${domani.facoltativo ? ' (facoltativa)' : ''}.',
            style: testi.bodyMedium
                ?.copyWith(color: context.colori.testoSecondario),
          ),
        ],
        const SizedBox(height: 8),
      ],
      pulsanti: [
        if (saltata != null) ...[
          TextButton(
            onPressed: () => _salva(
              schedaAttuale.conRecuperoRifiutato(saltata.$1),
              onCambiato,
            ),
            child: const Text('No, riposo'),
          ),
          TextButton(
            onPressed: () => _salva(
              schedaAttuale.conCambio(
                oggi,
                saltata.$2 == Sport.palestra
                    ? 'palestra:${giorno.nome}'
                    : saltata.$2.id,
              ),
              onCambiato,
            ),
            child: const Text('Sì, recupera'),
          ),
        ],
      ],
    );
  }
}

// Corsa o un altro sport: un pulsante per registrare la seduta.
class CardSport extends StatelessWidget {
  const CardSport({super.key, required this.sport, required this.onCambiato});

  final Sport sport;
  final VoidCallback onCambiato;

  void _registra(BuildContext context) {
    final corsa = sport == Sport.corsa;
    final km = TextEditingController();
    final minuti = TextEditingController();
    final fatica = TextEditingController();
    final note = TextEditingController();
    String? errore;

    showDialog(
      context: context,
      builder: (contextFinestra) => StatefulBuilder(
        builder: (contextFinestra, aggiorna) => AlertDialog(
          scrollable: true,
          title: Text('Registra ${sport.nome}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: km,
                decoration: InputDecoration(
                  labelText: corsa ? 'Chilometri' : 'Distanza in km (facolt.)',
                ),
              ),
              TextField(
                controller: minuti,
                decoration: const InputDecoration(labelText: 'Minuti'),
              ),
              if (!corsa)
                TextField(
                  controller: fatica,
                  decoration:
                      const InputDecoration(labelText: 'Fatica (da 1 a 10)'),
                ),
              TextField(
                controller: note,
                decoration:
                    const InputDecoration(labelText: 'Note (facoltative)'),
              ),
              if (errore != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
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
                // leggiKg accetta la virgola. Fuori dalla corsa la distanza
                // si può lasciare vuota (= 0).
                final distanza =
                    !corsa && km.text.trim().isEmpty ? 0.0 : leggiKg(km.text);
                final durata = int.tryParse(minuti.text.trim()) ?? 0;
                final voto = corsa ? 0 : int.tryParse(fatica.text.trim()) ?? 0;
                final valido = durata > 0 &&
                    distanza != null &&
                    (corsa ? distanza > 0 : voto >= 1 && voto <= 10);
                if (!valido) {
                  aggiorna(() {
                    errore = corsa
                        ? 'Inserisci chilometri e minuti validi.'
                        : 'Controlla i dati: minuti, fatica da 1 a 10 e distanza '
                            'come numero.';
                  });
                  return;
                }
                elencoSedute.add(
                  SedutaFatta(
                    data: _oggi(),
                    sport: sport.id,
                    km: distanza,
                    minuti: durata,
                    fatica: voto,
                    note: note.text.trim(),
                  ),
                );
                salvaSedute(elencoSedute);
                Navigator.pop(contextFinestra);
                onCambiato();
              },
              child: const Text('Salva'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final facoltativa = cambioDi(schedaAttuale, _oggi()) == null &&
        (schedaAttuale.settimana[_oggi().weekday]?.facoltativo ?? false);
    return _card(
      icona: sport == Sport.corsa ? Icons.directions_run : Icons.sports,
      titolo: '${sport.nome} di oggi',
      sottotitolo: facoltativa ? 'Facoltativa' : 'In programma',
      contenuto: [
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => _registra(context),
          child: const Text('Registra seduta'),
        ),
      ],
      pulsanti: [
        if (facoltativa)
          TextButton(
            onPressed: () => _salva(
              schedaAttuale.conCambio(_oggi(), 'riposo'),
              onCambiato,
            ),
            child: const Text('Oggi riposo'),
          ),
      ],
    );
  }
}

class CardSportFatto extends StatelessWidget {
  const CardSportFatto({super.key, required this.seduta});

  final SedutaFatta seduta;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: TestataCard(
          icona: Icons.check,
          titolo: '${Sport.daId(seduta.sport).nome} di oggi completata',
          sottotitolo: seduta.riassunto,
        ),
      ),
    );
  }
}

// "Cambia attività": un giorno della scheda, la corsa o il riposo, solo
// per oggi.
class PulsanteCambia extends StatelessWidget {
  const PulsanteCambia({super.key, required this.onCambiato});

  final VoidCallback onCambiato;

  void _apri(BuildContext context) {
    final oggi = _oggi();
    final prossimo = giornoDiOggi(schedaAttuale, elencoDiario);
    final giorni = schedaAttuale.sport.contains(Sport.palestra)
        ? schedaAttuale.giorni
        : <GiornoAllenamento>[];

    showDialog(
      context: context,
      builder: (contextFinestra) {
        Widget voce(String testo, String? scelta, [String? sotto]) {
          return ListTile(
            title: Text(testo),
            subtitle: sotto == null ? null : Text(sotto),
            onTap: () {
              Navigator.pop(contextFinestra);
              _salva(schedaAttuale.conCambio(oggi, scelta), onCambiato);
            },
          );
        }

        return SimpleDialog(
          title: const Text('Cosa fai oggi?'),
          children: [
            for (var i = 0; i < giorni.length; i++)
              voce(
                '${giorni[i].nome} · ${giorni[i].tipo}',
                'palestra:${giorni[i].nome}',
                // La conseguenza della scelta sul giro A → B → C.
                '${giorni[i].nome == prossimo.nome ? 'In programma. ' : ''}'
                    'Poi: ${giorni[(i + 1) % giorni.length].nome}',
              ),
            for (final sport in schedaAttuale.sport)
              if (sport != Sport.palestra) voce(sport.nome, sport.id),
            voce('Riposo', 'riposo'),
            if (cambioDi(schedaAttuale, oggi) != null)
              voce('Segui la settimana', null),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => _apri(context),
      child: const Text('Cambia attività'),
    );
  }
}
