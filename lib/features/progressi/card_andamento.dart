// card_andamento.dart – la card "Andamento carichi" di Progressi: ricerca
// dell'esercizio, record e una barra per settimana della programmazione.

import 'dart:math'; // max

import 'package:flutter/material.dart';

import 'package:balance/comune/dati.dart';
import 'package:balance/comune/date.dart'; // nomiMesi
import 'package:balance/comune/tema.dart';
import 'package:balance/features/oggi/diario.dart'; // formattaKg
import 'regole_diario.dart';

class CardAndamento extends StatefulWidget {
  const CardAndamento({super.key});

  @override
  State<CardAndamento> createState() => _CardAndamentoState();
}

class _CardAndamentoState extends State<CardAndamento> {
  // L'esercizio scelto nel menu (null = non hai ancora scelto).
  String? _scelto;

  // Posizione di scorrimento del grafico (creata quando si conosce la larghezza).
  ScrollController? _scorrimento;

  static const _larghezzaSettimana = 64.0;

  @override
  void dispose() {
    _scorrimento?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Esercizi della scheda e del diario, senza doppioni.
    final nomi = <String>{
      for (final giorno in schedaAttuale.giorni)
        for (final esercizio in giorno.esercizi) esercizio.nome,
      for (final allenamento in elencoDiario)
        for (final esercizio in allenamento.esercizi) esercizio.nome,
    }.toList();

    // Senza esercizi (primo avvio) scelto resta null: la card si vede lo stesso.
    final scelto = nomi.contains(_scelto) ? _scelto : nomi.firstOrNull;

    final barre = scelto == null
        ? <(double, bool)?>[]
        : barreSettimanali(
            andamentoKg(elencoDiario, scelto),
            schedaAttuale.dataInizio,
          );
    final record =
        scelto == null ? null : recordEsercizio(elencoDiario, scelto);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Andamento',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (scelto != null) ...[
              const SizedBox(height: 12),
              _menu(nomi, scelto),
            ],
            if (record != null) ...[
              const SizedBox(height: 12),
              _riquadroRecord(record),
            ],
            if (barre.isEmpty) ...[
              const SizedBox(height: 20),
              _invito(scelto == null),
            ],
            const SizedBox(height: 20),
            _grafico(barre),
            if (barre.isNotEmpty) ...[
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                children: [
                  _legenda(context.colori.accento, 'Allenamento'),
                  _legenda(context.colori.impegno, 'Scarico'),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Il riquadro verde chiaro con l'esercizio scelto: toccandolo si cerca.
  Widget _menu(List<String> nomi, String scelto) {
    return Material(
      color: context.colori.verdeChiaro,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _cercaEsercizio(nomi),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(child: Text(scelto, overflow: TextOverflow.ellipsis)),
              Icon(
                Icons.search,
                color: context.colori.accentoScuro,
                semanticLabel: 'Cerca esercizio',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Finestra con la casella di ricerca e sotto gli esercizi che combaciano.
  Future<void> _cercaEsercizio(List<String> nomi) async {
    var testo = '';
    final nome = await showDialog<String>(
      context: context,
      builder: (contextFinestra) => StatefulBuilder(
        builder: (contextFinestra, aggiornaFinestra) {
          final trovati = cercaNomi(nomi, testo);
          return AlertDialog(
            scrollable: true,
            title: const Text('Scegli esercizio'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Cerca'),
                  onChanged: (valore) => aggiornaFinestra(() => testo = valore),
                ),
                for (final nome in trovati)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(nome),
                    onTap: () => Navigator.pop(contextFinestra, nome),
                  ),
                if (trovati.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Text('Nessun esercizio trovato'),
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
    if (nome != null && mounted) setState(() => _scelto = nome);
  }

  // Coppa a sinistra, peso in grande e data sotto.
  Widget _riquadroRecord((double, int, DateTime) record) {
    final colore = context.colori.promemoriaTesto;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colori.promemoriaSfondo,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.emoji_events, color: colore, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${formattaKg(record.$1)} kg × ${record.$2}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: colore,
                  ),
                ),
                Text(
                  'Record · ${_giorno(record.$3)}',
                  style: TextStyle(fontSize: 13, color: colore),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Quando non ci sono ancora dati: icona e una frase su cosa fare.
  Widget _invito(bool senzaEsercizi) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: context.colori.verdeChiaro,
          child: Icon(Icons.bar_chart, color: context.colori.accento, size: 30),
        ),
        const SizedBox(height: 12),
        Text(
          senzaEsercizi
              ? 'Aggiungi i tuoi esercizi nella sezione Scheda.'
              : 'Salva un allenamento da Oggi per vedere i tuoi carichi.',
          textAlign: TextAlign.center,
          style: TextStyle(color: context.colori.testoSecondario),
        ),
      ],
    );
  }

  // Barre affiancate, larghezza fissa: con tante settimane si scorre di lato.
  Widget _grafico(List<(double, bool)?> barre) {
    var massimo = 0.0;
    for (final barra in barre) {
      if (barra != null && barra.$1 > massimo) massimo = barra.$1;
    }
    // Tutte le settimane della programmazione, anche quelle da fare.
    final totale = max(barre.length, schedaAttuale.durataSettimane);
    final corrente = schedaAttuale.settimanaCorrente.clamp(1, totale);

    return LayoutBuilder(
      builder: (context, spazio) {
        // Si apre con la settimana di oggi visibile sul bordo destro.
        _scorrimento ??= ScrollController(
          initialScrollOffset:
              max(0.0, corrente * _larghezzaSettimana - spazio.maxWidth),
        );
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _scorrimento,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < totale; i++)
                _colonna(
                  i,
                  i < barre.length ? barre[i] : null,
                  massimo,
                  // Senza nessun dato: barrette in tutte le settimane.
                  daFare: barre.isEmpty || i + 1 >= corrente,
                  oggi: i + 1 == corrente,
                ),
            ],
          ),
        );
      },
    );
  }

  // Una settimana: kg sopra, barra, "S1" sotto. Se è ancora da fare e non
  // ha dati, al posto della barra c'è una barretta grigia.
  Widget _colonna(
    int i,
    (double, bool)? barra,
    double massimo, {
    required bool daFare,
    required bool oggi,
  }) {
    const altezzaMassima = 160.0;
    return SizedBox(
      width: _larghezzaSettimana,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (barra != null) ...[
            Text(
              formattaKg(barra.$1),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Container(
              width: 44,
              // Proporzionale ai kg; almeno 8 per vedere anche 0 kg.
              height: massimo == 0
                  ? 8
                  : (barra.$1 / massimo * altezzaMassima)
                      .clamp(8, altezzaMassima),
              decoration: BoxDecoration(
                color:
                    barra.$2 ? context.colori.impegno : context.colori.accento,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ] else if (daFare)
            Container(
              width: 44,
              height: 8,
              decoration: BoxDecoration(
                color: context.colori.bordo,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          const SizedBox(height: 8),
          // La settimana di oggi è evidenziata.
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: oggi ? context.colori.verdeChiaro : null,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'S${i + 1}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: oggi ? FontWeight.bold : FontWeight.normal,
                color: oggi
                    ? context.colori.accentoScuro
                    : context.colori.testoSecondario,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // "12 novembre", con l'anno solo se non è quello in corso.
  String _giorno(DateTime data) {
    final anno = data.year == DateTime.now().year ? '' : ' ${data.year}';
    return '${data.day} ${nomiMesi[data.month - 1]}$anno';
  }

  Widget _legenda(Color colore, String testo) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: colore, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(testo, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
