// archivio.dart – legge e scrive i dati nel database (tabelle in database.dart).
// Solo dati: non importa mai file di schermate.
//
// shortcut: ogni salvataggio riscrive tutte le righe di quel gruppo, come le
// liste in memoria; passare a insert/update mirati se il diario diventa lento.

import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:balance/features/calendario/evento.dart';
import 'package:balance/features/oggi/check_in.dart';
import 'package:balance/features/oggi/da_fare.dart';
import 'package:balance/features/oggi/diario.dart';
import 'package:balance/features/scheda/scheda.dart';
import 'package:balance/features/scheda/settimana.dart';
import 'database.dart';

// Tutte le righe nell'ordine in cui sono state inserite.
Future<List<D>> _righe<T extends Table, D>(TableInfo<T, D> tabella) =>
    (db.select(tabella)
          ..orderBy(
              [(_) => OrderingTerm.asc(const CustomExpression<int>('rowid'))]))
        .get();

// Svuota la tabella e scrive le nuove righe, tutto o niente.
Future<void> _sostituisci<T extends Table, D>(
  TableInfo<T, D> tabella,
  Iterable<Insertable<D>> righe,
) =>
    db.transaction(() async {
      await db.delete(tabella).go();
      for (final riga in righe) {
        await db.into(tabella).insert(riga);
      }
    });

// ---- SCHEDA ----

// Scheda di partenza per chi apre l'app la prima volta:
// un solo giorno, vuoto, da rinominare e riempire.
Scheda schedaVuota() {
  final adesso = DateTime.now();
  return Scheda(
    // Solo giorno/mese/anno di oggi (senza ore e minuti).
    dataInizio: DateTime(adesso.year, adesso.month, adesso.day),
    durataSettimane: 8,
    // Al primo avvio gli sport li scegli tu.
    sport: const [],
    giorni: [
      GiornoAllenamento(nome: 'Giorno A', tipo: 'Allenamento', esercizi: []),
    ],
  );
}

// null se non c'è ancora nessuna scheda salvata.
Future<Scheda?> caricaScheda() async {
  final s = await db.select(db.schede).getSingleOrNull();
  if (s == null) return null;
  final esercizi = await _righe(db.esercizi);
  final blocchi = await _righe(db.blocchi);
  return Scheda(
    dataInizio: s.dataInizio,
    durataSettimane: s.durataSettimane,
    passate: [
      for (final r in await _righe(db.programmazioni))
        Periodo(r.inizio, r.durata),
    ],
    inizioScarico: s.inizioScarico,
    scaricoRifiutato: s.scaricoRifiutato,
    muscoloScarico: s.muscoloScarico,
    giorniDal: s.giorniDal,
    recuperoRifiutato: s.recuperoRifiutato,
    cambioData: s.cambioData,
    cambio: s.cambio,
    sport: [for (final r in await _righe(db.sportScelti)) Sport.daId(r.sport)],
    settimana: {
      for (final r in await _righe(db.impegni))
        r.giornoSettimana: Impegno.daCodice(r.codice)!,
    },
    azzeramenti: {
      for (final r in await _righe(db.azzeramenti)) r.muscolo: r.data,
    },
    giorni: [
      for (final g in await _righe(db.giorni))
        GiornoAllenamento(
          nome: g.nome,
          tipo: g.tipo,
          esercizi: [
            for (final e in esercizi)
              if (e.giorno == g.id)
                Esercizio(
                  nome: e.nome,
                  note: e.note,
                  muscoli: e.muscoli,
                  multiarticolare: e.multiarticolare,
                  blocchi: [
                    for (final b in blocchi)
                      if (b.esercizio == e.id)
                        BloccoSerie(
                          serie: b.serie,
                          ripetizioni: b.ripetizioni,
                          carico: b.carico,
                        ),
                  ],
                ),
          ],
        ),
    ],
  );
}

