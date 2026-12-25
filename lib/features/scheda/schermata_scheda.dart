// ============================================================
// schermata_scheda.dart – sezione "Scheda" della barra in basso
//
// Il file ha 2 parti:
//   1. schedaAttuale     -> la scheda mostrata (caricata dal telefono)
//   2. SchermataScheda   -> cosa si vede sullo schermo
// ============================================================

import 'package:flutter/material.dart';

import 'package:balance/comune/archivio.dart';
import 'catalogo.dart';
import 'dettaglio_esercizio.dart';
import 'package:balance/features/oggi/diario.dart'; // formattaKg
import 'scheda.dart';
import 'settimana.dart';
import 'package:balance/comune/tema.dart';
import 'package:balance/comune/dati.dart';

// Scrive una data come "3/11/2026". Una sola funzione usata sia nella
// card sia nella finestra: per cambiare formato basta cambiarla qui.
String _testoData(DateTime data) {
  return '${data.day}/${data.month}/${data.year}';
}

// I testi di UN blocco mentre l'utente compila il modulo (ancora non numeri).
// Classe semplice con campi NON final: cambiano a ogni lettera scritta.
class _BloccoInModifica {
  String serie;
  String ripetizioni;
  String carico;

  _BloccoInModifica({this.serie = '', this.ripetizioni = '', this.carico = ''});
}

// --- 1. LA SCHEDA -------------------------------------------

// --- 2. SCHERMATA ---------------------------------------------
// StatefulWidget: la schermata deve ricordare quale giorno (A/B/C)
// è selezionato, e quel valore cambia quando tocchi i pulsanti.
// Come in main.dart (Navigazione), si scrive in due classi:
//   - SchermataScheda       -> la "configurazione" (non cambia)
//   - _SchermataSchedaState -> i dati che cambiano + il metodo build
class SchermataScheda extends StatefulWidget {
  const SchermataScheda({super.key});

  @override
  State<SchermataScheda> createState() => _SchermataSchedaState();
}

class _SchermataSchedaState extends State<SchermataScheda> {
  // Posizione del giorno scelto nella lista scheda.giorni:
  // 0 = A, 1 = B, 2 = C. All'apertura è selezionato il primo.
  // NON è final: deve poter cambiare quando tocchi un altro giorno.
  int _giornoSelezionato = 0;

  // Da usare al posto di setState quando cambiano i DATI della scheda:
  // ridisegna la schermata (setState) e poi salva sul telefono.
  // `modifica` è la funzione con i cambiamenti, la stessa che daresti a setState.
  void _aggiornaESalva(VoidCallback modifica) {
    setState(modifica);
    salvaScheda(schedaAttuale);
  }

