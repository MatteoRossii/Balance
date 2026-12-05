// ============================================================
// regole.dart – le regole "se... allora..." (solo logica, niente grafica)
//
// Specifica completa: regole.md. Qui c'è solo ciò che è già costruito.
// Sono funzioni "pure": ricevono i dati e restituiscono un risultato.
// Niente widget, niente salvataggio, niente DateTime.now() qui dentro.
// ============================================================

import 'check_in.dart';

// Tutti i valori che si possono cambiare, in un posto solo (regole.md §7).
// Per cambiare una soglia si modifica il numero qui sotto, non le regole.
class ConfigRegole {
  const ConfigRegole();

  // --- Regola 3: energia (§4) ---
  // Energia di oggi "bassa" se il voto è questo o meno (1 = molto basso).
  final int energiaBassaMassimo = 2;

  // I parametri degli scarichi (§2, §3) e della prestazione (§4)
  // si aggiungono qui quando costruiamo quelle regole.
}

// Il consiglio di oggi: una frase, oppure null se non c'è niente da dire.
//
// Principio 3 di regole.md: l'energia di UN giorno non cambia mai
// l'allenamento (né serie, né kg). Può solo dare un consiglio a parole.
String? consiglioDiOggi(
  CheckIn? checkIn, [
  ConfigRegole config = const ConfigRegole(),
]) {
  // Niente check-in oggi → niente consiglio.
  if (checkIn == null) {
    return null;
  }
  if (checkIn.sensazione <= config.energiaBassaMassimo) {
    return 'Ti senti stanco: fai un riscaldamento più lungo e decidi '
        'in base alle prime serie.';
  }
  return null;
}
