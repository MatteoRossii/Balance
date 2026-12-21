// ============================================================
// catalogo.dart – gli esercizi già pronti, con muscoli e tipo
//
// Solo dati e ricerca, niente grafica. Per aggiungere un esercizio basta
// una riga: nome, muscoli PRINCIPALI (quelli di elencoMuscoli) e, se
// muove più articolazioni o si carica pesante, multiarticolare: true.
// ============================================================

class VoceCatalogo {
  final String nome;
  final List<String> muscoli;
  final bool multiarticolare;

  const VoceCatalogo(this.nome, this.muscoli, {this.multiarticolare = false});
}

const catalogo = [
  // --- Petto ---
  VoceCatalogo('Panca piana con bilanciere', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Panca piana con manubri', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo(
      'Panca inclinata con bilanciere', ['Petto', 'Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Panca inclinata con manubri', ['Petto', 'Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Chest press', ['Petto', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Dip alle parallele', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Piegamenti sulle braccia', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Croci con manubri', ['Petto']),
  VoceCatalogo('Croci ai cavi', ['Petto']),
  VoceCatalogo('Pectoral machine', ['Petto']),
  VoceCatalogo('Panca declinata con bilanciere', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Floor press', ['Petto', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Squeeze press', ['Petto', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Pullover con manubrio', ['Petto', 'Schiena']),
  VoceCatalogo('Panca piana al multipower', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo(
      'Panca inclinata al multipower', ['Petto', 'Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Panca declinata al multipower', ['Petto', 'Tricipiti'],
      multiarticolare: true),
  // --- Schiena ---
  VoceCatalogo('Pull up (trazioni prone)', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Chin up (trazioni supine)', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Lat machine', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Rematore con bilanciere', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Rematore con manubrio', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('T-bar row', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Pulley basso', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Row machine', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Pulldown a braccia tese', ['Schiena']),
  VoceCatalogo('Pendlay row', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Meadows row', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Seal row', ['Schiena', 'Bicipiti'], multiarticolare: true),
  VoceCatalogo('Chest supported row', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Rack pull', ['Schiena', 'Glutei', 'Femorali'],
      multiarticolare: true),
  VoceCatalogo('Kelso shrug', ['Schiena']),
  VoceCatalogo('Rematore al multipower', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Shrug al multipower', ['Schiena']),
  // --- Spalle ---
  VoceCatalogo('Military press', ['Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Lento avanti con manubri', ['Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Shoulder press', ['Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Alzate laterali', ['Spalle']),
  VoceCatalogo('Alzate frontali', ['Spalle']),
  VoceCatalogo('Alzate a 90° (posteriori)', ['Spalle']),
  VoceCatalogo('Reverse pec deck', ['Spalle']),
  VoceCatalogo('Face pull', ['Spalle', 'Schiena'], multiarticolare: true),
  VoceCatalogo('Tirate al mento', ['Spalle'], multiarticolare: true),
  VoceCatalogo('Arnold press', ['Spalle', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Z press', ['Spalle', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Landmine press', ['Spalle', 'Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Alzate laterali ai cavi', ['Spalle']),
  VoceCatalogo('Alzate a Y', ['Spalle']),
  VoceCatalogo('Lento avanti al multipower', ['Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Tirate al mento al multipower', ['Spalle'],
      multiarticolare: true),
  // --- Braccia ---
  VoceCatalogo('Curl con bilanciere', ['Bicipiti']),
  VoceCatalogo('Curl con manubri', ['Bicipiti']),
  VoceCatalogo('Curl a martello', ['Bicipiti']),
  VoceCatalogo('Curl su panca Scott', ['Bicipiti']),
  VoceCatalogo('Curl ai cavi', ['Bicipiti']),
  VoceCatalogo('Push down ai cavi', ['Tricipiti']),
  VoceCatalogo('French press', ['Tricipiti']),
  VoceCatalogo('Estensioni sopra la testa', ['Tricipiti']),
  VoceCatalogo('Panca presa stretta', ['Tricipiti', 'Petto'],
      multiarticolare: true),
  VoceCatalogo('JM press', ['Tricipiti'], multiarticolare: true),
  VoceCatalogo('Tate press', ['Tricipiti']),
  VoceCatalogo('Kickback con manubrio', ['Tricipiti']),
  VoceCatalogo('Spider curl', ['Bicipiti']),
  VoceCatalogo('Bayesian curl', ['Bicipiti']),
  VoceCatalogo('Curl su panca inclinata', ['Bicipiti']),
  VoceCatalogo('Drag curl', ['Bicipiti']),
  VoceCatalogo('Zottman curl', ['Bicipiti']),
  VoceCatalogo('Panca presa stretta al multipower', ['Tricipiti', 'Petto'],
      multiarticolare: true),
  // --- Gambe e glutei ---
  VoceCatalogo('Squat con bilanciere', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Front squat', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Hack squat', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Leg press', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Affondi', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Bulgarian split squat', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Stacco da terra', ['Femorali', 'Glutei', 'Schiena'],
      multiarticolare: true),
  VoceCatalogo('Stacco rumeno', ['Femorali', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Hip thrust', ['Glutei'], multiarticolare: true),
  VoceCatalogo('Leg extension', ['Quadricipiti']),
  VoceCatalogo('Leg curl sdraiato', ['Femorali']),
  VoceCatalogo('Leg curl seduto', ['Femorali']),
  VoceCatalogo('Abductor machine', ['Glutei']),
  VoceCatalogo('Zercher squat', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Belt squat', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Pendulum squat', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Sissy squat', ['Quadricipiti']),
  VoceCatalogo('Step up', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Stacco sumo', ['Glutei', 'Quadricipiti', 'Femorali', 'Schiena'],
      multiarticolare: true),
  VoceCatalogo('Good morning', ['Femorali', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Nordic curl', ['Femorali']),
  VoceCatalogo('Glute ham raise', ['Femorali', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Glute kickback ai cavi', ['Glutei']),
  VoceCatalogo('Squat al multipower', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Front squat al multipower', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Affondi al multipower', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo(
      'Bulgarian split squat al multipower', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Stacco rumeno al multipower', ['Femorali', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Hip thrust al multipower', ['Glutei'], multiarticolare: true),
  VoceCatalogo('Good morning al multipower', ['Femorali', 'Glutei'],
      multiarticolare: true),
  // --- Polpacci e addome ---
  VoceCatalogo('Calf raise in piedi', ['Polpacci']),
  VoceCatalogo('Calf raise seduto', ['Polpacci']),
  VoceCatalogo('Crunch', ['Addome']),
  VoceCatalogo('Crunch ai cavi', ['Addome']),
  VoceCatalogo('Sollevamento gambe', ['Addome']),
  VoceCatalogo('Plank', ['Addome']),
  VoceCatalogo('Ab wheel', ['Addome']),
  VoceCatalogo('Dragon flag', ['Addome']),
  VoceCatalogo('Pallof press', ['Addome']),
  VoceCatalogo('Calf raise al multipower', ['Polpacci']),
  // --- Corpo libero ---
  VoceCatalogo('Piegamenti a diamante', ['Tricipiti', 'Petto'],
      multiarticolare: true),
  VoceCatalogo('Pike push up', ['Spalle', 'Tricipiti'], multiarticolare: true),
  VoceCatalogo('Piegamenti in verticale', ['Spalle', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Dip tra due panche', ['Tricipiti'], multiarticolare: true),
  VoceCatalogo('Australian pull up', ['Schiena', 'Bicipiti'],
      multiarticolare: true),
  VoceCatalogo('Muscle up', ['Schiena', 'Petto', 'Tricipiti'],
      multiarticolare: true),
  VoceCatalogo('Squat a corpo libero', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Pistol squat', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Affondi camminati', ['Quadricipiti', 'Glutei'],
      multiarticolare: true),
  VoceCatalogo('Squat jump', ['Quadricipiti', 'Glutei'], multiarticolare: true),
  VoceCatalogo('Glute bridge', ['Glutei']),
  VoceCatalogo('Iperestensioni', ['Femorali', 'Glutei']),
  VoceCatalogo('Plank laterale', ['Addome']),
  VoceCatalogo('Hollow hold', ['Addome']),
  VoceCatalogo('Russian twist', ['Addome']),
  VoceCatalogo('Mountain climber', ['Addome']),
  VoceCatalogo('Sit up', ['Addome']),
];

// L'esercizio del catalogo con esattamente questo nome (maiuscole e spazi
// ai bordi non contano), oppure null.
VoceCatalogo? voceDelCatalogo(String nome) {
  final cercato = nome.trim().toLowerCase();
  for (final voce in catalogo) {
    if (voce.nome.toLowerCase() == cercato) {
      return voce;
    }
  }
  return null;
}

// Gli esercizi "simili" a uno della scheda: almeno un muscolo in comune,
// prima quelli che ne hanno di più. `esclusi` = nomi da non proporre.
List<VoceCatalogo> eserciziSimili(
  List<String> muscoli,
  Iterable<String> esclusi,
) {
  int comuni(VoceCatalogo voce) => voce.muscoli.where(muscoli.contains).length;
  final no = {for (final nome in esclusi) nome.toLowerCase()};
  return catalogo
      .where((v) => comuni(v) > 0 && !no.contains(v.nome.toLowerCase()))
      .toList()
    ..sort((a, b) => comuni(b) - comuni(a));
}

// I suggerimenti mentre scrivi: le voci che contengono TUTTE le parole
// scritte ("panca manu" trova "Panca piana con manubri"). Al massimo 4.
List<VoceCatalogo> cercaNelCatalogo(String testo) {
  final parole = testo.trim().toLowerCase().split(' ');
  if (testo.trim().isEmpty) {
    return [];
  }
  return catalogo
      .where((voce) => parole.every(voce.nome.toLowerCase().contains))
      .take(4)
      .toList();
}
