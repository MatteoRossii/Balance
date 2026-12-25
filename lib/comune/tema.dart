// ============================================================
// tema.dart – colori e stile dell'app (da CLAUDE.md, "Grafica")
//
// Il file ha 2 parti:
//   1. Colori                -> versione chiara e scura
//   2. temaChiaro/temaScuro  -> lo stile di card, pulsanti e barra
//
// DOVE OPERARE: per cambiare un colore modifica il valore qui sotto,
// e cambia in tutta l'app. Per cambiare lo stile di tutte le card
// o di tutti i pulsanti, modifica la voce corrispondente in _tema.
// ============================================================

import 'package:flutter/material.dart';

// --- 1. COLORI ------------------------------------------------
// Ogni colore ha due versioni, chiaro e scuro. Nei widget si scrive
// context.colori.card (per esempio) e arriva quella giusta.
class Colori {
  const Colori({
    required this.accento,
    required this.accentoScuro,
    required this.suAccento,
    required this.sfondo,
    required this.card,
    required this.bordo,
    required this.testo,
    required this.testoSecondario,
    required this.verdeChiaro,
    required this.selettore,
    required this.promemoriaSfondo,
    required this.promemoriaTesto,
    required this.impegno,
    required this.impegnoSfondo,
  });

  final Color accento; // verde principale
  final Color accentoScuro; // testo verde sopra verdeChiaro
  final Color suAccento; // testo sopra un riempimento colorato
  final Color sfondo, card, bordo, testo, testoSecondario;
  final Color verdeChiaro; // voce selezionata, evidenziazioni
  final Color selettore; // riquadro che scorre nell'interruttore No/Sì
  final Color promemoriaSfondo, promemoriaTesto; // esami
  final Color impegno, impegnoSfondo; // visite, appuntamenti

  static const chiaro = Colori(
    accento: Color(0xFF0E7C66),
    accentoScuro: Color(0xFF0A5E4D),
    suAccento: Colors.white,
    sfondo: Color(0xFFF6F7F5),
    card: Color(0xFFFFFFFF),
    bordo: Color(0xFFE4E8E6),
    testo: Color(0xFF17201D),
    testoSecondario: Color(0xFF5B6661),
    verdeChiaro: Color(0xFFE3F2EE),
    selettore: Colors.white,
    promemoriaSfondo: Color(0xFFFDF3E1),
    promemoriaTesto: Color(0xFF8A5300),
    impegno: Color(0xFF5B6670),
    impegnoSfondo: Color(0xFFECEEF0),
  );

  // Stile "Fitness": sfondo nero, card grigio scuro, verde acceso.
  static const scuro = Colori(
    accento: Color(0xFF2FD6A8),
    accentoScuro: Color(0xFF8FEBD0),
    suAccento: Color(0xFF00231A),
    sfondo: Color(0xFF000000),
    card: Color(0xFF1C1C1E),
    bordo: Color(0xFF38383A),
    testo: Color(0xFFF2F2F7),
    testoSecondario: Color(0xFFA1A1A8),
    verdeChiaro: Color(0xFF12382E),
    selettore: Color(0xFF636366),
    promemoriaSfondo: Color(0xFF3A2A0C),
    promemoriaTesto: Color(0xFFFFC266),
    impegno: Color(0xFFB4BEC8),
    impegnoSfondo: Color(0xFF2A2F35),
  );
}

extension ColoriDelTema on BuildContext {
  Colori get colori => Theme.of(this).brightness == Brightness.dark
      ? Colori.scuro
      : Colori.chiaro;
}

// La scelta dell'utente (Automatico / Chiaro / Scuro). MyApp la ascolta e
// si ridisegna quando cambia.
final temaScelto = ValueNotifier(ThemeMode.system);

// --- 2. TEMA --------------------------------------------------
// Passati a MaterialApp in main.dart (theme e darkTheme).
final temaChiaro = _tema(Colori.chiaro, const ColorScheme.light());
final temaScuro = _tema(Colori.scuro, const ColorScheme.dark());

ThemeData _tema(Colori c, ColorScheme base) => ThemeData(
      useMaterial3: true,

      // Font di tutta l'app: Inter, dichiarato in pubspec.yaml (sezione fonts).
      fontFamily: 'Inter',

      // Palette. Imposto i colori uno per uno invece di usare fromSeed,
      // che li genera da un colore e li altera un po': qui servono quelli esatti.
      // Nomi: primary = verde principale, onPrimary = testo sopra il verde,
      // surface = card, onSurface = testo, outline = bordi.
      colorScheme: base.copyWith(
        primary: c.accento,
        onPrimary: c.suAccento,
        primaryContainer: c.verdeChiaro,
        onPrimaryContainer: c.accentoScuro,
        // Voce selezionata di SegmentedButton e sfondo di IconButton.filledTonal:
        // verde chiaro con testo verde scuro (senza, Flutter usa un azzurro).
        secondaryContainer: c.verdeChiaro,
        onSecondaryContainer: c.accentoScuro,
        surface: c.card,
        onSurface: c.testo,
        onSurfaceVariant: c.testoSecondario,
        outline: c.bordo,
        // Bordi "leggeri" (pastiglie dei muscoli, FilterChip): grigio chiaro
        // come le card (senza, Flutter li fa quasi neri).
        outlineVariant: c.bordo,
      ),

      // Sfondo di tutte le schermate.
      scaffoldBackgroundColor: c.sfondo,

      // Barra in alto delle pagine aperte sopra (diario): stesso colore dello
      // sfondo, anche quando scorri.
      appBarTheme: AppBarTheme(
        backgroundColor: c.sfondo,
        surfaceTintColor: Colors.transparent,
      ),

      // Card: angoli arrotondati a 20, bordo sottile, niente ombra.
      // margin zero: la distanza tra le card la decidiamo noi (16) nelle schermate.
      cardTheme: CardThemeData(
        color: c.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          // Al buio la card si stacca già dal nero: niente bordo visibile.
          side: BorderSide(
              color: base.brightness == Brightness.dark ? c.card : c.bordo),
        ),
      ),

      // Pulsanti pieni (FilledButton): larghi quanto il contenitore,
      // alti almeno 48, angoli 14.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),

      // Pulsanti a segmenti (1–5, No/Sì, giorni A/B/C): squadrati con angoli
      // 14 come gli altri pulsanti, invece della forma "a pillola" di Material 3.
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),

      // Barra in basso: sfondo bianco, voce selezionata evidenziata in verde chiaro.
      // surfaceTintColor trasparente evita una sfumatura colorata di Material 3.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.card,
        indicatorColor: c.verdeChiaro,
        surfaceTintColor: Colors.transparent,
      ),
    );
