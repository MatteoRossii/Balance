# sonoqui.md – Dove siamo arrivati

> **Per Claude:** leggi questo file all'inizio di ogni sessione, insieme a `CLAUDE.md`.
> Aggiornalo alla fine di ogni sessione (o quando Matteo lo chiede).
> Ultimo aggiornamento: **30/11/2026**, ultimo commit `7454770 aggiornamento "oggi"` (contiene anche `lib/diario.dart` versione D1).
> **Sezione Scheda completata.** Sezione **Oggi**: check-in ✓, Allenamento di oggi (base) ✓, Da fare ✓. Ritocchi grafici del 30/11 fatti.
> **Ora: diario degli allenamenti**, prossimo passo **D1-bis** (vedi §3). Il D2 era stato spiegato ma **non applicato**.
> Dal 28/11 Matteo ha attivato lo stile **caveman** (risposte asciutte): stesso metodo, meno parole di contorno.

---

## 1. Come lavorare con Matteo (IMPORTANTE)

Matteo **non conosce Dart/Flutter**: lo sta imparando costruendo Balance.
Il metodo usato finora gli è piaciuto e va mantenuto **identico**:

1. **Un sotto-passo alla volta**, piccolo e provabile subito nell'app. Un solo concetto nuovo per volta (al massimo due, legati tra loro). I passi grandi si dividono (es. 4a, 4b, 4c).
2. Per ogni sotto-passo:
   - spiega **l'idea** prima del codice (cosa vogliamo ottenere, perché si fa così), con disegni ASCII della schermata quando aiutano;
   - indica il **punto esatto** del file dove scrivere ("tra la riga X e la riga Y", mostrando le righe vicine): **ricontrolla i numeri di riga** prima, cambiano spesso;
   - dai il **codice completo** da incollare (niente `...` da completare);
   - spiega **riga per riga** le parti nuove, partendo da zero (cos'è, a cosa serve, analogia semplice), e collega ai concetti che ha già visto;
   - di' **come provarlo**: `r` (hot reload), `R` (hot restart), oppure **fermare e riavviare** `flutter run` (quando cambiano `main()` o i pacchetti), e cosa deve vedere, inclusi i difetti "previsti".
3. Chiudi con: **"Dimmi 'fatto' e ricontrollo, oppure 'fai tu'"**.
   - **"fatto" / "verifica" / "controlla"** → `git diff`, `flutter analyze`, conferma cosa va bene, traduci gli errori in italiano semplice. Spesso **dimentica di salvare** (Cmd+S), applica solo **una parte** del passo, incolla in un **file sbagliato** (es. import finiti in `archivio.dart`) o, sostituendo un blocco, lascia **parentesi del blocco vecchio** (errori a catena "Expected an identifier"): dillo chiaramente.
   - **"correggi"** → spesso vuol dire "fallo tu / sistemalo tu": se analyze è pulito ma il passo non è applicato, applicalo.
   - **"fai tu"** (molto frequente) → fai tu la modifica con lo stesso codice spiegato, `dart format` + `flutter analyze`, ricorda come provarlo.
   - ⚠️ Se Matteo ha il file aperto in VS Code **non salvato** e poi salva, **sovrascrive** le modifiche di Claude: prima di "fai tu" ricordagli Cmd+S; dopo "ho salvato" ricontrolla sempre il file.
   - Se chiede di **rispiegare** o "che vuol dire X?", rispiega partendo dall'idea, senza codice, con un'analogia.
   - Se chiede "fammi direttamente tu X", fai il lavoro intero, poi spiega cosa hai fatto (riassunto per file).
   - Dopo modifiche fatte da Claude: verificarle con un **test temporaneo** in `test/tmp_*.dart` (anche a 320/375/390 di larghezza per gli sforamenti), poi **cancellarlo**.
4. Dopo ogni passo funzionante, suggerisci un **commit** (con il comando pronto). Non committare senza che lo chieda. Si dimentica spesso: ricordaglielo prima di iniziare un passo nuovo.
5. Rispetta le sue **scelte di design** anche se diverse dalla tua proposta; annotale qui in "Decisioni".
6. Se sbagli una spiegazione o una previsione, **ammettilo** chiaramente e spiega il motivo vero.
7. Piccoli ritocchi di stile (commenti vecchi, righe vuote, commenti non rientrati) segnalali come **facoltativi**, in breve.
8. Rispondi sempre in **italiano**.
9. Matteo prova l'app anche **sull'iPhone** (Safari / app sulla Home): considera i limiti di Safari iOS (tastiera, scorrimento pagina, spazio di archiviazione).
10. Per le decisioni di progetto proponi **una raccomandazione chiara** (con alternative scartate e il perché), poi chiedi conferma. Domande sempre in frasi complete.

---

## 2. Stato del codice

### File
- `lib/main.dart`
  - `main()` **`async`**: `WidgetsFlutterBinding.ensureInitialized()` → `caricaScheda()` (se non `null` diventa `schedaAttuale`) → `elencoCheckIn = await caricaCheckIn()` → `elencoDaFare = await caricaDaFare()` + `removeWhere(!daMostrare(...))` → `runApp`.
  - `MaterialApp`: tema, **italiano** (`flutter_localizations`).
  - `Navigazione`: `Scaffold` (`resizeToAvoidBottomInset: false`), `NavigationBar` con 4 voci; `switch (_indiceSelezionato)`: 0 → `SchermataOggi`, 1 → `SchermataScheda`, `_` → testo segnaposto. (Commenti sopra lo `switch` ancora vecchi: ritocco facoltativo.)
- `pubspec.yaml` – dipendenze `shared_preferences`, `flutter_localizations`; sezione `fonts` (Inter, 4 spessori in `fonts/`).
- `lib/tema.dart` – colori (`coloreAccento` #0E7C66, `coloreAccentoScuro`, `coloreSfondo`, `coloreCard`, `coloreBordo`, `coloreTesto`, `coloreTestoSecondario`, `coloreVerdeChiaro`, `colorePromemoriaSfondo`/`Testo`) e tema: `fontFamily: 'Inter'`; `colorScheme` con anche `secondaryContainer`/`onSecondaryContainer` e `outlineVariant`; card angoli 20 e `margin: EdgeInsets.zero`; `FilledButton` largo, alto 48, angoli 14; **`segmentedButtonTheme` angoli 14** (pulsanti a segmenti squadrati in tutta l'app).
- `lib/scheda.dart` – `Esercizio` (+ `volume()`), `GiornoAllenamento`, `Scheda` (+ `settimanaCorrente`, `programmazioneFinita`), tutti con `toJson`/`factory fromJson`, campi `final`.
- `lib/check_in.dart` – `CheckIn` (data senza ore, `sensazione` 1–5, `muscoliDoloranti` `List<String>`, getter `haDolori`, JSON) + funzione `stessoGiorno(a, b)`.
- `lib/da_fare.dart` – `Attivita` (`testo`, `DateTime? completataIl`, getter `fatta`, JSON) + regola `daMostrare(attivita, oggi)` (da fare, oppure spuntata oggi).
- `lib/diario.dart` – `AllenamentoFatto` (data, `nomeGiorno`, `List<Esercizio>`, JSON): versione D1, **da ritoccare in D1-bis** (vedi Decisioni, "Diario e Progressi").
- `lib/archivio.dart` – `shared_preferences`, etichette `'scheda'`, `'checkin'`, `'dafare'`: `schedaVuota()`, `caricaScheda`/`salvaScheda`, `caricaCheckIn`/`salvaCheckIn`, `caricaDaFare`/`salvaDaFare` (liste vuote / `null` se niente o JSON rotto, con `try/catch`). Solo dati: **non importa mai file di schermate**.
- `lib/schermata_scheda.dart` – sezione Scheda (completa):
  - `_testoData`, `var schedaAttuale = schedaVuota()` (globale), `_aggiornaESalva(...)` da usare al posto di `setState` quando cambiano i dati.
  - `_CardAvanzamento` (settimana X di N, "dal 3/11/2026", matita → `_apriModuloProgrammazione`: durata + data con `StatefulBuilder` e `showDatePicker`, niente date future).
  - Giorni: `SegmentedButton` + `+` (`_apriModuloGiorno`), matita sul tipo (modifica/elimina giorno).
  - Esercizi: card toccabili → `_apriModuloEsercizio` (aggiungi/modifica/elimina con conferma). Finestre sempre `AlertDialog` con `alignment: Alignment.topCenter`.
- `lib/schermata_oggi.dart` – sezione Oggi (`StatefulWidget`):
  - In cima al file: `_nomiGiorni`, `_nomiMesi`, `_dataEstesa`; `_nomiSensazioni` = Molto basso, Basso, Medio, Buono, Ottimo; `_muscoli` (10); variabili globali `elencoCheckIn`, `elencoDaFare`.
  - Import anche `cupertino.dart` (interruttore No/Sì), `scheda.dart` e `schermata_scheda.dart` (per `schedaAttuale`).
  - Stato: `int? _sensazione`, `bool _dolori`, `Set<String> _muscoliDoloranti`, `CheckIn? _checkInOggi` (cercato in `initState`).
  - Metodi: `_mostraCheckIn()` (finestra sola lettura curata), getter `_puoiSalvare`, `_salvaCheckIn()`, `_apriAggiungiAttivita()`, `_cambiaSpunta(attivita, spuntata)`, `_etichettaInterruttore(testo, scelta, testi)`, `Widget _cardDaFare(testi)`.
  - **Ordine nella `ListView`**: data (grigia) → "Bentornato in Balance" → **check-in** (`if (_checkInOggi != null)` card compatta "✓ Check-in di oggi fatto" + "Visualizza check-in", `else` modulo: 1–5 grandi con numero + nome dentro; riga "Hai dolori muscolari?" con interruttore No/Sì **a destra**; se Sì `Wrap` di `FilterChip` + avviso "Scegli almeno un muscolo"; "Salva check-in") → **Da fare** (`_cardDaFare`) → **Allenamento di oggi** (`_CardAllenamento(giorno: schedaAttuale.giorni.first)`).
  - `_CardAllenamento` (StatelessWidget in fondo al file): titolo, "Giorno A · Upper" grigio, esercizi (nome + "serie × rip" a sinistra, kg a destra) separati da `Divider`, oppure "Nessun esercizio: aggiungili nella sezione Scheda.". **Mostra sempre il primo giorno** (difetto previsto fino al diario). Niente ancora "Segna come fatto".
- `test/widget_test.dart` – ancora il test d'esempio del contatore: **non funziona**, va riscritto o tolto (da proporre).
- Prova dei dati sul web: restano con Cmd+R o `R`, si perdono fermando e rilanciando `flutter run -d chrome` (Chrome di prova pulito). Per dati persistenti: `flutter run -d web-server --web-port 8080` + `http://localhost:8080` nel Chrome normale.

### Decisioni prese
- Peso mostrato anche a 0 ("0 kg" = corpo libero). `nome` del giorno corto, `tipo` libero e obbligatorio.
- Finestre = `AlertDialog` (in alto, per la tastiera iPhone) con `TextButton`; controlli con `Form` + `validator`. `autofocus` resta (su iPhone non apre la tastiera, limite iOS).
- Data di inizio programmazione: **niente date future**. App in italiano.
- **Font Inter** (30/11): file `.ttf` nella cartella `fonts/` (Regular 400, Medium 500, SemiBold 600, Bold 700, da rsms/inter v4.1, licenza OFL in `fonts/Inter-LICENSE.txt`), dichiarati in `pubspec.yaml` e attivati con `fontFamily: 'Inter'` in `tema.dart`. Scartato `google_fonts`: pacchetto in più e scarica il font da internet (problema offline sulla PWA).
- **Colore selezione** (30/11): `secondaryContainer` = verde chiaro, `onSecondaryContainer` = verde scuro in `tema.dart` (prima Flutter usava un azzurro #03DAC6 per giorno selezionato, +, voto 1–5, No/Sì).
- **Check-in, aspetto** (30/11): voto 1–5 scelto = verde pieno (`coloreAccento`) con testo bianco, come "Salva check-in" (i testi usano `TextStyle` senza colore, così ereditano il bianco). No/Sì = `CupertinoSlidingSegmentedControl` (binario grigio `coloreBordo`, riquadro bianco che scorre), etichette con `_etichettaInterruttore` (scelta = scura grassetto, altra = grigia). Bordi FilterChip: `outlineVariant: coloreBordo` nel tema.
- **Giorni della Scheda su iPhone stretti** (30/11): provati a 320/375/390 con 2–7 giorni e nomi lunghi, nessuno sforamento. A 320 (iPhone SE 1ª gen.) i nomi lunghi vanno a capo a metà parola: lasciato così.
- **Reactive Forms** (30/11): valutati per le checkbox di Da fare e **scartati** (stesso risultato visivo e funzionale, più complessità, dati in due copie). Si resta con `Checkbox` + `setState`. Nota: il git di Matteo è la 2.15, niente `git switch`: usare `git checkout -b`.
- Salvataggio: `shared_preferences` + JSON. Dati di esempio rimossi: si parte da una scheda vuota.
- **Progressione dei carichi** (27/11): la **scheda** contiene il **carico attuale**; il **diario degli allenamenti** è lo storico (classe `AllenamentoFatto`: data, nome del giorno, esercizi con i kg davvero usati, riusa `Esercizio`; etichetta `'diario'`). In Oggi "Segna come fatto" apre una finestra con i kg **precompilati** → Salva = riga nel diario + carichi aggiornati nella scheda. Il diario dice anche **quale giorno tocca** (A → B → C → A), "fatto oggi" e alimenta **Progressi**. ~~Il diario non si mostra~~ → **cambiato il 30/11**, vedi sotto "Diario e Progressi". Scartati i carichi pianificati settimana per settimana; progressione automatica rimandata (al massimo un consiglio).
- **Diario e Progressi** (30/11, sostituisce in parte la decisione del 27/11):
  - la **scheda è fissa**: serie e ripetizioni non cambiano mai con gli allenamenti fatti; **solo i kg** aggiornano la scheda, e **solo se salgono** (regola A, scelta da Matteo il 30/11): se un giorno fa meno, resta nel diario ma l'obiettivo non scende; per abbassarlo davvero lo cambia a mano nella sezione Scheda. Scartata la B (scheda che segue i kg anche in giù: un giorno storto abbasserebbe l'obiettivo);
  - in **Oggi** la card "Allenamento di oggi" mostra **sempre l'obiettivo del piano** (serie × ripetizioni + kg della scheda), mai le ripetizioni fatte;
  - "cosa ho fatto l'ultima volta" si vede **solo** nella finestra "Segna come fatto" (riga grigia) e in Progressi (dettaglio di ogni allenamento);
  - il diario registra cosa è stato fatto **davvero**: classe nuova **`EsercizioFatto`** (nome, kg, ripetizioni previste dal piano, `List<int>` ripetizioni fatte, una per serie, es. `[6, 5, 4]`); `AllenamentoFatto.esercizi` diventa `List<EsercizioFatto>`. Il diario è ancora vuoto: cambiare il formato ora non costa niente;
  - finestra "Segna come fatto": per ogni esercizio nome + "3 × 6", riga grigia **"Ultima volta: 62,5 kg · 6-5-4"** (dall'ultimo allenamento nel diario con quell'esercizio), campo **Kg** precompilato dalla scheda e campo unico **Ripetizioni** precompilato col piano ("6-6-6"), da cambiare solo se diverso ("6-5-4");
  - **Progressi**: trend generale (es. grafico dello squat) **e** elenco degli allenamenti fatti, ognuno toccabile per vedere il dettaglio (esercizi, kg, ripetizioni per serie). Quindi il diario ora **si mostra**, ma solo in Progressi;
  - scartati: un campo per ogni serie (troppe caselle su iPhone); diario con le sole ripetizioni del piano (non sapresti cosa hai fatto davvero).
- **Check-in** (28–29/11):
  - elenco salvato, **uno per giorno**; storico **mai mostrato** all'utente (serve alle regole; in Progressi al massimo un numero tipo "Indolenzimento: 3 giorni di fila");
  - si fa **una volta al giorno e non si modifica**: dopo il salvataggio card compatta + "Visualizza check-in" (finestra: data, etichette grigie maiuscole, riquadro verde chiaro con cerchio verde e voto bianco + nome + "livello di energia, da 1 a 5", muscoli come `Chip` arancio chiaro o "✓ Nessun dolore", `scrollable: true`);
  - scala **livello di energia**: Molto basso, Basso, Medio, Buono, Ottimo (domanda "Come ti senti oggi?" invariata; scartate "Recupero percepito" e "Prontezza");
  - "Sì" ai dolori richiede almeno un muscolo;
  - **sensazione** (stanchezza generale) → solo il consiglio di oggi; **dolori** → scarico caso (b) + consiglio sui muscoli. **Opzione A**: la stanchezza ripetuta NON porta allo scarico. Soglie in `lib/regole.dart`; l'app suggerisce soltanto.
- **Struttura di Oggi** (29/11), dall'alto: 1) **Check-in** (sempre la prima cosa); 2) **Promemoria esame** sempre visibile, una riga: oggi → "Oggi: esame di X — in bocca al lupo!" (arancio); entro 7 giorni → "Esame di X tra N giorni (giorno data): concentrati sullo studio" (arancio); più avanti → "Prossimo esame: X, giovedì 12 dicembre" (grigio); nessuno → "Nessun esame in programma" (grigio). Gli esami non toccano mai l'allenamento; 3) **Da fare**; 4) **Allenamento di oggi** con il **consiglio dentro** (riga in evidenza) e "Segna come fatto".
- **Da fare** (29/11): lista **persistente**; spuntata = barrata fino a fine giornata, sparisce il giorno dopo; + apre una finestra; ✕ elimina **senza conferma**; niente scadenze/priorità.

