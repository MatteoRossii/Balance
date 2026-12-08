# Balance – Regole della logica (check-in, scarico, energia)

Questo file descrive **come Balance decide** cosa suggerire all'utente. È la specifica da implementare in `lib/logic/`.
Leggilo prima di scrivere o modificare qualsiasi codice che riguardi check-in, scheda, scarico o progressi.

---

## 0. Principi generali

1. **Balance suggerisce, non impone.** Ogni regola produce una *proposta* che l'utente può accettare o rifiutare. Niente viene modificato nella scheda senza conferma.
2. **Gli esami non modificano mai l'allenamento.** Generano solo un promemoria sullo studio (vedi § 6).
3. **L'energia non modifica mai l'allenamento e non fa scattare scarichi.** Dà solo un consiglio a parole (vedi § 4).
   Lo scarico nasce **solo** in tre casi: fine programmazione (§ 2), scelta dell'utente (§ 2), indolenzimento ripetuto di un muscolo (§ 3).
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
| `serie`, `ripetizioni`, `carico` | numeri | carico in kg; 0 = corpo libero. Per gli esercizi a tempo `durata` al posto di `ripetizioni` |
| `tipo` | `multiarticolare` \| `complementare` \| `corpoLibero` | serve allo scarico (§ 2) |
| `attrezzo` | `bilanciere` \| `manubri` \| `macchina` \| `nessuno` | sceglie l'incremento minimo del carico (§ 2.2) |

**Per ora nell'app** (deciso l'8/12):
- `tipo` non è un campo: si ricava (carico 0 = corpo libero, altrimenti `multiarticolare` sì/no);
- `attrezzo` rimandato: incremento di 2,5 kg per tutti;
- rimandati anche corsa (§ 2.1), esercizi a tempo, livello principiante e la riduzione delle ripetizioni da 12+.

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

## 2. Regola 1 · Scarico pianificato (fine programmazione) o scelto dall'utente

**Scelta dell'utente:** in qualsiasi momento l'utente può avviare lo scarico generico di 7 giorni, senza che l'app lo proponga.

**Quando:** finite le `durataSettimane` settimane dalla `dataInizio`, la settimana successiva è di scarico. Balance lo mostra in anticipo (in Progressi: "Fine programmazione tra X settimane").

**Come si calcola la settimana di scarico** (scarico generico). Si applica a **tutta la scheda**:

| Variabile | Regola | Predefinito |
|---|---|---|
| Durata | 1 settimana | `durataScaricoGiorni = 7` |
| Esercizi e giorni di allenamento | invariati | – |
| Serie | −50%, per difetto, minimo 1 (4→2, 3→1, 5→2) | `riduzioneSerie = 0.50` |
| Ripetizioni | invariate. Opzionale: −20% sugli esercizi da 12+ ripetizioni | `riduzioneRipetizioniAlteRep = 0.20` |
| Carico multiarticolari | −10%, per difetto all'incremento minimo | `riduzioneCaricoMultiarticolari = 0.10` |
| Carico complementari | invariato | `riduzioneCaricoComplementari = 0` |
| Corpo libero / a tempo | serie −50%, ripetizioni (o tempo) −25% (range 20–30%) | `riduzioneRipetizioniCorpoLibero = 0.25` |
| Sforzo | RPE 6–7: "fermati 3–4 ripetizioni prima del cedimento", mai a cedimento | `rpeMassimo = 7` |
| Tecniche intensive | eliminate (drop set, rest-pause, superserie al limite) | – |
| Recuperi | invariati | – |

Effetto complessivo: volume circa −50/55%, intensità vicina a quella normale.

Esempio: Squat 4 × 6 a 100 kg → 2 × 6 a 90 kg. Curl 3 × 10 a 35 kg → 1 × 10 a 35 kg.

### 2.1 Corsa

| Variabile | Regola |
|---|---|
| Km settimanali | −35% (range 30–40%) |
| Lungo | −35% (range 30–40%) |
| Ripetute / tempo run | sostituite da corsa facile (alternativa: ripetizioni −50%) |
| Ritmo | tutto facile: si riesce a parlare |

Dati richiesti: `km`, `tipoSeduta` (`facile` | `lungo` | `ripetute` | `tempo`).

### 2.2 Arrotondamenti e casi limite

- **Serie:** `max(1, floor(serie × (1 − riduzione)))`
- **Carico:** `floor(carico × (1 − riduzione) / incremento) × incremento`. Incremento: **2,5 kg** bilanciere e macchine, **1 kg** manubri (modificabile). Se il risultato è 0 o meno, si tiene il carico minimo disponibile.
- **Ripetizioni ridotte:** per difetto, minimo 1.
- **Esercizi senza carico:** si riducono serie e ripetizioni/tempo, mai il carico.
- **Principianti** (meno di 6 mesi): scarico pianificato disattivato o distanziato (impostazione `livello`); resta attivo lo scarico per indolenzimento.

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
- se `contatore[M] >= sogliaIndolenzimento` (predefinito **4**) → proponi **scarico mirato** (localizzato): per 7 giorni, **solo sugli esercizi che coinvolgono M** (il resto della scheda resta invariato):

| Variabile | Regola |
|---|---|
| Serie | −50%, per difetto, minimo 1 |
| Carico (tutti gli esercizi di M, anche complementari) | −25% (range 20–30%), arrotondato come in § 2.2 |
| Ripetizioni | invariate |
| Sforzo | RPE 5–6, molto facile |


