// ============================================================
// versione.dart – quale versione dell'app sta girando
//
// Il valore lo mette la pubblicazione su GitHub (vedi deploy.yml): le prime
// 7 cifre dell'ultimo commit, per esempio "2b5f007". Sul computer, con
// `flutter run`, resta "locale". Serve a capire sul telefono se stai usando
// la versione nuova o ancora quella vecchia salvata in memoria.
// ============================================================

const versioneApp = String.fromEnvironment('VERSIONE', defaultValue: 'locale');
