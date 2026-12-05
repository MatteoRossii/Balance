# Balance – Regole della logica (check-in, scarico, energia)

Questo file descrive **come Balance decide** cosa suggerire all'utente. È la specifica da implementare in `lib/logic/`.
Leggilo prima di scrivere o modificare qualsiasi codice che riguardi check-in, scheda, scarico o progressi.

---

## 0. Principi generali

1. **Balance suggerisce, non impone.** Ogni regola produce una *proposta* che l'utente può accettare o rifiutare. Niente viene modificato nella scheda senza conferma.
2. **Gli esami non modificano mai l'allenamento.** Generano solo un promemoria sullo studio (vedi § 6).
3. **L'energia di un singolo giorno non modifica mai l'allenamento.** Conta solo come andamento, insieme alla prestazione (vedi § 4).
4. **Le soglie sono valori predefiniti ragionevoli, non verità scientifiche.** Sono tutte configurabili (vedi § 7). La ricerca sullo scarico è ancora limitata: i valori seguono la pratica più diffusa tra atleti e coach.
5. **Balance è un'app generica.** Non fa diagnosi e non gestisce situazioni mediche: nei casi di dolore anomalo si limita a suggerire di consultare un professionista (vedi § 5).
6. **Uno scarico alla volta.** Se uno scarico è già attivo, o ne è previsto uno entro 7 giorni, nessuna regola ne propone un altro.

---

## 1. Dati necessari

### 1.1 Muscoli
Elenco fisso (stessi nomi usati nel check-in):
`Petto, Schiena, Spalle, Bicipiti, Tricipiti, Addome, Quadricipiti, Femorali, Glutei, Polpacci`

### 1.2 Esercizio (nella scheda)
| Campo | Tipo | Note |
|---|---|---|
| `nome` | testo | |
| `muscoli` | lista di muscoli | muscoli principali coinvolti (es. Squat → Quadricipiti, Glutei). Obbligatorio: serve alle regole § 3 |
| `multiarticolare` | bool | true per squat, panca, stacco, trazioni, rematore, military press… |
| `principale` | bool | true per gli esercizi su cui si misura la prestazione (§ 4). Predefinito = `multiarticolare` |
| `serie`, `ripetizioni`, `carico` | numeri | carico in kg |

### 1.3 Programmazione
| Campo | Tipo | Note |
|---|---|---|
| `dataInizio` | data | |
| `durataSettimane` | intero | predefinito **6** |
| `giorni` | lista | ogni giorno ha un nome (A, B, C…) e una lista di esercizi |

### 1.4 Check-in (uno al giorno, facoltativo)
| Campo | Tipo | Note |
|---|---|---|
| `data` | data | |
| `energia` | intero 1–5 | 1 Distrutto, 2 Stanco, 3 Normale, 4 Bene, 5 Al top |
| `indolenzimento` | lista di muscoli | può essere vuota |
| `doloreAnomalo` | lista di muscoli/zone | può essere vuota. Fitta, dolore articolare, gonfiore |

### 1.5 Seduta registrata (quando l'utente segna "Fatto")
| Campo | Tipo | Note |
|---|---|---|
| `data` | data | |
| `giorno` | riferimento al giorno della scheda | |
| `serieFatte` | lista | per ogni serie: esercizio, kg, ripetizioni effettive |
| `diScarico` | bool | true se la seduta è avvenuta durante una settimana di scarico |

---

## 2. Regola 1 · Scarico pianificato (fine programmazione)

**Quando:** finite le `durataSettimane` settimane dalla `dataInizio`, la settimana successiva è di scarico. Balance lo mostra in anticipo (in Progressi: "Fine programmazione tra X settimane").

**Come si calcola la settimana di scarico** (vale anche per gli scarichi delle regole 2 e 3):

| Variabile | Regola | Predefinito |
|---|---|---|
| Esercizi | invariati | – |
| Giorni di allenamento | invariati | – |
| Serie | `max(1, ceil(serie × fattoreSerie))` | `fattoreSerie = 0.5` |
| Ripetizioni | invariate | – |
| Carico esercizi multiarticolari | `arrotonda(carico × fattoreCarico, passoCarico)` | `fattoreCarico = 0.9`, `passoCarico = 2.5 kg` |
| Carico esercizi monoarticolari | invariato | – |
| Sforzo | messaggio: "fermati 3–4 ripetizioni prima del cedimento" | – |

Esempio: Squat 4 × 6 a 100 kg → scarico 2 × 6 a 90 kg. Curl 3 × 10 a 35 kg → 2 × 10 a 35 kg.

Dopo la settimana di scarico l'utente sceglie se ripartire con la stessa scheda (nuova `dataInizio`) o inserirne una nuova. I contatori della regola 2 si azzerano.

