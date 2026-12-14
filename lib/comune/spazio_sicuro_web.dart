// Versione per il WEB di spazio_sicuro.dart (vedi quel file per il perché).
// Qui si può usare dart:js_interop, che esiste solo sul web.

import 'dart:js_interop';

// Chiama la funzione JavaScript `balanceInsetBasso` definita in index.html.
@JS('balanceInsetBasso')
external JSNumber _insetBasso();

double spazioSicuroInBasso() {
  try {
    return _insetBasso().toDartDouble;
  } catch (errore) {
    return 0; // non riusciamo a leggerlo: niente spazio in più
  }
}
