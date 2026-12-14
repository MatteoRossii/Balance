// ============================================================
// regole_eventi.dart – quali eventi del Calendario mostrare in Oggi
//
// Solo regole, niente schermate. Gli eventi NON toccano mai l'allenamento.
// ============================================================

import 'evento.dart';
import 'package:balance/features/oggi/regole.dart'; // giorniTra

// Quanti giorni prima si avvisa di un esame.
const giorniAvvisoEsame = 7;

// Esame: da 7 giorni prima fino al giorno stesso. Impegno: solo il giorno
// stesso. Prima gli esami (dal più vicino), poi gli impegni.
List<Evento> eventiDaMostrare(List<Evento> eventi, DateTime oggi) {
  bool vale(Evento e) {
    final giorni = giorniTra(oggi, e.data);
    return e.tipo == TipoEvento.esame
        ? giorni >= 0 && giorni <= giorniAvvisoEsame
        : giorni == 0;
  }

  final scelti = eventi.where(vale).toList();
  scelti.sort((a, b) {
    if (a.tipo != b.tipo) return a.tipo == TipoEvento.esame ? -1 : 1;
    return a.data.compareTo(b.data);
  });
  return scelti;
}

// La riga di testo del promemoria.
String testoPromemoria(Evento e, DateTime oggi) {
  final giorni = giorniTra(oggi, e.data);
  if (e.tipo == TipoEvento.impegno) return 'Oggi: ${e.nome}';
  if (giorni == 0) return 'Oggi: esame di ${e.nome} — in bocca al lupo!';
  final quando = giorni == 1 ? 'domani' : 'tra $giorni giorni';
  return 'Esame di ${e.nome} $quando: concentrati sullo studio';
}
