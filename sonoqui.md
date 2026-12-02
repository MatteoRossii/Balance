# sonoqui.md – Dove siamo arrivati

> **Per Claude:** leggi questo file all'inizio di ogni sessione, insieme a `CLAUDE.md`.
> Aggiornalo alla fine di ogni sessione (o quando Matteo lo chiede).
> Ultimo aggiornamento: **02/12/2026** (sera: aggiunta la **bozza in tempo reale**), ultimo commit `16e24f9 aggiornamento scheda in tempo reale` (già pushato: diario, blocchi di serie, riquadri). **La bozza in tempo reale (archivio, diario, main, schermata_oggi) è fatta ma NON ancora committata** (verificare con `git status`).
> **Sezione Scheda completata** (ora con **blocchi di serie**). Sezione **Oggi**: check-in ✓, Da fare ✓, **Allenamento di oggi completo ✓** (giorno che tocca, esercizi segnati **uno alla volta** con bozza, "Salva allenamento", diario, "Ultima volta", card "✓ fatto").
> **Ora: Consiglio** dentro la card Allenamento (vedi §3). Il diario è finito.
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
10. **Prima di dire che qualcosa non esiste o non è stato fatto, controlla il repo** (file, `.github/`, `git log`). Il 2/12 avevo dato per scontato che l'app non fosse pubblicata, ed era già online con GitHub Actions.
11. Per le decisioni di progetto proponi **una raccomandazione chiara** (con alternative scartate e il perché), poi chiedi conferma. Domande sempre in frasi complete.

---

## 2. Stato del codice

### File
- `lib/main.dart`
  - `main()` **`async`**: `WidgetsFlutterBinding.ensureInitialized()` → `caricaScheda()` (se non `null` diventa `schedaAttuale`) → `elencoCheckIn = await caricaCheckIn()` → `elencoDiario = await caricaDiario()` → `bozzaOggi = await caricaBozza()` → `elencoDaFare = await caricaDaFare()` + `removeWhere(!daMostrare(...))` → `runApp`. (Il commento sopra `elencoDaFare` è finito sotto la riga del diario: ritocco facoltativo.)
  - `MaterialApp`: tema, **italiano** (`flutter_localizations`).
  - `Navigazione`: `Scaffold` (`resizeToAvoidBottomInset: false`), `NavigationBar` con 4 voci; `switch (_indiceSelezionato)`: 0 → `SchermataOggi`, 1 → `SchermataScheda`, `_` → testo segnaposto. (Commenti sopra lo `switch` ancora vecchi: ritocco facoltativo.)
