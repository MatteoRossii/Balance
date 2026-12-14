// ============================================================
// spazio_sicuro.dart – quanto spazio lascia libero l'iPhone in basso
//
// Sugli iPhone senza tasto Home, in fondo allo schermo c'è la barretta
// per tornare alla Home. Il browser sa quanto è alta (34 px su iPhone 13),
// ma Flutter 3.27.4 sul web non lo comunica all'app: la SafeArea resta a 0
// e la barra con le icone finisce attaccata alla barretta.
// Lo leggiamo noi dalla pagina (vedi la funzione `balanceInsetBasso` in
// web/index.html) e lo aggiungiamo sotto la barra in basso.
//
// Offre una sola funzione: `double spazioSicuroInBasso()`.
// Il file giusto viene scelto da solo:
//   - sul web           -> spazio_sicuro_web.dart (legge la pagina)
//   - in tutti gli altri casi (test, ecc.) -> spazio_sicuro_altrove.dart (0)
// Serve perché `dart:js_interop` esiste solo sul web: importarlo
// direttamente farebbe fallire i test.
// ============================================================

export 'spazio_sicuro_altrove.dart'
    if (dart.library.js_interop) 'spazio_sicuro_web.dart';
