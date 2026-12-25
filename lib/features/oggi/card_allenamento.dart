// ============================================================
// card_allenamento.dart – la card "Allenamento di oggi" (e la sua versione
// "già fatto"), usata dalla sezione Oggi
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/comune/tema.dart';
import 'package:balance/comune/archivio.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'stile_allenamento.dart'; // GiornoAllenamento
import 'diario.dart';
import 'regole.dart';
import 'scelta_sostituto.dart';
import 'package:balance/comune/dati.dart';

// Card "Allenamento di oggi": il giorno da fare, con esercizi e carichi
// attuali presi dalla scheda. Tocchi un esercizio quando l'hai finito e
// segni kg e ripetizioni; alla fine "Salva allenamento".
class CardAllenamento extends StatelessWidget {
  const CardAllenamento({
    super.key,
    required this.giorno,
    required this.bozza,
    required this.consiglio,
    required this.originale,
    required this.alleggeriti,
    required this.scaricoTotale,
    required this.onCambiato,
  });

  // Il giorno vero della scheda (`giorno` può essere la copia alleggerita).
  final GiornoAllenamento originale;
  // Esercizi in scarico: niente aumenti e i kg della scheda non si toccano.
  final Set<String> alleggeriti;
  final bool scaricoTotale;

  final GiornoAllenamento giorno;
  // Gli esercizi già segnati oggi (null = ancora nessuno).
  final BozzaAllenamento? bozza;
  // Il consiglio di oggi (regole.dart), o null se non ce n'è.
  final String? consiglio;
  // Da chiamare quando bozza o diario cambiano (la dà la schermata Oggi).
  final VoidCallback onCambiato;