- `pubspec.yaml` – dipendenze `shared_preferences`, `flutter_localizations`; sezione `fonts` (Inter, 4 spessori in `fonts/`).
- `lib/tema.dart` – colori (`coloreAccento` #0E7C66, `coloreAccentoScuro`, `coloreSfondo`, `coloreCard`, `coloreBordo`, `coloreTesto`, `coloreTestoSecondario`, `coloreVerdeChiaro`, `colorePromemoriaSfondo`/`Testo`) e tema: `fontFamily: 'Inter'`; `colorScheme` con anche `secondaryContainer`/`onSecondaryContainer` e `outlineVariant`; card angoli 20 e `margin: EdgeInsets.zero`; `FilledButton` largo, alto 48, angoli 14; **`segmentedButtonTheme` angoli 14** (pulsanti a segmenti squadrati in tutta l'app).
- `lib/scheda.dart` – **`BloccoSerie`** (serie, ripetizioni, `carico`, `volume()`), **`Esercizio`** (`nome`, `List<BloccoSerie> blocchi`, `note` facoltativa, `volume()` = somma dei blocchi), `GiornoAllenamento`, `Scheda` (+ `settimanaCorrente`, `programmazioneFinita`), tutti con `toJson`/`factory fromJson`, campi `final`. **`Esercizio.fromJson` accetta anche il formato vecchio** (serie/ripetizioni/carico diretti → un blocco solo): i dati già sul telefono non si perdono.
- `lib/check_in.dart` – `CheckIn` (data senza ore, `sensazione` 1–5, `muscoliDoloranti` `List<String>`, getter `haDolori`, JSON) + funzione `stessoGiorno(a, b)`.
- `lib/da_fare.dart` – `Attivita` (`testo`, `DateTime? completataIl`, getter `fatta`, JSON) + regola `daMostrare(attivita, oggi)` (da fare, oppure spuntata oggi).
- `lib/diario.dart` – dati **e regole** del diario (importa `check_in.dart` e `scheda.dart`, mai schermate):
  - `BloccoFatto` (kg, `ripetizioniPreviste`, `List<int> ripetizioniFatte`), `EsercizioFatto` (nome, `List<BloccoFatto> blocchi`, getter `riassunto` = "40 kg · 8-8  +  30 kg · 12"), `AllenamentoFatto` (data, `nomeGiorno`, `List<EsercizioFatto>`). Tutti con JSON; `EsercizioFatto.fromJson` accetta anche il formato vecchio (un blocco solo).
  - **`BozzaAllenamento`** (data, `nomeGiorno`, `List<EsercizioFatto> fatti`, `conEsercizio(nuovo)` che restituisce una bozza NUOVA con l'esercizio aggiunto o sostituito, JSON): gli esercizi già segnati mentre ti alleni, in attesa del salvataggio finale.
  - Regole/funzioni: `bozzaDiOggi(bozza, giorno, oggi)` (la bozza vale solo se è di oggi e di quel giorno della scheda, altrimenti null), `formattaKg` (60.0 → "60"), `giornoDiOggi(scheda, diario)` (giro A → B → C → A; diario vuoto o giorno sparito → il primo), `allenamentoDiOggi(diario, oggi)`, `ultimaVolta(diario, nomeEsercizio)`, `leggiKg(testo)` (accetta la virgola), `leggiRipetizioni("6-5-4", serie)` (null se non sono tanti numeri quante le serie).
- `lib/dettaglio_esercizio.dart` – widget `DettaglioEsercizio(esercizio)`: nome, una riga per blocco ("2 × 8" a sinistra, "40 kg" a destra), nota in corsivo grigio. **Usato sia in Scheda sia nella card di Oggi** (aspetto identico, si cambia in un posto solo).
- `lib/archivio.dart` – `shared_preferences`, etichette `'scheda'`, `'checkin'`, `'dafare'`, `'diario'`: `schedaVuota()`, `caricaScheda`/`salvaScheda`, `caricaCheckIn`/`salvaCheckIn`, `caricaDaFare`/`salvaDaFare`, `caricaDiario`/`salvaDiario`, `caricaBozza`/`salvaBozza`/`cancellaBozza` (etichetta `'bozza'`) (liste vuote / `null` se niente o JSON rotto, con `try/catch`). Solo dati: **non importa mai file di schermate**.
- `lib/schermata_scheda.dart` – sezione Scheda (completa):
  - `_testoData`, `var schedaAttuale = schedaVuota()` (globale), `_aggiornaESalva(...)` da usare al posto di `setState` quando cambiano i dati.
  - `_CardAvanzamento` (settimana X di N, "dal 3/11/2026", matita → `_apriModuloProgrammazione`: durata + data con `StatefulBuilder` e `showDatePicker`, niente date future).
  - Giorni: `SegmentedButton` + `+` (`_apriModuloGiorno`), matita sul tipo (modifica/elimina giorno).
  - Esercizi: card toccabili (mostrano `DettaglioEsercizio`) → `_apriModuloEsercizio` (aggiungi/modifica/elimina con conferma): **nome**, poi per ogni **blocco** una riga con Serie / Rip. / Kg (intestazione "Blocco N" + cestino solo se i blocchi sono più di uno), "Aggiungi blocco di serie", **Note (facoltative)**. `StatefulBuilder` + `scrollable: true`; i testi si tengono in una classe privata `_BloccoInModifica`; `ObjectKey` sulle righe così togliere un blocco non scambia i testi. Finestre sempre `AlertDialog` con `alignment: Alignment.topCenter`.
- `lib/schermata_oggi.dart` – sezione Oggi (`StatefulWidget`):
  - In cima al file: `_nomiGiorni`, `_nomiMesi`, `_dataEstesa`; `_nomiSensazioni` = Molto basso, Basso, Medio, Buono, Ottimo; `_muscoli` (10); variabili globali `elencoCheckIn`, `elencoDaFare`, `elencoDiario`, `BozzaAllenamento? bozzaOggi`.
  - Import anche `cupertino.dart` (interruttore No/Sì), `scheda.dart` e `schermata_scheda.dart` (per `schedaAttuale`).
  - Stato: `int? _sensazione`, `bool _dolori`, `Set<String> _muscoliDoloranti`, `CheckIn? _checkInOggi` (cercato in `initState`).
  - Metodi: `_mostraCheckIn()` (finestra sola lettura curata), getter `_puoiSalvare`, `_salvaCheckIn()`, `_apriAggiungiAttivita()`, `_cambiaSpunta(attivita, spuntata)`, `_etichettaInterruttore(testo, scelta, testi)`, `Widget _cardDaFare(testi)`.
  - **Ordine nella `ListView`**: data (grigia) → "Bentornato in Balance" → **check-in** (`if (_checkInOggi != null)` card compatta "✓ Check-in di oggi fatto" + "Visualizza check-in", `else` modulo: 1–5 grandi con numero + nome dentro; riga "Hai dolori muscolari?" con interruttore No/Sì **a destra**; se Sì `Wrap` di `FilterChip` + avviso "Scegli almeno un muscolo"; "Salva check-in") → **Da fare** (`_cardDaFare`) → **Allenamento di oggi**: se `allenamentoDiOggi(...)` non è null → `_CardAllenamentoFatto` ("✓ Allenamento di oggi fatto" + nome del giorno), altrimenti `_CardAllenamento(giorno: giornoOggi, bozza: bozzaDiOggi(bozzaOggi, giornoOggi, ...), onCambiato: () => setState(() {}))`.
  - `_CardAllenamento` (StatelessWidget in fondo al file), **allenamento in tempo reale**: titolo, "Giorno A · Upper" + a destra "2 di 3 fatti" (appena ne hai segnato uno), una **riga toccabile per esercizio** (`InkWell`): ancora da fare → piano (`DettaglioEsercizio`) + freccia; già segnato → "40 kg · 8-8-7" + spunta verde. Toccando si apre `_apriEsercizio` (finestra per UN esercizio: note, "Ultima volta", per ogni blocco "serie × rip" + campi **Kg** e **Ripetizioni** "6-6-6", precompilati dal piano o dai valori già segnati se lo stai correggendo); **"Fatto"** controlla i dati (errore rosso nella finestra, niente viene segnato), aggiunge l'esercizio alla bozza e **la salva subito** (`salvaBozza`). In fondo **"Salva allenamento"** (disattivato finché non hai segnato almeno un esercizio, con la scritta "Tocca un esercizio quando l'hai finito."): se mancano esercizi chiede conferma ("Mancano degli esercizi… Salva comunque"), poi `_salvaAllenamento`: riga nel diario con i soli esercizi segnati (nell'ordine della scheda) → kg della scheda aggiornati blocco per blocco **solo se saliti** (esercizi non segnati o con blocchi cambiati: invariati) → `bozzaOggi = null` + `cancellaBozza()` → SnackBar. Il `ScaffoldMessenger` si prende PRIMA, perché dopo il salvataggio la card sparisce. Un allenamento già salvato in diario **non si corregge** (finché non salvi puoi riaprire e correggere ogni esercizio).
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
- **Blocchi di serie** (2/12): un esercizio ha una **lista di blocchi** (serie × ripetizioni @ kg) invece di un solo carico: serve per back-off, dropset, piramidi (es. T-bar: 2 × 8 a 40 kg + 1 × 12 a 30 kg). Un esercizio normale = un blocco. Scartati: una riga per ogni singola serie (troppo noioso per 4 × 8) e un "secondo carico" facoltativo (toppa, si rompe con 3 pesi). **Superset e dropset non sono modellati**: basta il campo **Note** a testo libero (es. "superset con curl"). Regola dei kg: ogni blocco sale nella scheda solo se i kg fatti sono maggiori, mai scende. Compatibilità: i dati vecchi (un solo blocco) si convertono da soli in lettura.
- **Allenamento in tempo reale** (2/12, richiesta di Matteo: in palestra segna ogni esercizio appena finito, non tutto alla fine): una **bozza** salvata sul telefono a ogni esercizio (serve perché l'iPhone si blocca / Safari può ricaricare la pagina), valida **solo per oggi e per quel giorno della scheda**; alla fine "Salva allenamento". Se mancano esercizi **si salva lo stesso** quelli segnati (con conferma; scelta di Matteo): i mancanti non vanno nel diario e i loro kg non cambiano. Scartati: tenere aperta la finestra grande per tutto l'allenamento (un tocco fuori la chiude) e salvare ogni esercizio direttamente nel diario (confonde "fatto oggi" e le correzioni). Limite noto: la bozza lega gli esercizi per **nome** (due esercizi con lo stesso nome nello stesso giorno verrebbero scambiati).
- **Pulsante "Salva check-in" sempre verde** (2/12): anche disattivato (`disabledBackgroundColor: coloreAccento`, testo bianco), per dare colore all'app; non si può comunque premere finché il check-in è incompleto. Scartata per ora l'idea di un verde più chiaro per lo stato disattivato.
- **Pubblicazione** (scoperta il 2/12): c'è già `.github/workflows/deploy.yml` (GitHub Actions): a ogni `git push` su `main` fa `flutter build web --release --base-href /Balance/` e pubblica su GitHub Pages (link atteso `https://matteorossii.github.io/Balance/`, non verificato). Matteo ha già l'app sulla Home dell'iPhone. **Le modifiche arrivano sul telefono solo dopo commit + push** (1-2 minuti di build). I dati dell'app sono legati all'indirizzo: cambiare hosting/indirizzo = ripartire da zero, per questo serve l'export/import JSON. Vercel/Netlify non usati (per un'app statica non servono).
- Salvataggio: `shared_preferences` + JSON. Dati di esempio rimossi: si parte da una scheda vuota.
- **Progressione dei carichi** (27/11): la **scheda** contiene il **carico attuale**; il **diario degli allenamenti** è lo storico (classe `AllenamentoFatto`: data, nome del giorno, esercizi con i kg davvero usati, riusa `Esercizio`; etichetta `'diario'`). In Oggi "Segna come fatto" apre una finestra con i kg **precompilati** → Salva = riga nel diario + carichi aggiornati nella scheda. Il diario dice anche **quale giorno tocca** (A → B → C → A), "fatto oggi" e alimenta **Progressi**. ~~Il diario non si mostra~~ → **cambiato il 30/11**, vedi sotto "Diario e Progressi". Scartati i carichi pianificati settimana per settimana; progressione automatica rimandata (al massimo un consiglio).
- **Diario e Progressi** (30/11, sostituisce in parte la decisione del 27/11):
  - la **scheda è fissa**: serie e ripetizioni non cambiano mai con gli allenamenti fatti; **solo i kg** aggiornano la scheda, e **solo se salgono** (regola A, scelta da Matteo il 30/11): se un giorno fa meno, resta nel diario ma l'obiettivo non scende; per abbassarlo davvero lo cambia a mano nella sezione Scheda. Scartata la B (scheda che segue i kg anche in giù: un giorno storto abbasserebbe l'obiettivo);
  - in **Oggi** la card "Allenamento di oggi" mostra **sempre l'obiettivo del piano** (serie × ripetizioni + kg della scheda), mai le ripetizioni fatte;
  - "cosa ho fatto l'ultima volta" si vede **solo** nella finestra "Segna come fatto" (riga grigia) e in Progressi (dettaglio di ogni allenamento);
  - il diario registra cosa è stato fatto **davvero**: `EsercizioFatto` con un `BloccoFatto` per blocco (kg, ripetizioni previste, `List<int>` ripetizioni fatte, una per serie, es. `[6, 5, 4]`) — **fatto il 2/12**;
  - finestra "Segna come fatto": per ogni esercizio nome, riga grigia **"Ultima volta: 62,5 kg · 6-5-4"** (dall'ultimo allenamento nel diario con quell'esercizio; con più blocchi "40 kg · 8-8  +  30 kg · 12"), poi **per ogni blocco** campo **Kg** precompilato dalla scheda e campo unico **Ripetizioni** precompilato col piano ("6-6-6"), da cambiare solo se diverso ("6-5-4") — **fatto il 2/12**; dalla sera del 2/12 la finestra è **una per esercizio** (vedi "Allenamento in tempo reale");
  - **Progressi**: trend generale (es. grafico dello squat) **e** elenco degli allenamenti fatti, ognuno toccabile per vedere il dettaglio (esercizi, kg, ripetizioni per serie). Quindi il diario ora **si mostra**, ma solo in Progressi;
  - scartati: un campo per ogni serie (troppe caselle su iPhone); diario con le sole ripetizioni del piano (non sapresti cosa hai fatto davvero).
- **Check-in** (28–29/11):
  - elenco salvato, **uno per giorno**; storico **mai mostrato** all'utente (serve alle regole; in Progressi al massimo un numero tipo "Indolenzimento: 3 giorni di fila");
  - si fa **una volta al giorno e non si modifica**: dopo il salvataggio card compatta + "Visualizza check-in" (finestra: data, etichette grigie maiuscole, riquadro verde chiaro con cerchio verde e voto bianco + nome + "livello di energia, da 1 a 5", muscoli come `Chip` arancio chiaro o "✓ Nessun dolore", `scrollable: true`);
  - scala **livello di energia**: Molto basso, Basso, Medio, Buono, Ottimo (domanda "Come ti senti oggi?" invariata; scartate "Recupero percepito" e "Prontezza");
  - "Sì" ai dolori richiede almeno un muscolo;
  - **sensazione** (stanchezza generale) → solo il consiglio di oggi; **dolori** → scarico caso (b) + consiglio sui muscoli. **Opzione A**: la stanchezza ripetuta NON porta allo scarico. Soglie in `lib/regole.dart`; l'app suggerisce soltanto.
- **Struttura di Oggi** (29/11), dall'alto: 1) **Check-in** (sempre la prima cosa); 2) **Promemoria esame** sempre visibile, una riga: oggi → "Oggi: esame di X — in bocca al lupo!" (arancio); entro 7 giorni → "Esame di X tra N giorni (giorno data): concentrati sullo studio" (arancio); più avanti → "Prossimo esame: X, giovedì 12 dicembre" (grigio); nessuno → "Nessun esame in programma" (grigio). Gli esami non toccano mai l'allenamento; 3) **Da fare**; 4) **Allenamento di oggi** con il **consiglio dentro** (riga in evidenza) e "Segna come fatto".
- **Da fare** (29/11): lista **persistente**; spuntata = **solo grigia, senza barra** (barra tolta il 2/12 su richiesta di Matteo) fino a fine giornata, sparisce il giorno dopo; + apre una finestra; ✕ elimina **senza conferma**; niente scadenze/priorità.

### Concetti Dart/Flutter già spiegati
`ListView`/`children`, widget e `child`, `const`, `final` vs `var`, collection `for`/`if`/`if-else`, spread `...[ ]`, `Card`, `Padding`, `EdgeInsets` (`all`, `only`, `symmetric`), `Column`, `Row`, `Expanded`, `crossAxisAlignment`, `mainAxisSize`, `SizedBox`, `Divider`, `Container` + `BoxDecoration` (colore, `borderRadius`, `BoxShape.circle`), interpolazione, `style` + `copyWith` + `?.`, `textAlign`, `maxLines`, `letterSpacing`, `TextDecoration.lineThrough`, getter (anche corti con `=>`), `if`/`else`/`==`/`!=`/`||`/`&&`/`!`/`return`, `? :`, `switch` con `=>`, `setState`, liste (`add`, `addAll`, `remove`, `removeWhere`, `indexOf`, `lista[i] = x`, `length - 1`, `.first`, `toList`, `join`), `Set` (`add`, `remove`, `contains`, `clear`), `required`, parametri facoltativi `[ ]`, tipi con `?`, `null`, `??`, `!`, metodi `void`, funzioni/metodi che restituiscono `String` o `Widget`, passare funzioni (`VoidCallback`, `() => f(x)`), `showDialog`/`AlertDialog` (`alignment`, `scrollable`), `Navigator.pop`, `TextField`/`TextFormField` (`onChanged`, `initialValue`, `keyboardType`, `textCapitalization`), `Form`/`GlobalKey`/`validator`/`validate()`, `tryParse`, `replaceAll`, `trim`, `isEmpty`/`isNotEmpty`, `InkWell`, `clipBehavior`, `IconButton` (`.filledTonal`, `tooltip`, `visualDensity`), `styleFrom` (`TextButton`, `SegmentedButton`), tema (`segmentedButtonTheme`), `colorScheme`, `StatefulBuilder`, `async`/`await`/`Future`, `showDatePicker`, `DateTime`, `bool`, `SegmentedButton` (`<int>`, `<bool>`, `emptySelectionAllowed`, label con `Column`), `Wrap`, `FilterChip`, `Chip`, `Checkbox`, `Map<String, dynamic>`, JSON (`jsonEncode`/`jsonDecode`, `toJson`/`fromJson`, `factory`, `as`), `try/catch`, `initState`, `SnackBar`, pulsante disattivato con `onPressed: null`, `disabledBackgroundColor`, `TextEditingController` (`text:`), `for` con contatore `for (var i = 0; ...)`, liste dentro liste (`lista[i][j]`), `List.filled`, `%` (resto della divisione), `ObjectKey`, funzione locale dentro un metodo (anche con valore di ritorno `Widget`) (`campiBlocco`), `final` assegnato in `if/else`, oggetti immutabili che restituiscono una copia (`conEsercizio`), `shared_preferences.remove`, compatibilità del JSON vecchio (`containsKey`, `?? ''`).
Spiegati solo di sfuggita: `num`/`toDouble()`, `WidgetsFlutterBinding.ensureInitialized()`.

---

## 3. Prossimi passi

### ✓ Fatto il 2/12: diario + blocchi di serie
D1-bis, D2, D3, D4, D5 e i blocchi di serie (vedi §2). Provati con test temporanei (320 e 390 di larghezza), poi cancellati.
**Dopo (sera 2/12):** aggiunti anche i riquadri per esercizio nella finestra e la **bozza in tempo reale** (vedi §2). Tutto provato con test temporanei (320/390, anche "riapertura app" a metà allenamento), poi cancellati.
**Da fare subito:** commit + push della bozza (`git add lib sonoqui.md` / `git commit -m "allenamento in tempo reale con bozza"` / `git push`), poi controllare l'app sull'iPhone dopo la build (1-2 minuti): provare un allenamento vero in palestra con lo schermo che si blocca tra un esercizio e l'altro.

### ▶ Adesso: completare la sezione Oggi (ordine deciso)
1. **Consiglio** dentro la card Allenamento: regole "se... allora..." in `lib/regole.dart` (usa check-in di oggi + giorno di oggi).
2. **Calendario**: sezione per inserire gli esami (nome, data), salvati come il resto.
3. **Promemoria esame** in Oggi, tra check-in e Da fare (4 casi sopra).

### Più avanti
- **Progressi e scarico** (grafico squat, carico settimanale, **elenco degli allenamenti fatti con dettaglio**, card Scarico: fine programmazione / giorni di indolenzimento di fila).
- **Export/import JSON** (backup di scheda, diario, check-in, da fare): utile perché iOS può cancellare i dati del sito. **Proposto a Matteo di anticiparlo prima di Progressi**, non ancora deciso: l'app è già in uso sul telefono e il diario cresce.
- **Correggere un allenamento già salvato in diario** (finché non premi "Salva allenamento" invece si può): da valutare.
- Nota per Progressi: la settimana di un allenamento si ricava dalla **data di inizio** della scheda; se Matteo cambia data o durata, le settimane dei vecchi allenamenti si spostano.
- `.claude/` (impostazioni locali di Claude Code) non va committata: proporre di aggiungerla a `.gitignore`.
- Sistemare `test/widget_test.dart`.
- **Allegato** foto/PDF della scheda originale (rimandato: spazio limitato sul web).