### Concetti Dart/Flutter già spiegati
`ListView`/`children`, widget e `child`, `const`, `final` vs `var`, collection `for`/`if`/`if-else`, spread `...[ ]`, `Card`, `Padding`, `EdgeInsets` (`all`, `only`, `symmetric`), `Column`, `Row`, `Expanded`, `crossAxisAlignment`, `mainAxisSize`, `SizedBox`, `Divider`, `Container` + `BoxDecoration` (colore, `borderRadius`, `BoxShape.circle`), interpolazione, `style` + `copyWith` + `?.`, `textAlign`, `maxLines`, `letterSpacing`, `TextDecoration.lineThrough`, getter (anche corti con `=>`), `if`/`else`/`==`/`!=`/`||`/`&&`/`!`/`return`, `? :`, `switch` con `=>`, `setState`, liste (`add`, `addAll`, `remove`, `removeWhere`, `indexOf`, `lista[i] = x`, `length - 1`, `.first`, `toList`, `join`), `Set` (`add`, `remove`, `contains`, `clear`), `required`, parametri facoltativi `[ ]`, tipi con `?`, `null`, `??`, `!`, metodi `void`, funzioni/metodi che restituiscono `String` o `Widget`, passare funzioni (`VoidCallback`, `() => f(x)`), `showDialog`/`AlertDialog` (`alignment`, `scrollable`), `Navigator.pop`, `TextField`/`TextFormField` (`onChanged`, `initialValue`, `keyboardType`, `textCapitalization`), `Form`/`GlobalKey`/`validator`/`validate()`, `tryParse`, `replaceAll`, `trim`, `isEmpty`/`isNotEmpty`, `InkWell`, `clipBehavior`, `IconButton` (`.filledTonal`, `tooltip`, `visualDensity`), `styleFrom` (`TextButton`, `SegmentedButton`), tema (`segmentedButtonTheme`), `colorScheme`, `StatefulBuilder`, `async`/`await`/`Future`, `showDatePicker`, `DateTime`, `bool`, `SegmentedButton` (`<int>`, `<bool>`, `emptySelectionAllowed`, label con `Column`), `Wrap`, `FilterChip`, `Chip`, `Checkbox`, `Map<String, dynamic>`, JSON (`jsonEncode`/`jsonDecode`, `toJson`/`fromJson`, `factory`, `as`), `try/catch`, `initState`, `SnackBar`, pulsante disattivato con `onPressed: null`.
Spiegati solo di sfuggita: `num`/`toDouble()`, `WidgetsFlutterBinding.ensureInitialized()`.