**Motivazione:** nella pratica degli atleti di forza e fisico lo scarico dura circa una settimana, ogni 5–6 settimane in media; si riducono serie e ripetizioni, il carico e lo sforzo, mentre esercizi e frequenza restano gli stessi.

---

## 3. Regola 2 · Scarico per indolenzimento persistente

**Idea:** l'indolenzimento dopo l'allenamento è normale (picco tra 24 e 72 ore, sparisce entro circa 7 giorni) e **non** va contato. Il segnale utile è che il muscolo sia **ancora indolenzito il giorno in cui deve essere riallenato**: significa che non recupera tra una seduta e l'altra.

**Contatore per muscolo:** `contatore[M]`, inizialmente 0.

**Aggiornamento**, solo nei giorni in cui:
- c'è un check-in, **e**
- l'allenamento previsto quel giorno contiene almeno un esercizio che coinvolge il muscolo M.

In quei giorni:
- se M è in `indolenzimento` → `contatore[M] += 1`
- se M **non** è in `indolenzimento` → `contatore[M] = 0` (ha recuperato)

Nei giorni senza check-in o senza esercizi per M, il contatore non cambia.

**Attivazione:**
- se `contatore[M] >= sogliaIndolenzimento` (predefinito **3**) → proponi **scarico mirato**: per 7 giorni si applica la tabella del § 2 **solo agli esercizi che coinvolgono M**; il resto della scheda resta invariato.
- se, entro una finestra di **14 giorni**, la soglia viene raggiunta da **2 o più muscoli diversi** → proponi **scarico totale** (tabella del § 2 su tutta la scheda per 7 giorni).

**Dopo uno scarico** (mirato o totale) i contatori dei muscoli coinvolti tornano a 0.

Esempio: Quadricipiti allenati lunedì e giovedì. Check-in lun 1: quad. indolenziti (1). Gio 4: indolenziti (2). Lun 8: indolenziti (3) → proposta di scarico mirato su squat, affondi, ecc. Se invece giovedì 4 non erano indolenziti, il contatore tornava a 0.

---

## 4. Regola 3 · Energia + prestazione (fatica accumulata)

**Idea:** l'energia percepita in un singolo giorno è poco affidabile (si può essere stanchi e allenarsi benissimo). Le misure soggettive sono utili come **andamento**, e diventano un segnale solo se **concordano con un calo reale della prestazione**.

### 4.1 Prestazione: forza massima stimata (1RM stimato)
Per ogni serie di un esercizio `principale`, con `kg` e `rip` effettivi (solo serie con 1 ≤ rip ≤ 12):

```
e1RM = kg × (1 + rip / 30)        // formula di Epley
```

Valore della seduta per quell'esercizio = **massimo e1RM** tra le sue serie.
Le sedute con `diScarico = true` sono **escluse** da tutti i calcoli di prestazione.

