# CLAUDE.md – Balance

Balance è l'app personale di Matteo (studente di Ingegneria Informatica, si allena in palestra e corre): organizza palestra e corsa in base al calendario degli esami e a come si sente ogni giorno. Progetto a tempo perso, senza scadenze, fatto per imparare.

## Stack
- Flutter (Dart), target **web** → PWA installata su **iPhone** da Safari ("Aggiungi alla schermata Home").
- Dati solo locali sul dispositivo (nessun backend per ora). Prevedere export/import JSON.
- Deploy: `flutter build web` + GitHub Pages (ricordare `--base-href /<nome-repo>/`).
- Tutto deve restare gratuito. Niente build native iOS/Android per ora.

## Comandi utili
- Avvio in sviluppo: `flutter run -d chrome`
- Test dall'iPhone (stessa WiFi): `flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080`, poi aprire `http://<IP-del-PC>:8080`
- Analisi e test: `flutter analyze`, `flutter test`
- Codice generato (freezed, json_serializable, drift): `dart run build_runner build --delete-conflicting-outputs`. I file `*.freezed.dart` e `*.g.dart` sono nel `.gitignore`: dopo un clone, o dopo aver cambiato i campi di una classe, va rilanciato.

## Funzioni (4 sezioni, barra di navigazione in basso)
1. **Oggi**: check-in "Come stai oggi?" → suggerimento su come impostare l'allenamento del giorno (dalla scheda) con motivazione; spunta dell'allenamento fatto con i dati essenziali; se manca circa una settimana a un esame, promemoria a concentrarsi sullo studio.
2. **Scheda**: scheda palestra inserita in modo strutturato (giorni → esercizi → serie, ripetizioni, carico), con durata della programmazione (settimane) e data di inizio, + eventuale foto/PDF allegato solo come riferimento.
3. **Calendario**: interno all'app, l'utente inserisce a mano le date degli esami (nessun collegamento a calendari esterni).
4. **Progressi e scarico**: andamento carichi e corse; settimana di scarico calcolata dalla scheda in tre casi: (a) fine della programmazione, (b) scelta dell'utente, (c) indolenzimento dello stesso muscolo per 4 volte. L'app propone, l'utente decide.

Logica a regole "se... allora..." leggibili e facili da modificare, **separate dalla UI**.
**Importante:** gli esami NON devono mai ridurre volume o intensità dell'allenamento; generano solo un promemoria sullo studio.
Ordine di costruzione: Scheda → Oggi → Calendario → Progressi e scarico.

## Grafica (approvata)
Riferimento: https://claude.ai/artifact/TBZUWAQA5rn7J1NQTNkHdN (4 schermate iPhone 390×844).
- Colori: principale `#0E7C66`, principale scuro `#0A5E4D`, sfondo `#F6F7F5`, card `#FFFFFF` con bordo `#E4E8E6`, testo `#17201D`, testo secondario `#5B6661`, verde chiaro `#E3F2EE`, promemoria esami sfondo `#FDF3E1` / testo `#8A5300`.
- Font: Inter. Titolo pagina 28 grassetto, titoli card 17 semibold, testo 14-15.
- Card con angoli arrotondati 20, padding 20, spazio tra blocchi 16; pulsanti alti almeno 48 con angoli 14.
- Barra di navigazione in basso (Material 3 `NavigationBar`): Oggi, Scheda, Calendario, Progressi.
- **Tema** chiaro o scuro, scelto dall'utente in Progressi (Auto/Chiaro/Scuro). I colori sopra sono quelli chiari; lo scuro è in stile Apple Fitness (sfondo nero, card `#1C1C1E`, verde `#2FD6A8`). Nei widget usare `context.colori` (`lib/comune/tema.dart`), mai colori fissi.
- **Oggi**: data + "Oggi"; check-in "Come ti senti oggi?" (scala 1-5), "Hai dolori muscolari?" Sì/No con scelta dei muscoli (fatto il check-in resta solo il cerchio con la spunta accanto al titolo); impegni del giorno; due riquadri affiancati, "Da fare" e prossimo esame con i giorni mancanti (arancio e "Concentrati sullo studio" negli ultimi 7 giorni); sotto l'allenamento di oggi.
- **Scheda**: settimana X di N con barra di avanzamento, selettore giorni A/B/C, elenco esercizi (serie × ripetizioni, kg), "+ Aggiungi esercizio", allegato scheda originale.
- **Calendario**: mese con esami evidenziati e oggi cerchiato, elenco "Prossimi esami", "+ Aggiungi esame".
- **Progressi**: allenamenti della settimana, settimane di programmazione, card Scarico (fine programmazione, giorni di indolenzimento di fila), grafico squat, tempi 5 km.

## Stile e responsive
- Semplice ed estetica: Material 3, un colore principale, card arrotondate, molto spazio.
- Deve funzionare su tutti gli iPhone: niente dimensioni fisse per i blocchi principali, `ListView` per lo scorrimento, `SafeArea`, larghezza massima ~500 centrata, testi dal `TextTheme`.
- Verificare su iPhone SE, iPhone 12 Pro (= iPhone 13 di Matteo) e iPhone 14 Pro Max (modalità dispositivo di Chrome).

## Come lavorare con me
- Rispondi **in italiano**.
- Voglio **imparare**: spiega le parti importanti del codice e il perché delle scelte. Se posso farlo da solo con un suggerimento, dammi prima il suggerimento.
- **Un passo alla volta**: modifiche piccole che posso provare subito. Non riscrivere o ristrutturare file interi senza chiedermelo.
- Prima di aggiungere un pacchetto (pub.dev) spiegami a cosa serve e se c'è un'alternativa più semplice.
- Codice semplice e leggibile prima di tutto; niente architetture complicate per un'app di questa dimensione.
- Se sto complicando troppo le cose o aggiungendo funzioni inutili, dimmelo.
- L'app non sostituisce un medico o un professionista dello sport.