---

## 3. Prossimi passi

### ▶ Adesso: diario + "Segna come fatto" + quale giorno tocca (sezione Oggi)
- ✓ **D1** classe `AllenamentoFatto` in `lib/diario.dart` (committata).
- **D1-bis** classe `EsercizioFatto` in `lib/diario.dart` (nome, `carico`, `ripetizioniPreviste`, `List<int> ripetizioniFatte`, JSON) e `AllenamentoFatto.esercizi` → `List<EsercizioFatto>`. Concetto nuovo: lista di `int` nel JSON.
- **D2** `caricaDiario`/`salvaDiario` in `archivio.dart` (etichetta `'diario'`, import `diario.dart`); `List<AllenamentoFatto> elencoDiario = [];` in `schermata_oggi.dart` dopo `elencoDaFare` (+ import `diario.dart`); in `main()` `elencoDiario = await caricaDiario();` prima di `runApp`. Spiegazione già data il 30/11: si può riproporre uguale.
- **D3** pulsante "Segna come fatto" nella card Allenamento → finestra (per esercizio: "Ultima volta", Kg, Ripetizioni "6-6-6").
- **D4** Salva → riga nel diario (ripetizioni lette da "6-5-4" con `split('-')` + `int.tryParse`, controllo che i numeri siano tanti quante le serie) + kg aggiornati nella scheda **solo se maggiori** di quelli attuali (`salvaScheda`).
- **D5** giorno di oggi = quello dopo l'ultimo nel diario (giro A → B → C → A; se il giorno non esiste più, il primo); se c'è già una riga oggi → card "✓ Allenamento di oggi fatto".

### Poi: completare la sezione Oggi (ordine deciso)
2. **Consiglio** dentro la card Allenamento: regole "se... allora..." in `lib/regole.dart` (usa check-in di oggi + giorno di oggi).
3. **Calendario**: sezione per inserire gli esami (nome, data), salvati come il resto.
4. **Promemoria esame** in Oggi, tra check-in e Da fare (4 casi sopra).

### Più avanti
- **Progressi e scarico** (grafico squat, carico settimanale, **elenco degli allenamenti fatti con dettaglio**, card Scarico: fine programmazione / giorni di indolenzimento di fila).
- **Export/import JSON** (backup di scheda, diario, check-in, da fare): utile perché iOS può cancellare i dati del sito.
- `.claude/` (impostazioni locali di Claude Code) non va committata: proporre di aggiungerla a `.gitignore`.
- Sistemare `test/widget_test.dart`.
- **Allegato** foto/PDF della scheda originale (rimandato: spazio limitato sul web).