Future<void> salvaScheda(Scheda scheda) => db.transaction(() async {
      await _sostituisci(db.schede, [
        SchedeCompanion.insert(
          id: const Value(0),
          dataInizio: scheda.dataInizio,
          durataSettimane: scheda.durataSettimane,
          inizioScarico: Value(scheda.inizioScarico),
          scaricoRifiutato: scheda.scaricoRifiutato,
          muscoloScarico: Value(scheda.muscoloScarico),
          giorniDal: Value(scheda.giorniDal),
          recuperoRifiutato: Value(scheda.recuperoRifiutato),
          cambioData: Value(scheda.cambioData),
          cambio: Value(scheda.cambio),
        ),
      ]);
      await _sostituisci(db.programmazioni, [
        for (final p in scheda.passate)
          ProgrammazioniCompanion.insert(inizio: p.inizio, durata: p.durata),
      ]);
      await _sostituisci(db.sportScelti, [
        for (final s in scheda.sport) SportSceltiCompanion.insert(sport: s.id),
      ]);
      await _sostituisci(db.impegni, [
        for (final voce in scheda.settimana.entries)
          ImpegniCompanion.insert(
            giornoSettimana: Value(voce.key),
            codice: voce.value.codice,
          ),
      ]);
      await _sostituisci(db.azzeramenti, [
        for (final voce in scheda.azzeramenti.entries)
          AzzeramentiCompanion.insert(muscolo: voce.key, data: voce.value),
      ]);
      // Esercizi e blocchi spariscono insieme ai giorni (cascade).
      await db.delete(db.giorni).go();
      for (final giorno in scheda.giorni) {
        final idGiorno = await db.into(db.giorni).insert(
              GiorniCompanion.insert(nome: giorno.nome, tipo: giorno.tipo),
            );
        for (final e in giorno.esercizi) {
          final idEsercizio = await db.into(db.esercizi).insert(
                EserciziCompanion.insert(
                  giorno: idGiorno,
                  nome: e.nome,
                  note: e.note,
                  muscoli: e.muscoli,
                  multiarticolare: e.multiarticolare,
                ),
              );
          for (final b in e.blocchi) {
            await db.into(db.blocchi).insert(
                  BlocchiCompanion.insert(
                    esercizio: idEsercizio,
                    serie: b.serie,
                    ripetizioni: b.ripetizioni,
                    carico: b.carico,
                  ),
                );
          }
        }
      }
    });

// ---- DIARIO E BOZZA ----

Future<List<AllenamentoFatto>> _caricaAllenamenti({required bool bozza}) async {
  final allenamenti =
      (await _righe(db.allenamenti)).where((a) => a.bozza == bozza);
  final esercizi = await _righe(db.eserciziFatti);
  final blocchi = await _righe(db.blocchiFatti);
  return [
    for (final a in allenamenti)
      AllenamentoFatto(
        data: a.data,
        nomeGiorno: a.nomeGiorno,
        diScarico: a.diScarico,
        esercizi: [
          for (final e in esercizi)
            if (e.allenamento == a.id)
              EsercizioFatto(
                nome: e.nome,
                aumenta: e.aumenta,
                diScarico: e.diScarico,
                note: e.note,
                alPostoDi: e.alPostoDi,
                blocchi: [
                  for (final b in blocchi)
                    if (b.esercizio == e.id)
                      BloccoFatto(
                        carico: b.carico,
                        ripetizioniPreviste: b.ripetizioniPreviste,
                        ripetizioniFatte: b.ripetizioniFatte,
                      ),
                ],
              ),
        ],
      ),
  ];
}

Future<void> _salvaAllenamenti(
  List<AllenamentoFatto> elenco, {
  required bool bozza,
}) =>
    db.transaction(() async {
      await (db.delete(db.allenamenti)..where((a) => a.bozza.equals(bozza)))
          .go();
      for (final a in elenco) {
        final idAllenamento = await db.into(db.allenamenti).insert(
              AllenamentiCompanion.insert(
                data: a.data,
                nomeGiorno: a.nomeGiorno,
                diScarico: a.diScarico,
                bozza: bozza,
              ),
            );
        for (final e in a.esercizi) {
          final idEsercizio = await db.into(db.eserciziFatti).insert(
                EserciziFattiCompanion.insert(
                  allenamento: idAllenamento,
                  nome: e.nome,
                  aumenta: e.aumenta,
                  diScarico: e.diScarico,
                  note: Value(e.note),
                  alPostoDi: Value(e.alPostoDi),
                ),
              );
          for (final b in e.blocchi) {
            await db.into(db.blocchiFatti).insert(
                  BlocchiFattiCompanion.insert(
                    esercizio: idEsercizio,
                    carico: b.carico,
                    ripetizioniPreviste: b.ripetizioniPreviste,
                    ripetizioniFatte: b.ripetizioniFatte,
                  ),
                );
          }
        }
      }
    });

