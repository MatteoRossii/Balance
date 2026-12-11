// ============================================================
// date.dart – nomi di giorni e mesi in italiano, e date scritte a parole
// ============================================================

// DateTime.weekday va da 1 (lunedì) a 7 (domenica), DateTime.month da 1
// (gennaio) a 12: le liste partono da 0, quindi si usa [numero - 1].
const nomiGiorni = [
  'lunedì',
  'martedì',
  'mercoledì',
  'giovedì',
  'venerdì',
  'sabato',
  'domenica',
];
const nomiMesi = [
  'gennaio',
  'febbraio',
  'marzo',
  'aprile',
  'maggio',
  'giugno',
  'luglio',
  'agosto',
  'settembre',
  'ottobre',
  'novembre',
  'dicembre',
];

// Scrive una data come "sabato 28 novembre".
String dataEstesa(DateTime data) {
  return '${nomiGiorni[data.weekday - 1]} ${data.day} ${nomiMesi[data.month - 1]}';
}

// "dicembre" -> "Dicembre".
String conMaiuscola(String testo) {
  return testo[0].toUpperCase() + testo.substring(1);
}