**Esercizio in calo:** le ultime **2** sedute dell'esercizio hanno entrambe un e1RM inferiore di almeno **2,5%** al miglior e1RM delle **4** sedute precedenti.
(servono almeno 6 sedute valide di quell'esercizio, altrimenti non si valuta)

**Prestazione in calo:** almeno **2** esercizi principali in calo, oppure **1** se la scheda ha un solo esercizio principale.

### 4.2 Energia: andamento rispetto alla propria media
```
mediaRecente = media energia degli ultimi 7 giorni con check-in
mediaBase    = media energia degli ultimi 28 giorni con check-in (esclusi i giorni di scarico)
energiaBassa = mediaRecente <= mediaBase - 0.5
```
Si valuta solo se ci sono almeno **10** check-in negli ultimi 28 giorni e almeno **3** negli ultimi 7.

### 4.3 Attivazione
- `prestazione in calo` **e** `energiaBassa` → proponi **scarico totale** (§ 2).
- Solo uno dei due → nessuna proposta (al massimo un'informazione in Progressi).
- Energia bassa nel check-in del giorno → **nessuna modifica**. Messaggio facoltativo: "Ti senti stanco: fai un riscaldamento più lungo e decidi in base alle prime serie."

### 4.4 Statistica in Progressi
Riquadro informativo: confronto tra prestazione nei giorni con energia ≤ 2 e negli altri giorni (es. "Nei giorni in cui eri stanco, 7 sedute su 10 sono andate in linea o sopra la tua media"). Serve all'utente per capire quanto l'energia conta per lui.

---

## 5. Dolore anomalo

Se nel check-in l'utente segnala `doloreAnomalo` (fitta, dolore articolare, gonfiore) su uno o più muscoli/zone:
- **nessun calcolo di scarico** e il dolore anomalo **non** incrementa i contatori del § 3;
- messaggio: "Hai segnalato un dolore diverso dal normale indolenzimento. Evita gli esercizi che coinvolgono questa zona e, se il dolore persiste, consulta un medico o un fisioterapista.";
- nella schermata Oggi, gli esercizi che coinvolgono quella zona vengono evidenziati come "da valutare".

Balance non fa altro: non è uno strumento medico.

---

## 6. Esami

- Se manca **7 giorni o meno** a un esame → promemoria nella schermata Oggi: "Esame di [materia] tra X giorni: organizza bene lo studio."
- L'allenamento **non** viene modificato in nessun caso.

---

## 7. Parametri configurabili (valori predefiniti)

| Parametro | Predefinito | Regola |
|---|---|---|
| `durataSettimane` | 6 | § 2 |
| `fattoreSerie` | 0.5 | § 2 |
| `fattoreCarico` (multiarticolari) | 0.9 | § 2 |
| `passoCarico` | 2.5 kg | § 2 |
| `durataScaricoGiorni` | 7 | § 2, 3, 4 |
| `sogliaIndolenzimento` | 3 | § 3 |
| `finestraScaricoTotaleGiorni` | 14 | § 3 |
| `seduteCalo` | 2 | § 4.1 |
| `seduteRiferimento` | 4 | § 4.1 |
| `sogliaCaloPercentuale` | 2.5 % | § 4.1 |
| `ripMaxPerStima` | 12 | § 4.1 |
| `giorniEnergiaRecente` | 7 | § 4.2 |
| `giorniEnergiaBase` | 28 | § 4.2 |
| `differenzaEnergia` | 0.5 | § 4.2 |
| `giorniPromemoriaEsame` | 7 | § 6 |

Tutti raccolti in **una sola classe di configurazione** (es. `ConfigRegole`) con questi valori come default.

---

## 8. Note di implementazione

- Tutta la logica in `lib/logic/`, ad esempio:
  - `lib/logic/config_regole.dart` – parametri del § 7
  - `lib/logic/scarico.dart` – calcolo della settimana di scarico (§ 2)
  - `lib/logic/indolenzimento.dart` – contatori e regola 2 (§ 3)
  - `lib/logic/prestazione.dart` – e1RM, calo, energia (§ 4)
  - `lib/logic/suggerimenti.dart` – mette insieme tutto e restituisce le proposte del giorno
- **Funzioni pure**: ricevono i dati (scheda, check-in, sedute, data di oggi) e restituiscono un risultato. Niente widget, niente salvataggio, niente `DateTime.now()` dentro (la data si passa come parametro): così si possono testare.
- La UI chiama `suggerimenti.dart` e mostra il risultato; quando l'utente accetta uno scarico, la scheda della settimana viene sostituita dalla versione calcolata, **senza perdere la scheda originale**.
- Le date si confrontano per giorno (senza ore).

### Test da scrivere (in `test/logic/`)
1. Squat 4 × 6 × 100 kg multiarticolare → scarico 2 × 6 × 90 kg; Curl 3 × 10 × 35 → 2 × 10 × 35; esercizio da 1 serie → resta 1 serie.
2. Arrotondamento carico: 87 kg × 0.9 = 78.3 → 77.5 kg (passo 2.5).
3. Indolenzimento ai quadricipiti in un giorno senza gambe → contatore invariato.
4. Tre giorni gambe consecutivi con quadricipiti indolenziti → proposta di scarico mirato.
5. Indolenziti, indolenziti, non indolenziti → contatore a 0, nessuna proposta.
6. Due muscoli alla soglia entro 14 giorni → scarico totale.
7. Energia bassa con prestazione stabile → nessuna proposta.
8. Prestazione in calo con energia nella norma → nessuna proposta.
9. Prestazione in calo + energia bassa → scarico totale.
10. Meno di 10 check-in negli ultimi 28 giorni → la regola 3 non si valuta.
11. Scarico già attivo → nessuna nuova proposta.
12. Dolore anomalo → nessun contatore incrementato, messaggio di consulto.
13. Esame tra 5 giorni → promemoria, scheda invariata.

---

## 9. Fonti (per la motivazione delle scelte)

- Bell L. et al. (2023). *Integrating Deloading into Strength and Physique Sports Training Programmes: An International Delphi Consensus Approach.* Sports Medicine – Open 9:87.
- Rogerson D. et al. (2024). *Deloading Practices in Strength and Physique Sports: A Cross-sectional Survey.* Sports Medicine – Open 10:26.
- Saw A.E., Main L.C., Gastin P.B. (2016). *Monitoring the athlete training response: subjective self-reported measures trump commonly used objective measures.* British Journal of Sports Medicine 50:281–291.
- Larsen S. et al. (2021). *Effects of subjective and objective autoregulation methods for intensity and volume on enhancing maximal strength.* PeerJ 9:e10663.
- Letteratura sull'indolenzimento muscolare a insorgenza ritardata (DOMS): picco tra 24 e 72 ore, risoluzione entro circa 7 giorni.