  // Sport e settimana si impostano di rado: stanno in una card che si apre.
  Widget _cardSettimana() {
    final scheda = schedaAttuale;
    // Riassunto: "Palestra 3 · Corsa 2" (giorni a settimana).
    final riassunto = [
      for (final sport in scheda.sport)
        scheda.settimana.isEmpty
            ? sport.nome
            : '${sport.nome} '
                '${scheda.settimana.values.where((i) => i.sport == sport).length}',
    ].join(' · ');
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        // La chiave fa ricordare se era aperta mentre scorri.
        key: const PageStorageKey('settimana'),
        // Al primo avvio, senza sport, è già aperta.
        initiallyExpanded: scheda.sport.isEmpty,
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: Text(
          'La mia settimana',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Text(
          riassunto.isEmpty ? 'Scegli i tuoi sport' : riassunto,
          style: TextStyle(color: context.colori.testoSecondario),
        ),
        children: [
          _sceltaSport(),
          if (scheda.sport.isNotEmpty) ...[
            const SizedBox(height: 8),
            _giorniSettimana(),
          ],
        ],
      ),
    );
  }

  void _cambiaSport(List<Sport> nuovi) {
    _aggiornaESalva(() => schedaAttuale = schedaAttuale.conSport(nuovi));
  }

  // Gli sport che pratichi: Palestra e Corsa si accendono, gli altri
  // li aggiungi scrivendo il nome (e li togli con la ✕).
  Widget _sceltaSport() {
    final miei = schedaAttuale.sport;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final sport in Sport.pronti)
              FilterChip(
                label: Text(sport.nome),
                selected: miei.contains(sport),
                onSelected: (acceso) => _cambiaSport([
                  for (final s in miei)
                    if (s != sport) s,
                  if (acceso) sport,
                ]),
              ),
            for (final sport in miei)
              if (!Sport.pronti.contains(sport))
                InputChip(
                  label: Text(sport.nome),
                  onDeleted: () => _cambiaSport([
                    for (final s in miei)
                      if (s != sport) s,
                  ]),
                  deleteButtonTooltipMessage: 'Rimuovi',
                ),
            ActionChip(
              avatar: const Icon(Icons.add, size: 18),
              label: const Text('Aggiungi'),
              onPressed: _apriNuovoSport,
            ),
          ],
        ),
      ],
    );
  }

  void _apriNuovoSport() {
    var nome = '';
    final chiave = GlobalKey<FormState>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nuovo sport'),
        content: Form(
          key: chiave,
          child: TextFormField(
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            maxLength: 20,
            decoration: const InputDecoration(hintText: 'Es. Nuoto'),
            onChanged: (testo) => nome = testo.trim(),
            validator: (testo) {
              final scritto = (testo ?? '').trim().toLowerCase();
              if (scritto.isEmpty) {
                return 'Inserisci il nome';
              }
              // ? e : servono all'app per salvare la settimana.
              if (scritto.contains('?') || scritto.contains(':')) {
                return 'Non usare ? e :';
              }
              if (scritto == 'riposo' ||
                  Sport.pronti.any((s) => s.id == scritto) ||
                  schedaAttuale.sport
                      .any((s) => s.nome.toLowerCase() == scritto)) {
                return 'Nome non disponibile';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              if (!chiave.currentState!.validate()) {
                return;
              }
              Navigator.pop(context);
              _cambiaSport([...schedaAttuale.sport, Sport.personale(nome)]);
            },
            child: const Text('Aggiungi'),
          ),
        ],
      ),
    );
  }

  // La settimana tipo: per ogni giorno un'attività (o riposo).
  Widget _giorniSettimana() {
    const nomi = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // weekday: 1 = lunedì ... 7 = domenica.
        for (var g = 1; g <= 7; g++)
          Row(
            children: [
              SizedBox(width: 48, child: Text(nomi[g - 1])),
              Expanded(
                child: DropdownButton<String>(
                  isExpanded: true,
                  // '' = riposo; gli altri sono i codici di Impegno.
                  value: schedaAttuale.settimana[g]?.codice ?? '',
                  underline: const SizedBox.shrink(),
                  items: [
                    const DropdownMenuItem(value: '', child: Text('Riposo')),
                    for (final sport in schedaAttuale.sport)
                      for (final facoltativo in [false, true])
                        DropdownMenuItem(
                          value:
                              Impegno(sport, facoltativo: facoltativo).codice,
                          child: Text(
                            facoltativo
                                ? '${sport.nome} (facoltativa)'
                                : sport.nome,
                          ),
                        ),
                  ],
                  onChanged: (codice) {
                    final impegno = Impegno.daCodice(codice ?? '');
                    final adesso = DateTime.now();
                    _aggiornaESalva(() {
                      schedaAttuale = schedaAttuale.conSettimana(
                        {
                          for (final voce in schedaAttuale.settimana.entries)
                            if (voce.key != g) voce.key: voce.value,
                          if (impegno != null) g: impegno,
                        },
                        DateTime(adesso.year, adesso.month, adesso.day),
                      );
                    });
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }

  // Apre la finestra per aggiungere un esercizio,
  // o per modificarlo/eliminarlo se passi quello esistente.
  void _apriModuloEsercizio([Esercizio? esistente]) {
    // Il giorno a cui aggiungere l'esercizio (quello scelto con A/B/C).
    final giorno = schedaAttuale.giorni[_giornoSelezionato];

    // Qui ricordiamo cosa scrive l'utente nei campi.
    // `var` e non `final`: il valore cambia a ogni lettera.
    var nome = '';
    var note = '';
    // Un elemento per ogni blocco di serie (2 × 8 a 40 kg, 1 × 12 a 30 kg...).
    final blocchi = <_BloccoInModifica>[];
    // Muscoli e tipo scelti a mano: servono solo per gli esercizi che non
    // sono nel catalogo.
    final muscoli = <String>{...?esistente?.muscoli};
    var multiarticolare = esistente?.multiarticolare ?? false;
    // true = niente suggerimenti (hai toccato "Crea", o stai modificando e
    // non hai ancora cambiato il nome): muscoli scelti a mano.
    var aMano = esistente != null;
    // Il controller serve per scrivere nel campo quando tocchi un suggerimento.
    final controllerNome = TextEditingController(text: esistente?.nome);

    if (esistente != null) {
      nome = esistente.nome;
      note = esistente.note;
      for (final blocco in esistente.blocchi) {
        blocchi.add(
          _BloccoInModifica(
            serie: '${blocco.serie}',
            ripetizioni: '${blocco.ripetizioni}',
            carico: blocco.carico == 0 ? '' : formattaKg(blocco.carico),
          ),
        );
      }
    } else {
      // Esercizio nuovo: parte con un blocco vuoto da compilare.
      blocchi.add(_BloccoInModifica());
    }

    // "Telecomando" del modulo: con questa chiave, quando premi Salva,
    // possiamo dire al Form "controlla tutti i campi".
    final chiaveModulo = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        // StatefulBuilder: la finestra si ridisegna da sola quando
        // aggiungi o togli un blocco (aggiornaFinestra = il suo setState).
        return StatefulBuilder(
          builder: (context, aggiornaFinestra) {
            final voce = voceDelCatalogo(nome);
            final suggerimenti = voce != null || aMano
                ? <VoceCatalogo>[]
                : cercaNelCatalogo(nome);
            return AlertDialog(
              // Niente `alignment`: la finestra resta centrata nello schermo.
              // Con più blocchi la finestra è alta: così può scorrere.
              scrollable: true,
              // Titolo diverso se stiamo aggiungendo o modificando.
              title: Text(
                esistente == null ? 'Nuovo esercizio' : 'Modifica esercizio',
              ),
              content: Form(
                key: chiaveModulo, // attacchiamo il "telecomando" al modulo
                child: Column(
                  // La colonna occupa solo l'altezza che le serve,
                  // invece di allungarsi per tutto lo schermo.
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TextFormField = TextField che sa farsi controllare dal Form.
                    TextFormField(
                      controller: controllerNome,
                      autofocus: true,
                      decoration: const InputDecoration(labelText: 'Nome'),
                      onChanged: (testo) {
                        // Se cambi il nome, tornano i suggerimenti.
                        aggiornaFinestra(() {
                          nome = testo;
                          aMano = false;
                        });
                      },
                      // Il controllo: restituisce il messaggio d'errore,
                      // oppure null se va tutto bene.
                      validator: (testo) {
                        if (testo == null || testo.trim().isEmpty) {
                          return 'Inserisci il nome';
                        }
                        return null;
                      },
                    ),
                    // Suggerimenti dal catalogo mentre scrivi.
                    for (final proposta in suggerimenti)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(proposta.nome),
                        onTap: () {
                          aggiornaFinestra(() {
                            nome = proposta.nome;
                            controllerNome.text = proposta.nome;
                          });
                        },
                      ),
                    if (suggerimenti.isNotEmpty)
                      TextButton(
                        onPressed: () => aggiornaFinestra(() => aMano = true),
                        child: Text('Crea "${nome.trim()}"'),
                      ),
                    // Dal catalogo: basta una riga grigia di conferma.
                    if (voce != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '${voce.muscoli.join(', ')}'
                          '${voce.multiarticolare ? ' · multiarticolare' : ''}',
                          style:
                              TextStyle(color: context.colori.testoSecondario),
                        ),
                      )
                    // Esercizio tuo: muscoli e tipo li scegli tu.
                    else if (suggerimenti.isEmpty &&
                        nome.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text('Muscoli (facoltativi)'),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final muscolo in elencoMuscoli)
                            FilterChip(
                              label: Text(muscolo),
                              selected: muscoli.contains(muscolo),
                              onSelected: (scelto) {
                                aggiornaFinestra(() {
                                  scelto
                                      ? muscoli.add(muscolo)
                                      : muscoli.remove(muscolo);
                                });
                              },
                            ),
                        ],
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Multiarticolare'),
                        value: multiarticolare,
                        onChanged: (valore) {
                          aggiornaFinestra(() => multiarticolare = valore);
                        },
                      ),
                    ],
                    // Un gruppo di campi per ogni blocco.
                    for (var i = 0; i < blocchi.length; i++) ...[
                      const SizedBox(height: 16),
                      // L'intestazione "Blocco 2" + cestino serve solo
                      // quando i blocchi sono più di uno.
                      if (blocchi.length > 1)
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Blocco ${i + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              tooltip: 'Rimuovi blocco',
                              icon: Icon(
                                Icons.delete_outline,
                                size: 20,
                                color: context.colori.testoSecondario,
                              ),
                              onPressed: () {
                                aggiornaFinestra(() => blocchi.removeAt(i));
                              },
                            ),
                          ],
                        ),
                      // ObjectKey: lega i campi a QUESTO blocco. Senza, se
                      // togli il blocco 1, il blocco 2 erediterebbe i testi
                      // sbagliati.
                      Row(
                        key: ObjectKey(blocchi[i]),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue: blocchi[i].serie,
                              decoration: const InputDecoration(
                                labelText: 'Serie',
                              ),
                              onChanged: (testo) => blocchi[i].serie = testo,
                              validator: (testo) {
                                // Proviamo a leggere un numero intero:
                                // null se il campo è vuoto o non è un numero.
                                final numero = int.tryParse(testo ?? '');
                                if (numero == null || numero < 1) {
                                  return 'Almeno 1';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              initialValue: blocchi[i].ripetizioni,
                              decoration: const InputDecoration(
                                labelText: 'Rip.',
                              ),
                              onChanged: (testo) =>
                                  blocchi[i].ripetizioni = testo,
                              // Stesso controllo delle serie.
                              validator: (testo) {
                                final numero = int.tryParse(testo ?? '');
                                if (numero == null || numero < 1) {
                                  return 'Almeno 1';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              initialValue: blocchi[i].carico,
                              decoration: const InputDecoration(
                                labelText: 'Kg',
                              ),
                              onChanged: (testo) => blocchi[i].carico = testo,
                              validator: (testo) {
                                // Campo vuoto = va bene: in Salva diventa 0 kg
                                // (corpo libero).
                                if (testo == null || testo.trim().isEmpty) {
                                  return null;
                                }
                                // Virgola → punto, poi numero decimale.
                                final numero = double.tryParse(
                                  testo.replaceAll(',', '.'),
                                );
                                if (numero == null || numero < 0) {
                                  return 'Non valido';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                    // Per serie con pesi o ripetizioni diverse (back-off,
                    // dropset): ogni blocco è un gruppo di serie uguali.
                    TextButton.icon(
                      onPressed: () {
                        aggiornaFinestra(
                          () => blocchi.add(_BloccoInModifica()),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Aggiungi blocco di serie'),
                    ),
                    TextFormField(
                      initialValue: note,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Note (facoltative)',
                        hintText: 'Es. superset con curl',
                      ),
                      onChanged: (testo) => note = testo,
                    ),
                  ],
                ),
              ),
              actions: [
                // Elimina c'è solo quando modifichi un esercizio esistente.
                if (esistente != null)
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                    ),
                    onPressed: () => _confermaEliminazione(giorno, esistente),
                    child: const Text('Elimina'),
                  ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annulla'),
                ),
                TextButton(
                  onPressed: () {
                    final tuttoOk = chiaveModulo.currentState!.validate();
                    if (!tuttoOk) {
                      return; // esce subito: niente salvataggio, finestra aperta
                    }
                    // L'esercizio con i dati scritti nei campi. Dal testo ai
                    // numeri: tryParse dà null se il testo non è un numero,
                    // ?? 0 vuol dire "se è null, usa 0". In Italia si scrive
                    // 62,5 ma Dart vuole 62.5: virgola → punto.
                    final nuovo = Esercizio(
                      nome: nome,
                      blocchi: [
                        for (final b in blocchi)
                          BloccoSerie(
                            serie: int.tryParse(b.serie) ?? 0,
                            ripetizioni: int.tryParse(b.ripetizioni) ?? 0,
                            carico: double.tryParse(
                                    b.carico.replaceAll(',', '.')) ??
                                0,
                          ),
                      ],
                      note: note.trim(),
                      muscoli: voce?.muscoli ?? muscoli.toList(),
                      multiarticolare: voce?.multiarticolare ?? multiarticolare,
                    );

                    _aggiornaESalva(() {
                      if (esistente == null) {
                        // Esercizio nuovo: lo aggiungiamo in fondo.
                        giorno.esercizi.add(nuovo);
                      } else {
                        // Modifica: troviamo la posizione di quello vecchio
                        // (0, 1, 2...) e mettiamo il nuovo al suo posto.
                        final posizione = giorno.esercizi.indexOf(esistente);
                        giorno.esercizi[posizione] = nuovo;
                      }
                    });
                    Navigator.pop(context); // chiude la finestra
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

  void _confermaEliminazione(GiornoAllenamento giorno, Esercizio esercizio) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Eliminare ${esercizio.nome}?'),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context), // chiude solo la conferma
              child: const Text('Annulla'),
            ),
            TextButton(
              // Rosso: lo stesso colore dei messaggi d'errore del Form.
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                _aggiornaESalva(() {
                  giorno.esercizi.remove(esercizio);
                });
                Navigator.pop(context); // chiude la conferma
                Navigator.pop(context); // chiude la finestra di modifica
              },
              child: const Text('Elimina'),
            ),
          ],
        );
      },
    );
  }

  // Apre la finestra per aggiungere un nuovo giorno alla scheda.
  void _apriModuloGiorno([GiornoAllenamento? esistente]) {
    // Cosa scrive l'utente nei due campi.
    var nome = '';
    var tipo = '';

    // Se stiamo modificando, partiamo dai valori del giorno.
    if (esistente != null) {
      nome = esistente.nome;
      tipo = esistente.tipo;
    }

    // "Telecomando" del modulo, come nella finestra degli esercizi.
    final chiaveModulo = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(esistente == null ? 'Nuovo giorno' : 'Modifica giorno'),
          content: Form(
            key: chiaveModulo,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: nome,
                  autofocus: true,
                  decoration: const InputDecoration(
                    labelText: 'Nome (es. Giorno D)',
                  ),
                  onChanged: (testo) => nome = testo,
                  validator: (testo) {
                    if (testo == null || testo.trim().isEmpty) {
                      return 'Inserisci il nome';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  initialValue: tipo,
                  decoration: const InputDecoration(
                    labelText: 'Tipo (es. Upper, Lower, Full-Body)',
                  ),
                  onChanged: (testo) => tipo = testo,
                  validator: (testo) {
                    if (testo == null || testo.trim().isEmpty) {
                      return 'Inserisci il tipo';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            // Elimina c'è solo quando modifichi un giorno
            // E non è l'ultimo rimasto (la scheda deve avere almeno un giorno).
            if (esistente != null && schedaAttuale.giorni.length > 1)
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                onPressed: () => _confermaEliminazioneGiorno(esistente),
                child: const Text('Elimina'),
              ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annulla'),
            ),
            TextButton(
              onPressed: () {
                final tuttoOk = chiaveModulo.currentState!.validate();
                if (!tuttoOk) {
                  return; // errori: la finestra resta aperta
                }
                _aggiornaESalva(() {
                  if (esistente == null) {
                    schedaAttuale.giorni.add(
                      GiornoAllenamento(
                        nome: nome.trim(),
                        tipo: tipo.trim(),
                        // Lista vuota MODIFICABILE (senza const):
                        // dopo ci aggiungeremo gli esercizi.
                        esercizi: [],
                      ),
                    );
                    // Seleziona subito il giorno appena creato,
                    // che è l'ultimo della lista.
                    _giornoSelezionato = schedaAttuale.giorni.length - 1;
                  } else {
                    // Modifica: stesso posto, nuovo nome e tipo,
                    // ma GLI STESSI esercizi del giorno vecchio.
                    final posizione = schedaAttuale.giorni.indexOf(esistente);
                    schedaAttuale.giorni[posizione] = GiornoAllenamento(
                      nome: nome.trim(),
                      tipo: tipo.trim(),
                      esercizi: esistente.esercizi,
                    );
                  }
                });
                Navigator.pop(context); // chiude la finestra
              },
              child: const Text('Salva'),
            ),
          ],
        );
      },
    );
  }

// Apre la finestra per cambiare durata e data di inizio della programmazione.
  void _apriModuloProgrammazione() {
    // Partiamo dai valori attuali.
    var durataTesto = '${schedaAttuale.durataSettimane}';
    var dataInizio = schedaAttuale.dataInizio;
    var nuova = false;

    final chiaveModulo = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        // StatefulBuilder: dà alla finestra un suo setState
        // (setStateFinestra) per ridisegnarla quando cambi la data.
        return StatefulBuilder(
          builder: (context, setStateFinestra) {
            return AlertDialog(
              title: const Text('Programmazione'),
              scrollable: true,
              content: Form(
                key: chiaveModulo,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      initialValue: durataTesto,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: 'Durata (settimane)',
                      ),
                      onChanged: (testo) => durataTesto = testo,
                      validator: (testo) {
                        final numero = int.tryParse(testo ?? '');
                        if (numero == null || numero < 1) {
                          return 'Almeno 1';
                        }
                        return null;
                      },
                    ),
                    CheckboxListTile(
                      value: nuova,
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: const Text('È una nuova programmazione'),
                      subtitle: const Text('Quella attuale resta nel diario'),
                      onChanged: (valore) => setStateFinestra(() {
                        nuova = valore ?? false;
                        // Una nuova di solito parte oggi.
                        final adesso = DateTime.now();
                        dataInizio = nuova
                            ? DateTime(adesso.year, adesso.month, adesso.day)
                            : schedaAttuale.dataInizio;
                      }),
                    ),
                    const SizedBox(height: 16),
                    // Data di inizio a sinistra, pulsante "Cambia" a destra.
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Inizio: ${_testoData(dataInizio)}',
                          ),
                        ),
                        TextButton(
                          // async: questa funzione sa "aspettare" (await).
                          onPressed: () async {
                            // Apre il calendario e ASPETTA la scelta.
                            // Se premi Annulla, `scelta` è null.
                            final scelta = await showDatePicker(
                              context: context,
                              initialDate: dataInizio,
                              firstDate: DateTime(2020),
                              // Niente date future: la scheda si inserisce
                              // quando la si inizia.
                              lastDate: DateTime.now(),
                              helpText: 'Data di inizio',
                            );
                            if (scelta != null) {
                              // Ridisegna la finestra con la nuova data.
                              setStateFinestra(() => dataInizio = scelta);
                            }
                          },
                          child: const Text('Cambia'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annulla'),
                ),
                TextButton(
                  onPressed: () {
                    final tuttoOk = chiaveModulo.currentState!.validate();
                    if (!tuttoOk) {
                      return;
                    }
                    final durata = int.tryParse(durataTesto) ?? 1;
                    _aggiornaESalva(() {
                      // Scheda nuova al posto della vecchia: STESSI giorni,
                      // nuova data e nuova durata.
                      // Se cambi data o durata lo scarico si azzera.
                      final uguale = !nuova &&
                          dataInizio == schedaAttuale.dataInizio &&
                          durata == schedaAttuale.durataSettimane;
                      schedaAttuale = Scheda(
                        giorni: schedaAttuale.giorni,
                        dataInizio: dataInizio,
                        durataSettimane: durata,
                        passate: schedaAttuale.passateCon(
                          dataInizio,
                          nuova: nuova,
                        ),
                        inizioScarico:
                            uguale ? schedaAttuale.inizioScarico : null,
                        scaricoRifiutato:
                            uguale && schedaAttuale.scaricoRifiutato,
                        muscoloScarico:
                            uguale ? schedaAttuale.muscoloScarico : null,
                        azzeramenti: schedaAttuale.azzeramenti,
                        sport: schedaAttuale.sport,
                        settimana: schedaAttuale.settimana,
                        giorniDal: schedaAttuale.giorniDal,
                        recuperoRifiutato: schedaAttuale.recuperoRifiutato,
                        cambioData: schedaAttuale.cambioData,
                        cambio: schedaAttuale.cambio,
                      );
                    });
                    Navigator.pop(context);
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

  // Chiede conferma e, se confermi, elimina il giorno con i suoi esercizi.
  void _confermaEliminazioneGiorno(GiornoAllenamento giorno) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Eliminare ${giorno.nome}?'),
          // Avviso: insieme al giorno spariscono anche i suoi esercizi.
          content: const Text(
              'Verranno eliminati anche gli esercizi di questo giorno.'),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context), // chiude solo la conferma
              child: const Text('Annulla'),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () {
                _aggiornaESalva(() {
                  schedaAttuale.giorni.remove(giorno);
                  // Il giorno selezionato potrebbe non esistere più
                  // (es. eri sul 4° e ora ce ne sono 3): torniamo al primo.
                  _giornoSelezionato = 0;
                });
                Navigator.pop(context); // chiude la conferma
                Navigator.pop(context); // chiude la finestra del giorno
              },
              child: const Text('Elimina'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Gli stili di testo del tema: così le dimensioni restano coerenti
    // in tutta l'app invece di scrivere numeri sparsi.
    final testi = Theme.of(context).textTheme;
    final scheda = schedaAttuale;
    final giorno = scheda.giorni[_giornoSelezionato];

    // ListView invece di Column: se i contenuti superano l'altezza
    // dello schermo (iPhone SE) si può scorrere invece di andare in errore.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Titolo pagina: 28 grassetto (CLAUDE.md, "Grafica").
        Text(
          'Scheda',
          style: testi.headlineMedium?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16), // spazio tra blocchi: 16

        _cardSettimana(),
        // Tutto quello che segue riguarda solo la palestra.
        if (scheda.sport.contains(Sport.palestra)) ...[
          const SizedBox(height: 16),
          _CardAvanzamento(
            scheda: scheda,
            onModifica: _apriModuloProgrammazione,
          ),
          const SizedBox(height: 16),

          // Selettore dei giorni A / B / C.
          // <int>: il valore di ogni pulsante è la posizione del giorno
          // nella lista (0, 1, 2), come _giornoSelezionato.
          // A sinistra i giorni, a destra il pulsante per aggiungerne uno.
          Row(
            children: [
              Expanded(
                child: SegmentedButton<int>(
                  // Un pulsante per ogni giorno della scheda ("collection for"):
                  // se la scheda avesse 4 giorni, i pulsanti diventerebbero 4 da soli.
                  segments: [
                    for (var i = 0; i < scheda.giorni.length; i++)
                      ButtonSegment(
                          value: i, label: Text(scheda.giorni[i].nome)),
                  ],
                  // Vuole un Set (insieme) perché permetterebbe anche più selezioni;
                  // {x} è un Set con un solo elemento.
                  selected: {_giornoSelezionato},
                  // Chiamata quando tocchi un pulsante: `nuovi` è il Set con la
                  // nuova selezione (es. {2} se tocchi C). .first prende l'unico valore.
                  // setState ridisegna lo schermo con il nuovo giorno.
                  onSelectionChanged: (nuovi) {
                    setState(() => _giornoSelezionato = nuovi.first);
                  },
                  // Toglie la ✓ accanto alla lettera selezionata.
                  showSelectedIcon: false,
                ),
              ),
              const SizedBox(width: 8),
              // Pulsante tondo con il +, sfondo verde chiaro.
              IconButton.filledTonal(
                onPressed: _apriModuloGiorno,
                icon: const Icon(Icons.add),
                tooltip: 'Aggiungi giorno',
              ),
            ],
          ),
          const SizedBox(
              height: 16), //lascia spazio tra i pulsanti e l'esercizio
          // Tipo del giorno a sinistra, matita per modificarlo a destra.
          Row(
            children: [
              Expanded(
                child: Text(
                  giorno.tipo,
                  style: testi.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _apriModuloGiorno(giorno),
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Modifica giorno',
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final esercizio in giorno.esercizi)
            Card(
              // Taglia l'effetto del tocco lungo gli angoli arrotondati.
              clipBehavior: Clip.antiAlias,
              // InkWell: rende toccabile ciò che contiene, con l'effetto "onda".
              child: InkWell(
                onTap: () => _apriModuloEsercizio(esercizio),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  // Nome + un blocco per riga + nota (stesso aspetto di Oggi).
                  child: DettaglioEsercizio(esercizio: esercizio),
                ),
              ),
            ),
          const SizedBox(height: 16),

          // PROVA: aggiunge sempre lo stesso esercizio al giorno selezionato.
          // Nel prossimo passo lo sostituiremo con un modulo da compilare.
          FilledButton.icon(
            onPressed: _apriModuloEsercizio,
            icon: const Icon(Icons.add),
            label: const Text('Aggiungi esercizio'),
          ),
        ],
      ],
    );
  }
}

// Card "Settimana X di N" con la barra di avanzamento.
// Il trattino basso iniziale (_CardAvanzamento) la rende privata:
// si può usare solo dentro questo file.
class _CardAvanzamento extends StatelessWidget {
  const _CardAvanzamento({required this.scheda, required this.onModifica});

  final Scheda scheda;
  // La funzione da chiamare quando tocchi la matita
  // (la decide chi usa la card, cioè la schermata).
  final VoidCallback onModifica;

  @override
  Widget build(BuildContext context) {
    final testi = Theme.of(context).textTheme;

    // La barra vuole un numero tra 0.0 (vuota) e 1.0 (piena).
    // clamp evita di andare oltre 1.0 quando la programmazione è finita
    // (es. settimana 9 di 8 → 1.125 → diventa 1.0).
    final avanzamento =
        (scheda.settimanaCorrente / scheda.durataSettimane).clamp(0.0, 1.0);

    // Qui usiamo la regola scritta in scheda.dart: la UI non fa calcoli,
    // chiede soltanto "è finita?" e sceglie il testo.
    final titolo = scheda.programmazioneFinita
        ? 'Completata'
        : 'Settimana ${scheda.settimanaCorrente} di ${scheda.durataSettimane}';

    // Card: angoli, bordo e colore arrivano già dal tema (tema.dart).
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          // Allinea i figli a sinistra (di default sarebbero centrati).
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titolo e, sotto, settimana e data di inizio; a destra la matita.
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Programmazione palestra',
                        style: testi.titleMedium?.copyWith(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '$titolo · dal ${_testoData(scheda.dataInizio)}',
                        style: testi.bodyMedium?.copyWith(
                          color: context.colori.testoSecondario,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onModifica,
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Modifica programmazione',
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: avanzamento,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              backgroundColor: context.colori.verdeChiaro,
            ),
          ],
        ),
      ),
    );
  }
}
