// pagina_diario.dart – il diario: scegli lo sport. La palestra è divisa per
// settimane della programmazione, gli altri sport per settimane di calendario.

import 'package:flutter/material.dart';

import 'package:balance/comune/dati.dart';
import 'package:balance/comune/date.dart';
import 'package:balance/comune/spazio_sicuro.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'regole_diario.dart';

TextStyle _grigio(BuildContext context) =>
    TextStyle(color: context.colori.testoSecondario);

EdgeInsets _margine() =>
    EdgeInsets.fromLTRB(16, 16, 16, 16 + spazioSicuroInBasso());

class PaginaDiario extends StatefulWidget {
  const PaginaDiario({super.key});

  @override
  State<PaginaDiario> createState() => _PaginaDiarioState();
}

class _PaginaDiarioState extends State<PaginaDiario> {
  Sport? _scelto;

  @override
  Widget build(BuildContext context) {
    // Gli sport che pratichi, più quelli che hanno già sedute salvate.
    final sport = <Sport>{
      ...schedaAttuale.sport,
      if (elencoDiario.isNotEmpty) Sport.palestra,
      for (final seduta in elencoSedute) Sport.daId(seduta.sport),
    };
    final scelto = sport.contains(_scelto) ? _scelto : sport.firstOrNull;

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: _margine(),
        children: [
          Text(
            'Diario',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          if (sport.isNotEmpty)
            SegmentedButton<Sport>(
              showSelectedIcon: false,
              segments: [
                for (final s in sport)
                  ButtonSegment(
                    value: s,
                    label: Text(s.nome, overflow: TextOverflow.ellipsis),
                  ),
              ],
              selected: {scelto!},
              onSelectionChanged: (s) => setState(() => _scelto = s.first),
            ),
          const SizedBox(height: 16),
          if (scelto == Sport.palestra)
            ..._palestra(context)
          else
            ..._settimane(context, scelto),
        ],
      ),
    );
  }

  // Una card per programmazione: quella attuale aperta, le terminate chiuse.
  List<Widget> _palestra(BuildContext context) {
    if (elencoDiario.isEmpty) return [_vuoto()];
    final tutte = programmazioni(elencoDiario, schedaAttuale, DateTime.now());

    return [
      for (var i = 0; i < tutte.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              initiallyExpanded: i == 0,
              shape: const Border(),
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              title: Text(
                i == 0 ? 'In corso' : _periodo(tutte[i]),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                i == 0 ? _periodo(tutte[i]) : '${tutte[i].durata} settimane',
                style: _grigio(context),
              ),
              children: [
                for (final voce in tutte[i].settimane.entries)
                  _riga(context, voce.key, voce.value, attuale: i == 0),
              ],
            ),
          ),
        ),
    ];
  }

  // "16 nov – 10 gen".
  String _periodo(Programmazione p) {
    String giorno(DateTime d) =>
        '${d.day} ${nomiMesi[d.month - 1].substring(0, 3)}';
    final fine = DateTime(
      p.inizio.year,
      p.inizio.month,
      p.inizio.day + p.durata * 7 - 1,
    );
    return '${giorno(p.inizio)} – ${giorno(fine)}';
  }

  // Una settimana: "S3" e un cerchio per ogni allenamento.
  Widget _riga(
    BuildContext context,
    int settimana,
    List<AllenamentoFatto> sedute, {
    required bool attuale,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          SizedBox(
              width: 40, child: Text('S$settimana', style: _grigio(context))),
          Expanded(
            child: sedute.isEmpty
                ? Padding(
                    padding: EdgeInsets.only(left: 18),
                    child: Text('–',
                        style: TextStyle(color: context.colori.bordo)),
                  )
                : Wrap(
                    children: [
                      for (final a in sedute) _cerchio(context, a, attuale),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  // Dentro il cerchio la sigla del giorno: "A", "Giorno B" → "B", altrimenti
  // l'iniziale. Grigio = scarico. L'area toccabile è 48×48.
  Widget _cerchio(BuildContext context, AllenamentoFatto a, bool attuale) {
    final ultima = a.nomeGiorno.trim().split(' ').last;
    final sigla = ultima.length <= 2
        ? ultima
        : a.nomeGiorno.trim().characters.first.toUpperCase();
    return IconButton(
      tooltip: '${a.nomeGiorno} · ${dataEstesa(a.data)}'
          '${a.diScarico ? ' · scarico' : ''}',
      onPressed: () => _apri(context, a, attuale),
      icon: CircleAvatar(
        radius: 18,
        backgroundColor: a.diScarico
            ? context.colori.impegnoSfondo
            : context.colori.verdeChiaro,
        foregroundColor:
            a.diScarico ? context.colori.impegno : context.colori.accentoScuro,
        child: Text(
          sigla,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // Corsa e altri sport: una card per settimana, una riga per seduta.
  List<Widget> _settimane(BuildContext context, Sport? sport) {
    final sedute = [
      for (final s in elencoSedute)
        if (s.sport == sport?.id) s,
    ];
    if (sedute.isEmpty) return [_vuoto()];
    return [
      for (final settimana in sedutePerSettimana([], sedute).entries) ...[
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            '${settimana.key.day} ${nomiMesi[settimana.key.month - 1]}',
            style: _grigio(context),
          ),
        ),
        Card(
          child: Column(
            children: [
              for (final voce in settimana.value)
                _seduta(voce.$1, voce.$2 as SedutaFatta),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    ];
  }

  Widget _seduta(DateTime data, SedutaFatta seduta) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      title: Text(
        seduta.riassunto,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        [
          conMaiuscola(dataEstesa(data)),
          if (seduta.note.isNotEmpty) seduta.note,
        ].join('\n'),
        style: _grigio(context),
      ),
    );
  }

  Widget _vuoto() => const Padding(
        padding: EdgeInsets.only(top: 32),
        child: Center(child: Text('Nessuna seduta registrata')),
      );

  // Il tipo del giorno ("Petto...") si legge dalla scheda di adesso: per le
  // programmazioni terminate potrebbe essere sbagliato, quindi solo il nome.
  void _apri(BuildContext context, AllenamentoFatto a, bool attuale) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => _PaginaAllenamento(
          a,
          attuale ? _giorno(a.nomeGiorno) : a.nomeGiorno,
        ),
      ),
    );
  }
}

// "A · Petto e tricipiti", se il giorno è ancora nella scheda.
String _giorno(String nome) {
  for (final g in schedaAttuale.giorni) {
    if (g.nome == nome) return '$nome · ${g.tipo}';
  }
  return nome;
}

// Il dettaglio di un allenamento: un riquadro per esercizio.
class _PaginaAllenamento extends StatelessWidget {
  const _PaginaAllenamento(this.allenamento, this.titolo);

  final AllenamentoFatto allenamento;
  final String titolo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(conMaiuscola(dataEstesa(allenamento.data))),
      ),
      body: ListView(
        padding: _margine(),
        children: [
          Text(
            '$titolo${allenamento.diScarico ? ' · scarico' : ''}',
            style: _grigio(context),
          ),
          for (final esercizio in allenamento.esercizi)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        esercizio.nome,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (esercizio.alPostoDi.isNotEmpty)
                        Text('Al posto di ${esercizio.alPostoDi}',
                            style: _grigio(context)),
                      for (final blocco in esercizio.blocchi)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            children: [
                              Text('${formattaKg(blocco.carico)} kg'),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  blocco.ripetizioniFatte.join(' · '),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (esercizio.note.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            esercizio.note,
                            style: _grigio(context)
                                .copyWith(fontStyle: FontStyle.italic),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