La proposta è sempre e solo **mirata** su quel muscolo; l'utente la accetta o la rifiuta. Se rifiuta, il contatore di M torna a 0.

**Dopo uno scarico** (mirato o generico) i contatori dei muscoli coinvolti tornano a 0.

Esempio: Quadricipiti allenati lunedì e giovedì. Indolenziti lun 1 (1), gio 4 (2), lun 8 (3), gio 11 (4) → proposta di scarico mirato su squat, affondi, ecc. Se un giovedì non erano indolenziti, il contatore tornava a 0.

---

## 4. Energia del giorno

Energia bassa nel check-in → **nessuna modifica** alla scheda e nessuno scarico. Solo un messaggio: "Ti senti stanco: fai un riscaldamento più lungo e decidi in base alle prime serie."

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
| `riduzioneSerie` (generico e mirato) | 0.50 | § 2, 3 |
| `riduzioneCaricoMultiarticolari` | 0.10 | § 2 |
| `riduzioneCaricoComplementari` | 0.00 | § 2 |
| `riduzioneRipetizioniAlteRep` (opzionale, 12+ rip.) | 0.20 | § 2 |
| `riduzioneRipetizioniCorpoLibero` | 0.25 | § 2 |
| `riduzioneCaricoLocalizzato` | 0.25 | § 3 |
| `rpeMassimoGenerico` / `rpeMassimoLocalizzato` | 7 / 6 | § 2, 3 |
| `eliminaTecnicheIntensive` | sì | § 2 |
| `incrementoBilanciere` / `incrementoMacchina` / `incrementoManubri` | 2.5 / 2.5 / 1 kg | § 2.2 |
| `riduzioneKm` / `riduzioneLungo` | 0.35 / 0.35 | § 2.1 |
| `sostituisciQualitaConFacile` | sì | § 2.1 |
| `scaricoPianificatoPrincipianti` | no | § 2.2 |
| `durataScaricoGiorni` | 7 | § 2, 3 |
| `sogliaIndolenzimento` | 4 | § 3 |
| `giorniPromemoriaEsame` | 7 | § 6 |

Tutti raccolti in **una sola classe di configurazione** (es. `ConfigRegole`) con questi valori come default.

---

## 8. Note di implementazione

- Tutta la logica in `lib/logic/`, ad esempio:
  - `lib/logic/config_regole.dart` – parametri del § 7
  - `lib/logic/scarico.dart` – calcolo della settimana di scarico (§ 2)
  - `lib/logic/indolenzimento.dart` – contatori e regola 2 (§ 3)
  - `lib/logic/suggerimenti.dart` – mette insieme tutto e restituisce le proposte del giorno
- **Funzioni pure**: ricevono i dati (scheda, check-in, sedute, data di oggi) e restituiscono un risultato. Niente widget, niente salvataggio, niente `DateTime.now()` dentro (la data si passa come parametro): così si possono testare.
- La UI chiama `suggerimenti.dart` e mostra il risultato; quando l'utente accetta uno scarico, la scheda della settimana viene sostituita dalla versione calcolata, **senza perdere la scheda originale**.
- Le date si confrontano per giorno (senza ore).

### Test da scrivere (in `test/logic/`)
1. Squat 4 × 6 × 100 kg multiarticolare → scarico 2 × 6 × 90 kg; Curl 3 × 10 × 35 → 1 × 10 × 35; 5 serie → 2; esercizio da 1 serie → resta 1 serie.
2. Arrotondamento carico: 87 kg × 0.9 = 78.3 → 77.5 kg (passo 2.5).
3. Indolenzimento ai quadricipiti in un giorno senza gambe → contatore invariato.
4. Quattro giorni gambe consecutivi con quadricipiti indolenziti → proposta di scarico mirato (con tre, nessuna).
5. Indolenziti, indolenziti, non indolenziti → contatore a 0, nessuna proposta.
6. Proposta rifiutata → contatore a 0, scheda invariata.
7. Scarico scelto dall'utente → scarico generico su tutta la scheda.
8. Energia bassa → solo il messaggio, nessuna proposta.
9. Scarico già attivo → nessuna nuova proposta.
10. Dolore anomalo → nessun contatore incrementato, messaggio di consulto.
11. Esame tra 5 giorni → promemoria, scheda invariata.
12. Corpo libero 4 × 12 → 2 × 9, carico sempre 0.
13. Scarico mirato: 100 kg → 75 kg; gli esercizi di altri muscoli restano invariati.

---

## 9. Fonti (per la motivazione delle scelte)

- Bell L. et al. (2023). *Integrating Deloading into Strength and Physique Sports Training Programmes: An International Delphi Consensus Approach.* Sports Medicine – Open 9:87.
- Rogerson D. et al. (2024). *Deloading Practices in Strength and Physique Sports: A Cross-sectional Survey.* Sports Medicine – Open 10:26.
- Saw A.E., Main L.C., Gastin P.B. (2016). *Monitoring the athlete training response: subjective self-reported measures trump commonly used objective measures.* British Journal of Sports Medicine 50:281–291.
- Larsen S. et al. (2021). *Effects of subjective and objective autoregulation methods for intensity and volume on enhancing maximal strength.* PeerJ 9:e10663.
- Letteratura sull'indolenzimento muscolare a insorgenza ritardata (DOMS): picco tra 24 e 72 ore, risoluzione entro circa 7 giorni.