Future<List<AllenamentoFatto>> caricaDiario() =>
    _caricaAllenamenti(bozza: false);

Future<void> salvaDiario(List<AllenamentoFatto> elenco) =>
    _salvaAllenamenti(elenco, bozza: false);

Future<BozzaAllenamento?> caricaBozza() async {
  final bozze = await _caricaAllenamenti(bozza: true);
  if (bozze.isEmpty) return null;
  final b = bozze.first;
  return BozzaAllenamento(
    data: b.data,
    nomeGiorno: b.nomeGiorno,
    fatti: b.esercizi,
  );
}

Future<void> salvaBozza(BozzaAllenamento bozza) => _salvaAllenamenti([
      AllenamentoFatto(
        data: bozza.data,
        nomeGiorno: bozza.nomeGiorno,
        esercizi: bozza.fatti,
      ),
    ], bozza: true);

Future<void> cancellaBozza() => _salvaAllenamenti([], bozza: true);

// ---- CHECK-IN ----

Future<List<CheckIn>> caricaCheckIn() async => [
      for (final r in await _righe(db.checkInSalvati))
        CheckIn(
          data: r.data,
          sensazione: r.sensazione,
          muscoliDoloranti: r.muscoliDoloranti,
        ),
    ];

Future<void> salvaCheckIn(List<CheckIn> elenco) =>
    _sostituisci(db.checkInSalvati, [
      for (final c in elenco)
        CheckInSalvatiCompanion.insert(
          data: c.data,
          sensazione: c.sensazione,
          muscoliDoloranti: c.muscoliDoloranti,
        ),
    ]);

// ---- DA FARE ----

Future<List<Attivita>> caricaDaFare() async => [
      for (final r in await _righe(db.daFare))
        Attivita(testo: r.testo, completataIl: r.completataIl),
    ];

Future<void> salvaDaFare(List<Attivita> elenco) => _sostituisci(db.daFare, [
      for (final a in elenco)
        DaFareCompanion.insert(
          testo: a.testo,
          completataIl: Value(a.completataIl),
        ),
    ]);

// ---- SEDUTE (corsa e altri sport) ----

Future<List<SedutaFatta>> caricaSedute() async => [
      for (final r in await _righe(db.sedute))
        SedutaFatta(
          data: r.data,
          sport: r.sport,
          km: r.km,
          minuti: r.minuti,
          fatica: r.fatica,
          note: r.note,
        ),
    ];

Future<void> salvaSedute(List<SedutaFatta> elenco) => _sostituisci(db.sedute, [
      for (final s in elenco)
        SeduteCompanion.insert(
          data: s.data,
          sport: s.sport,
          km: s.km,
          minuti: s.minuti,
          fatica: s.fatica,
          note: s.note,
        ),
    ]);

// ---- EVENTI (Calendario) ----

Future<List<Evento>> caricaEventi() async => [
      for (final r in await _righe(db.eventi))
        Evento(nome: r.nome, data: r.data, tipo: r.tipo),
    ];

Future<void> salvaEventi(List<Evento> elenco) => _sostituisci(db.eventi, [
      for (final e in elenco)
        EventiCompanion.insert(nome: e.nome, data: e.data, tipo: e.tipo),
    ]);

// Il tema scelto è una preferenza di questo telefono: non sta nel database né
// nel backup.
Future<ThemeMode> caricaTema() async {
  final scelto = (await SharedPreferences.getInstance()).getString('tema');
  return ThemeMode.values.asNameMap()[scelto] ?? ThemeMode.system;
}

Future<void> salvaTema(ThemeMode tema) async {
  await (await SharedPreferences.getInstance()).setString('tema', tema.name);
}
