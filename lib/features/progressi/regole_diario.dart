import 'package:balance/features/oggi/diario.dart'; // AllenamentoFatto
import 'package:balance/features/oggi/regole.dart'; // giorniTra
import 'package:balance/features/scheda/scheda.dart'; // Scheda, Periodo
import 'package:balance/features/scheda/settimana.dart'; // SedutaFatta
import 'dart:math'; // max

// Tutte le sedute, dalla più recente, raggruppate per settimana.
// La chiave è il lunedì; ogni voce è (data, seduta).
Map<DateTime, List<(DateTime, Object)>> sedutePerSettimana(
  List<AllenamentoFatto> diario,
  List<SedutaFatta> sedute,
) {
  final tutte = <(DateTime, Object)>[
    for (final allenamento in diario) (allenamento.data, allenamento),
    for (final seduta in sedute) (seduta.data, seduta),
  ];
  tutte.sort((a, b) => b.$1.compareTo(a.$1));

  final settimane = <DateTime, List<(DateTime, Object)>>{};
  for (final voce in tutte) {
    final data = voce.$1;
    final lunedi =
        DateTime(data.year, data.month, data.day - (data.weekday - 1));
    settimane.putIfAbsent(lunedi, () => []).add(voce);
  }
  return settimane;
}

// I dati del grafico: per ogni seduta di un esercizio, la data, i kg più
// alti e se era di scarico. Dalla più vecchia.
List<(DateTime, double, bool)> andamentoKg(
  List<AllenamentoFatto> diario,
  String nome,
) {
  final punti = <(DateTime, double, bool)>[
    for (final allenamento in diario)
      for (final esercizio in allenamento.esercizi)
        if (esercizio.nome == nome)
          (
            allenamento.data,
            esercizio.blocchi.map((b) => b.carico).fold(0.0, max),
            esercizio.diScarico,
          ),
  ];
  punti.sort((a, b) => a.$1.compareTo(b.$1));
  return punti;
}

// Le barre del grafico: una per settimana da `inizio` (posizione 0 = S1), con
// i kg più alti e se erano di scarico. null = settimana senza quell'esercizio.
// I punti precedenti a `inizio` (programmazioni vecchie) non contano.
List<(double, bool)?> barreSettimanali(
  List<(DateTime, double, bool)> punti,
  DateTime inizio,
) {
  final barre = <(double, bool)?>[];
  for (final (data, kg, scarico) in punti) {
    final giorni = giorniTra(inizio, data);
    if (giorni < 0) continue;
    final settimana = giorni ~/ 7;
    while (barre.length <= settimana) {
      barre.add(null);
    }
    final migliore = barre[settimana];
    // A parità di kg vince la seduta normale su quella di scarico.
    if (migliore == null ||
        kg > migliore.$1 ||
        (kg == migliore.$1 && !scarico)) {
      barre[settimana] = (kg, scarico);
    }
  }
  return barre;
}

// Il record di un esercizio su TUTTO il diario: il peso più alto sollevato
// per almeno una ripetizione; a parità di kg, più ripetizioni (e a parità di
// tutto, la prima volta). null = mai fatto.
(double, int, DateTime)? recordEsercizio(
  List<AllenamentoFatto> diario,
  String nome,
) {
  final alzate = <(double, int, DateTime)>[
    for (final allenamento in diario)
      for (final esercizio in allenamento.esercizi)
        if (esercizio.nome == nome)
          for (final blocco in esercizio.blocchi)
            for (final rip in blocco.ripetizioniFatte)
              if (rip > 0) (blocco.carico, rip, allenamento.data),
  ];
  if (alzate.isEmpty) return null;
  return alzate.reduce((a, b) {
    if (b.$1 != a.$1) return b.$1 > a.$1 ? b : a;
    if (b.$2 != a.$2) return b.$2 > a.$2 ? b : a;
    return b.$3.isBefore(a.$3) ? b : a;
  });
}

// La ricerca: i nomi che contengono TUTTE le parole scritte, in qualsiasi
// ordine. Testo vuoto = tutti.
List<String> cercaNomi(List<String> nomi, String testo) {
  final parole = testo.trim().toLowerCase().split(' ');
  return nomi
      .where((nome) => parole.every(nome.toLowerCase().contains))
      .toList();
}

typedef Programmazione = ({
  DateTime inizio,
  int durata,
  Map<int, List<AllenamentoFatto>> settimane, // chiave 1 = S1
});

// La palestra divisa per programmazioni, dalla più recente (la prima è quella
// attuale), e ognuna per settimane, comprese quelle vuote. Una seduta è
// dell'ultima programmazione iniziata prima di lei. Le sedute più vecchie di
// tutte (salvate prima che l'app le ricordasse) ne formano una a parte.
List<Programmazione> programmazioni(
  List<AllenamentoFatto> diario,
  Scheda scheda,
  DateTime oggi,
) {
  final sedute = [...diario]..sort((a, b) => a.data.compareTo(b.data));
  final periodi = [
    ...scheda.passate,
    Periodo(scheda.dataInizio, scheda.durataSettimane),
  ]..sort((a, b) => a.inizio.compareTo(b.inizio));
  if (sedute.isNotEmpty &&
      giorniTra(periodi.first.inizio, sedute.first.data) < 0) {
    final primo = sedute.first.data;
    final giorni = giorniTra(primo, periodi.first.inizio);
    periodi.insert(0, Periodo(primo, (giorni + 6) ~/ 7));
  }

  final risultato = <Programmazione>[];
  for (var i = periodi.length - 1; i >= 0; i--) {
    final p = periodi[i];
    final fine = i + 1 < periodi.length ? periodi[i + 1].inizio : null;
    final sue = [
      for (final a in sedute)
        if (giorniTra(p.inizio, a.data) >= 0 &&
            (fine == null || giorniTra(fine, a.data) < 0))
          a,
    ];
    // Passata senza sedute: niente da mostrare.
    if (fine != null && sue.isEmpty) continue;

    int settimana(DateTime data) => giorniTra(p.inizio, data) ~/ 7 + 1;
    // Fino a oggi (o al giorno prima della successiva), al massimo la durata.
    final ultimoGiorno =
        fine == null ? oggi : DateTime(fine.year, fine.month, fine.day - 1);
    var ultima = giorniTra(p.inizio, ultimoGiorno) < 0
        ? 0
        : min(settimana(ultimoGiorno), p.durata);
    if (sue.isNotEmpty) ultima = max(ultima, settimana(sue.last.data));
    risultato.add((
      inizio: p.inizio,
      durata: p.durata,
      settimane: {
        for (var s = ultima; s >= 1; s--)
          s: [
            for (final a in sue)
              if (settimana(a.data) == s) a,
          ],
      },
    ));
  }
  return risultato;
}
