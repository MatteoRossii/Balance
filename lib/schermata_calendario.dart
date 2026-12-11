// ============================================================
// schermata_calendario.dart – sezione "Calendario"
//
// In alto la griglia del mese (frecce per cambiare mese e anno, oggi
// cerchiato, un puntino colorato sui giorni con eventi). Esami = arancio,
// impegni = grigio ardesia.
// ============================================================

import 'package:flutter/material.dart';

import 'archivio.dart'; // salvaEventi
import 'check_in.dart'; // stessoGiorno
import 'evento.dart';
import 'regole.dart'; // giorniTra
import 'schermata_oggi.dart'; // elencoEventi
import 'tema.dart';

const _nomiMesi = [
  'Gennaio',
  'Febbraio',
  'Marzo',
  'Aprile',
  'Maggio',
  'Giugno',
  'Luglio',
  'Agosto',
  'Settembre',
  'Ottobre',
  'Novembre',
  'Dicembre',
];
const _nomiGiorni = [
  'lunedì',
  'martedì',
  'mercoledì',
  'giovedì',
  'venerdì',
  'sabato',
  'domenica',
];
const _lettereGiorni = ['L', 'M', 'M', 'G', 'V', 'S', 'D'];

class SchermataCalendario extends StatefulWidget {
  const SchermataCalendario({super.key});

  @override
  State<SchermataCalendario> createState() => _SchermataCalendarioState();
}

class _SchermataCalendarioState extends State<SchermataCalendario> {
  // Il primo giorno del mese mostrato. `late`: lo scegliamo in initState.
  late DateTime _mese;

  @override
  void initState() {
    super.initState();
    final oggi = DateTime.now();
    _mese = DateTime(oggi.year, oggi.month);
  }

  // passi = -1 mese prima, +1 mese dopo. DateTime sistema da solo l'anno.
  void _spostaMese(int passi) {
    setState(() => _mese = DateTime(_mese.year, _mese.month + passi));
  }