  // Finestra per UN esercizio: kg e ripetizioni di ogni blocco, già
  // compilati (con quelli di prima se lo stai correggendo, altrimenti col
  // piano). "Fatto" lo aggiunge alla bozza e la salva sul telefono.
  // `sostituto` = nome dell'esercizio fatto al posto di quello della scheda.
  void _apriEsercizio(
    BuildContext context,
    Esercizio esercizio,
    EsercizioFatto? precedente, [
    String? sostituto,
  ]) {
    final nome = sostituto ?? esercizio.nome;
    final ultima = ultimaVolta(elencoDiario, nome);
    // Se la scheda è cambiata nel frattempo (blocchi diversi) la vecchia
    // risposta non combacia più: si riparte dal piano.
    final usaPrecedente = precedente != null &&
        precedente.nome == nome &&
        precedente.blocchi.length == esercizio.blocchi.length;
    // I kg della scheda non valgono per il sostituto: si parte dalla sua
    // ultima volta, o dal campo vuoto se non l'hai mai fatto.
    String kgIniziali(int j) {
      if (usaPrecedente) return formattaKg(precedente.blocchi[j].carico);
      if (sostituto == null) return formattaKg(esercizio.blocchi[j].carico);
      if (ultima?.blocchi.length != esercizio.blocchi.length) return '';
      return formattaKg(ultima!.blocchi[j].carico);
    }

    // Un "telecomando" per ogni campo, uno per blocco.
    final controllerKg = [
      for (var j = 0; j < esercizio.blocchi.length; j++)
        TextEditingController(text: kgIniziali(j)),
    ];
    final controllerRip = [
      for (var j = 0; j < esercizio.blocchi.length; j++)
        TextEditingController(
          text: usaPrecedente
              ? precedente.blocchi[j].ripetizioniFatte.join('-')
              // Piano ripetuto per ogni serie: 3 × 6 → "6-6-6".
              : List.filled(
                  esercizio.blocchi[j].serie,
                  esercizio.blocchi[j].ripetizioni,
                ).join('-'),
        ),
    ];
    final controllerNote = TextEditingController(text: precedente?.note ?? '');
    final inScarico = alleggeriti.contains(esercizio.nome);
    // Per il sostituto il confronto con i kg della scheda non ha senso.
    final daProvare = inScarico
        ? null
        : kgDaProvare(
            ultima,
            sostituto == null ? esercizio : conKgAZero(esercizio),
          );
    // La casella parte spenta (accesa solo se stai correggendo un
    // esercizio in cui l'avevi già spuntata).
    var aumenta = usaPrecedente && precedente.aumenta;
    // Messaggio di errore mostrato nella finestra (null = nessun errore).
    String? errore;

    showDialog(
      context: context,
      // StatefulBuilder: la finestra si può ridisegnare da sola
      // (serve per far comparire il messaggio di errore).
      builder: (contextFinestra) => StatefulBuilder(
        builder: (contextFinestra, aggiornaFinestra) => AlertDialog(
          // Niente `alignment`: la finestra resta centrata nello schermo.
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          scrollable: true,
          title: Text(nome),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (sostituto != null)
                Text(
                  'Al posto di ${esercizio.nome}',
                  style: TextStyle(color: context.colori.testoSecondario),
                ),
              TextButton.icon(
                icon: const Icon(Icons.swap_horiz),
                label: Text(
                  sostituto == null
                      ? 'Macchina occupata? Sostituisci'
                      : 'Cambia sostituto',
                ),
                onPressed: () async {
                  final scelto = await scegliSostituto(
                    contextFinestra,
                    esercizio,
                    giorno.esercizi.map((e) => e.nome),
                  );
                  if (scelto == null || !contextFinestra.mounted) return;
                  Navigator.pop(contextFinestra);
                  if (!context.mounted) return;
                  _apriEsercizio(context, esercizio, precedente, scelto);
                },
              ),
              if (sostituto != null)
                TextButton(
                  onPressed: () {
                    Navigator.pop(contextFinestra);
                    _apriEsercizio(context, esercizio, precedente);
                  },
                  child: Text('Torna a ${esercizio.nome}'),
                ),
              if (sostituto == null && esercizio.note.isNotEmpty)
                Text(
                  esercizio.note,
                  style: TextStyle(
                    color: context.colori.testoSecondario,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              if (ultima != null)
                Text(
                  'Ultima volta: ${ultima.riassunto}',
                  style: TextStyle(color: context.colori.testoSecondario),
                ),
              if (daProvare != null)
                Text(
                  '↑ Aumento di carico suggerito: '
                  '${daProvare.map((kg) => '${formattaKg(kg)} kg').join('  +  ')}',
                  style: TextStyle(
                    color: context.colori.accentoScuro,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              // j = posizione del blocco.
              for (var j = 0; j < esercizio.blocchi.length; j++) ...[
                const SizedBox(height: 12),
                Text(
                  // Con più blocchi: "Blocco 2 · 1 × 12"; con uno solo: "3 × 6".
                  esercizio.blocchi.length > 1
                      ? 'Blocco ${j + 1} · ${esercizio.blocchi[j].serie} × ${esercizio.blocchi[j].ripetizioni}'
                      : '${esercizio.blocchi[j].serie} × ${esercizio.blocchi[j].ripetizioni}',
                  style: TextStyle(
                    color: context.colori.testo,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controllerKg[j],
                        decoration: const InputDecoration(labelText: 'Kg'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: controllerRip[j],
                        decoration: const InputDecoration(
                          labelText: 'Ripetizioni',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              TextField(
                controller: controllerNote,
                textCapitalization: TextCapitalization.sentences,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Note di oggi (facoltative)',
                ),
              ),
              const SizedBox(height: 8),
              if (!inScarico)
                CheckboxListTile(
                  value: aumenta,
                  onChanged: (valore) =>
                      aggiornaFinestra(() => aumenta = valore ?? false),
                  title: const Text('Aumenta il carico la prossima volta'),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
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
                // 1) Leggiamo e controlliamo i campi di ogni blocco.
                final blocchiFatti = <BloccoFatto>[];
                for (var j = 0; j < esercizio.blocchi.length; j++) {
                  final blocco = esercizio.blocchi[j];
                  final kg = leggiKg(controllerKg[j].text);
                  final rip = leggiRipetizioni(
                    controllerRip[j].text,
                    blocco.serie,
                  );
                  if (kg == null || rip == null) {
                    final esempio = List.filled(
                      blocco.serie,
                      blocco.ripetizioni,
                    ).join('-');
                    aggiornaFinestra(() {
                      errore =
                          'Dati non validi. Inserisci i kg come numero e ${blocco.serie} '
                          'valori di ripetizioni separati da "-" (es. $esempio).';
                    });
                    return; // ci fermiamo: niente viene segnato
                  }
                  blocchiFatti.add(
                    BloccoFatto(
                      carico: kg,
                      ripetizioniPreviste: blocco.ripetizioni,
                      ripetizioniFatte: rip,
                    ),
                  );
                }

                // 2) Aggiungiamo l'esercizio alla bozza (o ne creiamo una
                // nuova per oggi) e la salviamo subito sul telefono.
                final adesso = DateTime.now();
                final base = bozza ??
                    BozzaAllenamento(
                      data: DateTime(adesso.year, adesso.month, adesso.day),
                      nomeGiorno: giorno.nome,
                      fatti: const [],
                    );
                bozzaOggi = base.conEsercizio(
                  EsercizioFatto(
                    nome: nome,
                    alPostoDi: sostituto == null ? '' : esercizio.nome,
                    blocchi: blocchiFatti,
                    aumenta: aumenta,
                    diScarico: inScarico,
                    note: controllerNote.text.trim(),
                  ),
                );
                salvaBozza(bozzaOggi!);

                Navigator.pop(contextFinestra);
                onCambiato();
              },
              child: const Text('Fatto'),
            ),
          ],
        ),
      ),
    );
  }

  // Tocchi la spunta verde: l'esercizio torna "da fare". Si toglie dalla
  // bozza (che si risalva); se era l'ultimo, la bozza sparisce.
  void _annulla(BuildContext context, EsercizioFatto fatto) {
    final restanti = [
      for (final f in bozza!.fatti)
        if (f.posto != fatto.posto) f,
    ];
    if (restanti.isEmpty) {
      bozzaOggi = null;
      cancellaBozza();
    } else {
      bozzaOggi = bozza!.copyWith(fatti: restanti);
      salvaBozza(bozzaOggi!);
    }
    onCambiato();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Esercizio segnato di nuovo da fare')),
    );
  }

  // "Salva allenamento": la bozza diventa una riga nel diario, i kg della
  // scheda salgono (solo se sono saliti) e la bozza si cancella.
  void _salvaAllenamento(BuildContext context, BozzaAllenamento daSalvare) {
    // Lo prendiamo ORA: dopo il salvataggio questa card sparisce e il
    // suo context non sarebbe più valido per mostrare il messaggio.
    final messaggi = ScaffoldMessenger.of(context);

    // Gli esercizi segnati, nell'ordine della scheda.
    final fatti = [
      for (final esercizio in giorno.esercizi)
        for (final fatto in daSalvare.fatti)
          if (fatto.posto == esercizio.nome) fatto,
    ];

    // 1) Una riga nel diario.
    final adesso = DateTime.now();
    elencoDiario.add(
      AllenamentoFatto(
        data: DateTime(adesso.year, adesso.month, adesso.day),
        nomeGiorno: giorno.nome,
        esercizi: fatti,
        diScarico: scaricoTotale,
      ),
    );
    salvaDiario(elencoDiario);

    // 2) Kg della scheda: ogni blocco si aggiorna SOLO se i kg sono saliti.
    // Serie e ripetizioni del piano non cambiano. Gli esercizi non segnati
    // restano come sono.
    for (var i = 0; i < originale.esercizi.length; i++) {
      final vecchio = originale.esercizi[i];
      if (alleggeriti.contains(vecchio.nome)) {
        continue;
      }
      EsercizioFatto? fatto;
      for (final candidato in fatti) {
        if (candidato.nome == vecchio.nome) {
          fatto = candidato;
        }
      }
      originale.esercizi[i] = conKgSaliti(vecchio, fatto);
    }
    salvaScheda(schedaAttuale);

    // 3) La bozza ha finito il suo lavoro.
    bozzaOggi = null;
    cancellaBozza();

    onCambiato();
    messaggi.showSnackBar(
      const SnackBar(content: Text('Allenamento salvato')),
    );
  }

  // Premuto "Salva allenamento": se mancano degli esercizi chiediamo
  // conferma, poi salviamo comunque quelli segnati.
  void _chiediESalva(
    BuildContext context,
    BozzaAllenamento daSalvare,
    List<String> mancanti,
  ) {
    if (mancanti.isEmpty) {
      _salvaAllenamento(context, daSalvare);
      return;
    }
    showDialog(
      context: context,
      builder: (contextFinestra) => AlertDialog(
        title: const Text('Esercizi non registrati'),
        content: Text(
          'Non risultano registrati: ${mancanti.join(', ')}.\n'
          'Salvando, questi esercizi non saranno inclusi nel diario.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextFinestra),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(contextFinestra);
              _salvaAllenamento(context, daSalvare);
            },
            child: const Text('Salva comunque'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;
    final segnati = bozza?.fatti ?? const <EsercizioFatto>[];

    // L'esercizio già segnato oggi con questo nome (o null).
    EsercizioFatto? fattoDi(Esercizio esercizio) {
      for (final fatto in segnati) {
        if (fatto.posto == esercizio.nome) {
          return fatto;
        }
      }
      return null;
    }

    // Gli esercizi del giorno che non hai ancora segnato.
    final mancanti = [
      for (final esercizio in giorno.esercizi)
        if (fattoDi(esercizio) == null) esercizio.nome,
    ];
    final numeroFatti = giorno.esercizi.length - mancanti.length;

    // Chiusa dice cosa ti tocca e a che punto sei; aperta mostra gli esercizi.
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        // La chiave fa ricordare se era aperta quando la schermata cambia.
        key: const PageStorageKey('allenamento'),
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: Column(
          children: [
            TestataCard(
              icona: Icons.fitness_center,
              titolo: 'Allenamento di oggi',
              sottotitolo: '${giorno.nome} · ${giorno.tipo}',
            ),
            // Barra di avanzamento con il conteggio.
            if (giorno.esercizi.isNotEmpty) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: numeroFatti / giorno.esercizi.length,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(3),
                      backgroundColor: context.colori.verdeChiaro,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '$numeroFatti di ${giorno.esercizi.length}',
                    style: testi.bodyMedium?.copyWith(
                      color: context.colori.testoSecondario,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
        children: [
          const SizedBox(height: 12),
          // Il consiglio: riquadro verde chiaro, solo se c'è.
          if (consiglio != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.colori.verdeChiaro,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(consiglio!, style: testi.bodyMedium),
            ),
            const SizedBox(height: 12),
          ],
          if (giorno.esercizi.isEmpty)
            Text(
              'Nessun esercizio. Aggiungili nella sezione Scheda.',
              style: testi.bodyMedium
                  ?.copyWith(color: context.colori.testoSecondario),
            ),
          for (var i = 0; i < giorno.esercizi.length; i++)
            RiquadroEsercizio(
              numero: i + 1,
              esercizio: giorno.esercizi[i],
              fatto: fattoDi(giorno.esercizi[i]),
              inAumento: !alleggeriti.contains(giorno.esercizi[i].nome) &&
                  kgDaProvare(
                        ultimaVolta(elencoDiario, giorno.esercizi[i].nome),
                        giorno.esercizi[i],
                      ) !=
                      null,
              onAnnulla: () => _annulla(context, fattoDi(giorno.esercizi[i])!),
              onTap: () {
                final fatto = fattoDi(giorno.esercizi[i]);
                _apriEsercizio(
                  context,
                  giorno.esercizi[i],
                  fatto,
                  // Se l'avevi sostituito, riapri il sostituto.
                  fatto == null || fatto.alPostoDi.isEmpty ? null : fatto.nome,
                );
              },
            ),
          // Il pulsante serve solo se c'è qualcosa da segnare.
          if (giorno.esercizi.isNotEmpty) ...[
            const SizedBox(height: 16),
            FilledButton(
              // Disattivato (grigio) finché non hai segnato almeno un
              // esercizio: non c'è niente da salvare.
              onPressed: numeroFatti == 0
                  ? null
                  : () => _chiediESalva(context, bozza!, mancanti),
              child: const Text('Salva allenamento'),
            ),
            if (numeroFatti == 0)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Tocca un esercizio per registrarlo al termine.',
                  style: testi.bodyMedium?.copyWith(
                    color: context.colori.testoSecondario,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

// Card mostrata al posto dell'allenamento quando oggi hai già segnato "fatto".
class CardAllenamentoFatto extends StatelessWidget {
  const CardAllenamentoFatto({super.key, required this.allenamento});

  final AllenamentoFatto allenamento;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: TestataCard(
          icona: Icons.check,
          titolo: 'Allenamento di oggi completato',
          sottotitolo: allenamento.nomeGiorno,
        ),
      ),
    );
  }
}
