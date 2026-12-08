import 'package:balance/check_in.dart';
import 'package:balance/diario.dart';
import 'package:balance/regole.dart';
import 'package:balance/scheda.dart';
import 'package:flutter_test/flutter_test.dart';

// Crea un esercizio con un blocco, fa lo scarico, restituisce il blocco.
BloccoSerie scarico(int serie, int rip, double kg, bool multi) {
  final esercizio = Esercizio(
    nome: 'Prova',
    multiarticolare: multi,
    blocchi: [BloccoSerie(serie: serie, ripetizioni: rip, carico: kg)],
  );
  return esercizioDiScarico(esercizio).blocchi.first;
}

void main() {
  test('multiarticolare: metà serie e -10% kg', () {
    final blocco = scarico(4, 6, 100, true);
    expect(blocco.serie, 2);
    expect(blocco.ripetizioni, 6);
    expect(blocco.carico, 90);
  });

  test('complementare: kg invariati, serie per difetto', () {
    final blocco = scarico(3, 10, 35, false);
    expect(blocco.serie, 1);
    expect(blocco.carico, 35);
  });

  test('una serie resta una', () {
    expect(scarico(1, 10, 20, false).serie, 1);
  });

  test('kg arrotondati in giù a 2,5', () {
    expect(scarico(4, 6, 87, true).carico, 77.5);
  });

  test('corpo libero: meno ripetizioni', () {
    final blocco = scarico(4, 12, 0, true);
    expect(blocco.serie, 2);
    expect(blocco.ripetizioni, 9);
    expect(blocco.carico, 0);
  });

  // Scheda di 6 settimane iniziata il 1° settembre: finisce il 13 ottobre.
  StatoScarico stato(DateTime oggi, {DateTime? inizio, bool no = false}) {
    final scheda = Scheda(
      giorni: [],
      dataInizio: DateTime(2026, 9, 1),
      durataSettimane: 6,
      inizioScarico: inizio,
      scaricoRifiutato: no,
    );
    return statoScarico(scheda, oggi);
  }

  test('proposta solo a programmazione finita', () {
    expect(stato(DateTime(2026, 10, 12)), StatoScarico.nessuno);
    expect(stato(DateTime(2026, 10, 13)), StatoScarico.daProporre);
    expect(stato(DateTime(2026, 10, 13), no: true), StatoScarico.nessuno);
  });

  test('scarico accettato: dura 7 giorni, poi concluso', () {
    final inizio = DateTime(2026, 10, 13);
    expect(stato(DateTime(2026, 10, 19), inizio: inizio), StatoScarico.attivo);
    expect(
      stato(DateTime(2026, 10, 20), inizio: inizio),
      StatoScarico.concluso,
    );
  });

  test('scarico scelto a metà scheda', () {
    final inizio = DateTime(2026, 9, 10);
    expect(stato(DateTime(2026, 9, 12), inizio: inizio), StatoScarico.attivo);
    expect(stato(DateTime(2026, 9, 20), inizio: inizio), StatoScarico.nessuno);
    expect(
      stato(DateTime(2026, 10, 13), inizio: inizio),
      StatoScarico.daProporre,
    );
  });

  test('lo scarico si salva e si rilegge', () {
    final scheda = Scheda(
      giorni: [],
      dataInizio: DateTime(2026, 9, 1),
      durataSettimane: 6,
    ).conScarico(inizio: DateTime(2026, 10, 13));
    expect(
      Scheda.fromJson(scheda.toJson()).inizioScarico,
      DateTime(2026, 10, 13),
    );
  });

  // Giorno unico che allena i quadricipiti; check-in indolenziti o no.
  String? proposta(List<bool> indolenziti, {DateTime? azzerato}) {
    final scheda = Scheda(
      dataInizio: DateTime(2026, 9, 1),
      durataSettimane: 12,
      azzeramenti: {if (azzerato != null) 'Quadricipiti': azzerato},
      giorni: [
        const GiornoAllenamento(nome: 'A', tipo: 'Gambe', esercizi: [
          Esercizio(nome: 'Squat', muscoli: ['Quadricipiti'], blocchi: []),
        ]),
      ],
    );
    final date = [
      for (var i = 0; i < indolenziti.length; i++) DateTime(2026, 9, 2 + i * 3),
    ];
    return muscoloDaScaricare(
      scheda,
      [
        for (var i = 0; i < date.length; i++)
          CheckIn(
            data: date[i],
            sensazione: 3,
            muscoliDoloranti: [if (indolenziti[i]) 'Quadricipiti'],
          ),
      ],
      // L'ultimo giorno è "oggi": non è ancora nel diario.
      [
        for (final data in date.take(date.length - 1))
          AllenamentoFatto(data: data, nomeGiorno: 'A', esercizi: const []),
      ],
      date.last,
    );
  }

  test('quattro volte di fila: proposta; tre no', () {
    expect(proposta([true, true, true]), null);
    expect(proposta([true, true, true, true]), 'Quadricipiti');
  });

  test('una volta recuperato si riparte da zero', () {
    expect(proposta([true, true, true, false, true]), null);
  });

  test('dopo un rifiuto si riconta da capo', () {
    expect(
      proposta([true, true, true, true], azzerato: DateTime(2026, 9, 11)),
      null,
    );
  });

  test('scarico mirato: 100 kg diventano 75, ripetizioni uguali', () {
    final blocco = esercizioDiScaricoMirato(
      const Esercizio(
        nome: 'Leg extension',
        blocchi: [BloccoSerie(serie: 4, ripetizioni: 10, carico: 100)],
      ),
    ).blocchi.first;
    expect([blocco.serie, blocco.ripetizioni, blocco.carico], [2, 10, 75]);
  });

  // Dicembre 2026: lunedì 7, mercoledì 9, venerdì 11.
  DateTime dic(int g) => DateTime(2026, 12, g);
  DateTime? saltata(List<int> fatti, int oggi, {DateTime? no}) {
    var scheda = Scheda(
      giorni: [],
      dataInizio: dic(1),
      durataSettimane: 8,
    ).conGiorni([1, 3, 5], dic(1));
    if (no != null) scheda = scheda.conRecuperoRifiutato(no);
    return sedutaSaltata(
      scheda,
      [
        for (final g in fatti)
          AllenamentoFatto(data: dic(g), nomeGiorno: 'A', esercizi: const []),
      ],
      dic(oggi),
    );
  }

  test('mercoledì saltato: giovedì si può recuperare', () {
    expect(saltata([7], 10), dic(9));
    expect(saltata([7], 10, no: dic(9)), null);
  });

  test('niente da recuperare', () {
    expect(saltata([7, 9], 10), null); // fatto
    expect(saltata([7, 8], 10), null); // fatto in anticipo
    expect(saltata([], 10), null); // diario vuoto
  });
}