  // La finestra del giorno: elenco degli eventi + "Aggiungi".
  Future<void> _apriGiorno(DateTime giorno) {
    return showDialog(
      context: context,
      builder: (contesto) {
        // StatefulBuilder: la lista si ridisegna dopo aggiungi/modifica.
        return StatefulBuilder(
          builder: (contesto, aggiorna) {
            final eventi = [
              for (final e in elencoEventi)
                if (stessoGiorno(e.data, giorno)) e,
            ];
            return AlertDialog(
              title: Text(
                '${giorno.day} ${_nomiMesi[giorno.month - 1]} ${giorno.year}',
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (eventi.isEmpty) const Text('Nessun evento.'),
                  for (final evento in eventi)
                    InkWell(
                      onTap: () async {
                        // Aspetta che la finestra di modifica si chiuda...
                        await _apriModulo(giorno, esistente: evento);
                        // ...poi ridisegna la lista.
                        aggiorna(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            _punto(
                              evento.tipo == TipoEvento.esame
                                  ? colorePromemoriaTesto
                                  : coloreImpegno,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(evento.nome)),
                            const Icon(Icons.edit, size: 18),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(contesto),
                  child: const Text('Chiudi'),
                ),
                TextButton(
                  onPressed: () async {
                    await _apriModulo(giorno);
                    aggiorna(() {});
                  },
                  child: const Text('Aggiungi'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Finestra per un evento. esistente == null → nuovo; altrimenti si modifica.
  Future<void> _apriModulo(
    DateTime giorno, {
    Evento? esistente,
    TipoEvento tipoIniziale = TipoEvento.impegno,
  }) {
    final chiaveModulo = GlobalKey<FormState>();
    var nome = esistente?.nome ?? '';
    var tipo = esistente?.tipo ?? tipoIniziale;

    return showDialog(
      context: context,
      builder: (contesto) {
        return StatefulBuilder(
          builder: (contesto, aggiorna) {
            return AlertDialog(
              title: Text(
                esistente == null ? 'Nuovo evento' : 'Modifica evento',
              ),
              content: Form(
                key: chiaveModulo,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      initialValue: nome,
                      autofocus: true,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(labelText: 'Nome'),
                      onChanged: (scritto) => nome = scritto,
                      validator: (scritto) {
                        if (scritto == null || scritto.trim().isEmpty) {
                          return 'Inserisci un nome';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    SegmentedButton<TipoEvento>(
                      segments: const [
                        ButtonSegment(
                          value: TipoEvento.esame,
                          label: Text('Esame'),
                        ),
                        ButtonSegment(
                          value: TipoEvento.impegno,
                          label: Text('Impegno'),
                        ),
                      ],
                      selected: {tipo},
                      onSelectionChanged: (scelto) =>
                          aggiorna(() => tipo = scelto.first),
                    ),
                  ],
                ),
              ),
              actions: [
                // "Elimina" solo quando stai modificando (senza conferma,
                // come in "Da fare").
                if (esistente != null)
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                    onPressed: () {
                      setState(() => elencoEventi.remove(esistente));
                      salvaEventi(elencoEventi);
                      Navigator.pop(contesto);
                    },
                    child: const Text('Elimina'),
                  ),
                TextButton(
                  onPressed: () => Navigator.pop(contesto),
                  child: const Text('Annulla'),
                ),
                TextButton(
                  onPressed: () {
                    if (!chiaveModulo.currentState!.validate()) {
                      return;
                    }
                    // I campi di Evento sono final: se modifichi, se ne crea
                    // uno nuovo che prende il posto del vecchio.
                    final nuovo = Evento(
                      nome: nome.trim(),
                      data: giorno,
                      tipo: tipo,
                    );
                    setState(() {
                      if (esistente == null) {
                        elencoEventi.add(nuovo);
                      } else {
                        elencoEventi[elencoEventi.indexOf(esistente)] = nuovo;
                      }
                    });
                    salvaEventi(elencoEventi);
                    Navigator.pop(contesto);
                  },
                  child: const Text('Salva'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Quadratino di colore (solo per la legenda).
  Widget _punto(Color colore) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: colore,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  // Una casella: quadrato con angoli arrotondati. Se il giorno ha un esame o
  // un impegno, l'intero quadrato si colora (due colori se ha entrambi).
  // Oggi = bordo verde. giorno == null = casella vuota.
  Widget _cella(DateTime? giorno) {
    if (giorno == null) {
      return const SizedBox(height: 44);
    }
    final eOggi = stessoGiorno(giorno, DateTime.now());
    final delGiorno = elencoEventi.where((e) => stessoGiorno(e.data, giorno));
    final haEsame = delGiorno.any((e) => e.tipo == TipoEvento.esame);
    final haImpegno = delGiorno.any((e) => e.tipo == TipoEvento.impegno);
    final colorato = haEsame || haImpegno;

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => _apriGiorno(giorno),
      child: Container(
        height: 44,
        margin: const EdgeInsets.all(2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: !colorato
              ? null
              : (haEsame ? colorePromemoriaTesto : coloreImpegno),
          // Entrambi: due metà (esame sopra a sinistra, impegno sotto a destra).
          gradient: haEsame && haImpegno
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorePromemoriaTesto,
                    colorePromemoriaTesto,
                    coloreImpegno,
                    coloreImpegno,
                  ],
                  stops: [0, 0.5, 0.5, 1],
                )
              : null,
          border: eOggi ? Border.all(color: coloreAccento, width: 2) : null,
        ),
        child: Text(
          '${giorno.day}',
          style: TextStyle(
            fontWeight:
                (eOggi || colorato) ? FontWeight.bold : FontWeight.normal,
            color: colorato ? Colors.white : null,
          ),
        ),
      ),
    );
  }

  // Tutte le caselle del mese, a gruppi di 7 (una riga = una settimana).
  Widget _griglia() {
    // La settimana parte da lunedì: weekday 1 = nessuna casella vuota prima.
    final vuoteAllInizio = _mese.weekday - 1;
    // Il giorno 0 del mese dopo = l'ultimo giorno di questo mese.
    final giorniNelMese = DateTime(_mese.year, _mese.month + 1, 0).day;
    final celle = <DateTime?>[
      for (var i = 0; i < vuoteAllInizio; i++) null,
      for (var g = 1; g <= giorniNelMese; g++)
        DateTime(_mese.year, _mese.month, g),
    ];
    // Completa l'ultima riga con caselle vuote.
    while (celle.length % 7 != 0) {
      celle.add(null);
    }
    return Column(
      children: [
        for (var r = 0; r < celle.length; r += 7)
          Row(
            children: [
              for (final giorno in celle.sublist(r, r + 7))
                Expanded(child: _cella(giorno)),
            ],
          ),
      ],
    );
  }

  Widget _legenda(Color colore, String testo, TextTheme testi) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _punto(colore),
        const SizedBox(width: 4),
        Text(
          testo,
          style: testi.bodySmall?.copyWith(color: coloreTestoSecondario),
        ),
      ],
    );
  }

  // "Aggiungi esame": prima scegli il giorno, poi la finestra del nome
  // (già su "Esame").
  Future<void> _aggiungiEsame() async {
    final oggi = DateTime.now();
    final giorno = await showDatePicker(
      context: context,
      initialDate: oggi,
      firstDate: DateTime(oggi.year, oggi.month, oggi.day),
      lastDate: DateTime(oggi.year + 3),
    );
    // null = ha annullato il calendario. mounted = la schermata esiste ancora.
    if (giorno == null || !mounted) return;
    await _apriModulo(giorno, tipoIniziale: TipoEvento.esame);
  }

  Widget _cardProssimiEsami(TextTheme testi) {
    final oggi = DateTime.now();
    // where = tieni solo gli esami da oggi in poi; sort = dal più vicino;
    // take(3) = solo i primi tre.
    final prossimi = elencoEventi
        .where(
            (e) => e.tipo == TipoEvento.esame && giorniTra(oggi, e.data) >= 0)
        .toList()
      ..sort((a, b) => a.data.compareTo(b.data));
    final primi = prossimi.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Prossimi esami',
          style: testi.titleMedium?.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        if (primi.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Nessun esame in programma',
                style: testi.bodyMedium?.copyWith(color: coloreTestoSecondario),
              ),
            ),
          ),
        // Una card per ogni esame.
        for (final e in primi) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Riquadro arancio con il giorno e il mese (come il promemoria).
                  Container(
                    width: 52,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: colorePromemoriaSfondo,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${e.data.day}',
                          style: testi.titleLarge?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: colorePromemoriaTesto,
                          ),
                        ),
                        Text(
                          _nomiMesi[e.data.month - 1]
                              .substring(0, 3)
                              .toUpperCase(),
                          style: testi.bodySmall?.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                            color: colorePromemoriaTesto,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.nome,
                          style: testi.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${_nomiGiorni[e.data.weekday - 1]} ${e.data.day} '
                          '${_nomiMesi[e.data.month - 1].toLowerCase()} '
                          '${e.data.year}',
                          style: testi.bodySmall?.copyWith(
                            color: coloreTestoSecondario,
                          ),
                        ),
                        Text(
                          _tra(giorniTra(oggi, e.data)),
                          style: testi.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorePromemoriaTesto,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (e != primi.last) const SizedBox(height: 12),
        ],
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _aggiungiEsame,
          icon: const Icon(Icons.add),
          label: const Text('Aggiungi esame'),
        ),
      ],
    );
  }

  String _tra(int giorni) {
    if (giorni == 0) return 'oggi';
    if (giorni == 1) return 'domani';
    return 'tra $giorni giorni';
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Calendario',
          style: testi.headlineMedium?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Frecce + nome del mese e anno.
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _spostaMese(-1),
                      icon: const Icon(Icons.chevron_left),
                      tooltip: 'Mese prima',
                    ),
                    Expanded(
                      child: Text(
                        '${_nomiMesi[_mese.month - 1]} ${_mese.year}',
                        textAlign: TextAlign.center,
                        style: testi.titleMedium?.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _spostaMese(1),
                      icon: const Icon(Icons.chevron_right),
                      tooltip: 'Mese dopo',
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Le lettere L M M G V S D.
                Row(
                  children: [
                    for (final lettera in _lettereGiorni)
                      Expanded(
                        child: Center(
                          child: Text(
                            lettera,
                            style: testi.bodySmall?.copyWith(
                              color: coloreTestoSecondario,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                _griglia(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _legenda(colorePromemoriaTesto, 'Esame', testi),
                    const SizedBox(width: 16),
                    _legenda(coloreImpegno, 'Impegno', testi),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _cardProssimiEsami(testi),
      ],
    );
  }
}
