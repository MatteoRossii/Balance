# Regole della settimana di scarico – Balance

Questo file descrive **come** si calcola una settimana di scarico partendo dalla scheda.
**Quando** scatta lo scarico (fine programmazione, scelta dell'utente, indolenzimento ripetuto di un muscolo) è definito in `regole.md`.

I valori sono **predefiniti generici**, adatti alla maggior parte delle persone: nel codice devono stare in una configurazione modificabile (non scritti a mano dentro la logica). Lo scarico è un **suggerimento**: l'utente può modificarlo e l'app non sostituisce un allenatore o un medico.

---

## 1. Scarico generico (fine programmazione / scarico pianificato)

Si applica a **tutta la scheda**.

| Parametro | Valore predefinito | Note |
|---|---|---|
| Durata | 1 settimana | Stessi giorni di allenamento della scheda |
| Esercizi | Invariati | Si mantiene il gesto tecnico |
| Serie | −50% | Arrotonda per difetto, minimo 1 serie (4→2, 3→1, 5→2) |
| Ripetizioni | Invariate | Opzionale: −20% sugli esercizi da 12+ ripetizioni |
| Carico – multiarticolari | −10% | Arrotondato per difetto all'incremento minimo |
| Carico – complementari | Invariato | |
| Sforzo | RPE 6–7 (3–4 ripetizioni di margine) | Mai a cedimento |
| Tecniche intensive | Eliminate | Niente drop set, rest-pause, superserie al limite |
| Recuperi | Invariati | |
| Esercizi a corpo libero | Serie −50%, ripetizioni −20/30% | Non hanno un carico da ridurre |

Effetto complessivo: volume totale circa −50/55%, intensità vicina a quella normale.

## 2. Scarico per indolenzimento (localizzato)

Si applica **solo agli esercizi del muscolo indolenzito**; il resto della scheda resta normale.
L'app lo propone dopo 4 volte (vedi `regole.md`): decide l'utente.

| Parametro | Valore predefinito |
|---|---|
| Serie | −50% (arrotonda per difetto, minimo 1) |
| Carico | −25% (range accettato 20–30%) |
| Ripetizioni | Invariate |
| Sforzo | RPE 5–6, molto facile |

**Dolore anomalo** → nessun calcolo: messaggio che consiglia di sentire un professionista.

## 3. Corsa

| Parametro | Valore predefinito | Note |
|---|---|---|
| Km settimanali | −35% (range 30–40%) | |
| Lungo | −35% (range 30–40%) | |
| Ripetute / tempo run | Sostituite da corsa facile | Alternativa: mantenute con −50% delle ripetizioni |
| Ritmo | Tutto facile | Si riesce a parlare |

## 4. Arrotondamenti e casi limite

- **Carico**: `nuovoCarico = floor((carico × (1 − riduzione)) / incremento) × incremento`.
  - Incremento predefinito: **2,5 kg** bilanciere/macchine, **1 kg** manubri (modificabile).
  - Se il risultato è 0 o negativo, tieni il carico minimo disponibile.
- **Serie**: `max(1, floor(serie × (1 − riduzione)))`.
- **Ripetizioni ridotte**: arrotonda per difetto, minimo 1.
- **Esercizi senza carico** (corpo libero, a tempo): si riducono serie e ripetizioni/tempo, mai il carico.
- **Principianti** (meno di 6 mesi di allenamento): scarico pianificato disattivato o distanziato; resta attivo lo scarico per indolenzimento. Gestito da un'impostazione "livello".

## 5. Dati richiesti dalla Scheda

Per applicare queste regole ogni esercizio deve avere:

- `tipo`: `multiarticolare` | `complementare` | `corpoLibero`
- `serie`, `ripetizioni` (o `durata` per gli esercizi a tempo)
- `carico` (kg, opzionale per corpo libero)
- `attrezzo` (per scegliere l'incremento minimo: `bilanciere` | `manubri` | `macchina` | `nessuno`)
- `muscoli` (lista dei muscoli coinvolti, per lo scarico localizzato)

Per la corsa: `km`, `tipoSeduta` (`facile` | `lungo` | `ripetute` | `tempo`).

## 6. Parametri configurabili (valori predefiniti)

```yaml
scaricoGenerico:
  riduzioneSerie: 0.50
  riduzioneCaricoMultiarticolari: 0.10
  riduzioneCaricoComplementari: 0.00
  riduzioneRipetizioniAlteRep: 0.20   # opzionale, esercizi da 12+ ripetizioni
  rpeMassimo: 7
  eliminaTecnicheIntensive: true

scaricoLocalizzato:
  riduzioneSerie: 0.50
  riduzioneCarico: 0.25
  rpeMassimo: 6

corpoLibero:
  riduzioneSerie: 0.50
  riduzioneRipetizioni: 0.25

corsa:
  riduzioneKm: 0.35
  riduzioneLungo: 0.35
  sostituisciQualitaConFacile: true

incrementi:
  bilanciere: 2.5
  macchina: 2.5
  manubri: 1.0

livello:
  principiante_scaricoPianificato: false
```
