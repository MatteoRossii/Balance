// ============================================================
// regole_eventi.dart – quali eventi del Calendario mostrare in Oggi
//
// Solo regole, niente schermate. Gli eventi NON toccano mai l'allenamento.
// ============================================================

import 'evento.dart';
import 'package:balance/features/oggi/regole.dart'; // giorniTra

// Quanti giorni prima si avvisa di un esame.
const giorniAvvisoEsame = 7;

// Gli esami da oggi in poi, dal più vicino (in Oggi si vede il primo).
List<Evento> prossimiEsami(List<Evento> eventi, DateTime oggi) => eventi
    .where((e) => e.tipo == TipoEvento.esame && giorniTra(oggi, e.data) >= 0)
    .toList()
  ..sort((a, b) => a.data.compareTo(b.data));

// Gli impegni si vedono in Oggi solo il giorno stesso.
List<Evento> impegniDiOggi(List<Evento> eventi, DateTime oggi) => eventi
    .where((e) => e.tipo == TipoEvento.impegno && giorniTra(oggi, e.data) == 0)
    .toList();
