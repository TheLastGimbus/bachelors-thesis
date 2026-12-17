// Schematy blokowe (fletcher) - main entry point: `schemat-stanowiska`.
//
// NOTES FOR FUTURE AGENTS / THE AUTHOR:
// - Schematy rysujemy fletcherem (nie ręcznie w CeTZ ani jako obrazki). Wersja 0.6.0
//   wymaga Typsta >= 0.15.
// - Układ to siatka współrzędnych (x w prawo, y w dół). `spacing` to PRZERWA między
//   komórkami, a nie odległość środków - szerokość kolumny = najszerszy węzeł w niej.
// - "Co jest w środku czego" to węzeł z `enclose: (...)`: musi stać PO węzłach, które obejmuje,
//   a grupy zagnieżdżone potrzebują różnych `layer` (zewnętrzna niżej). Tytuł grupy to zwykły
//   węzeł bez ramki wewnątrz grupy (`inset` grupy musi być liczbą, nie słownikiem).
// - Rodzaje połączeń (styl linii jest taki sam w legendzie pod rysunkiem):
//   `gaz` (niebieska, gruba) - przepływ gazu, `el` (czarna) - przewód elektryczny,
//   `dane` (szara, kreskowana) - USB / sygnały pomiarowe, `mech` (brązowa, kropkowana) -
//   połączenie mechaniczne, `jony` (czerwona) - wiązka jonów.
// - Rysunek ma być czytelny w druku czarno-białym: rodzaj połączenia odróżnia styl linii, nie sam kolor.
// - Numery 1-6 przy elektrodach to te same numery co w legendzie `<rys-konstrukcja-silnika>`.
// - Czego NIE ma na schemacie (celowo): przepływomierza Alicat, woltomierza EuroMeasure,
//   pompy wstępnej (to jest "pompa próżniowa"), prądu sondy (detektora) - wiązka mierzona jest
//   osobno, zob. rozdział "Ciąg".

#import "@preview/fletcher:0.6.0" as fletcher: diagram, edge, node

#let kolor-gaz = rgb("#1f5fa8")
#let kolor-mech = rgb("#8a5a2b")
#let kolor-dane = luma(100)
#let kolor-jony = rgb("#c0392b")

#let st-gaz = 1.6pt + kolor-gaz
#let st-el = 0.9pt + black
#let st-dane = (paint: kolor-dane, thickness: 0.9pt, dash: "dashed")
#let st-mech = (paint: kolor-mech, thickness: 1.5pt, dash: "dotted")
#let st-jony = 2pt + kolor-jony

#let gaz = edge.with(stroke: st-gaz, marks: (none, "|>"), mark-scale: 55%)
#let el = edge.with(stroke: st-el, marks: (none, "|>"), mark-scale: 90%)
#let dane = edge.with(stroke: st-dane, marks: ("|>", "|>"), mark-scale: 90%)
#let mech = edge.with(stroke: st-mech, marks: (none, "|>"), mark-scale: 70%)
#let jony = edge.with(stroke: st-jony, marks: (none, "|>"), mark-scale: 55%)

#let podpis(body) = text(size: 7pt, body)

#let blok(pos, body, fill: luma(245), ..args) = node(pos, align(center, body), fill: fill, ..args)
#let tytul(pos, body, ..args) = node(pos, align(center, body), stroke: none, fill: none, ..args)

// Legenda rodzajów połączeń: próbka linii + opis.
#let legenda-schematu() = {
  let probka(stroke, opis) = box(
    stack(
      dir: ltr,
      spacing: 4pt,
      box(width: 1cm, baseline: -2pt, line(length: 100%, stroke: stroke)),
      text(size: 8pt, opis),
    ),
  )
  set par(justify: false, first-line-indent: 0pt)
  align(center, {
    probka(st-gaz, [gaz])
    h(8pt)
    probka(st-el, [przewód])
    h(8pt)
    probka(st-dane, [pomiar, USB])
    h(8pt)
    probka(st-mech, [napęd mech.])
    h(8pt)
    probka(st-jony, [wiązka jonów])
  })
}

#let schemat-stanowiska-rysunek() = {
  set text(size: 8pt)
  let kol-el = rgb("#fff3cf")
  let kol-ster = rgb("#e4efe0")
  let kol-pomiar = rgb("#e3ecf7")
  let kol-zas = rgb("#f7e1de")

  diagram(
    node-stroke: 0.7pt,
    node-corner-radius: 2pt,
    node-inset: 4pt,
    spacing: (0.95cm, 0.55cm),
    edge-corner-radius: 3pt,

    // ---- komora próżniowa: wnętrze ----
    blok((2, 0), [głowica \ próżniomierza], name: <glowica>, fill: kol-pomiar),
    blok((2, 1), [sonda (5)], name: <sonda>, fill: kol-el),
    blok((2, 2), [siatka (4) \ _połączona z masą_], name: <siatka>, fill: kol-el),
    blok((2, 3), [katoda (1)], name: <katoda>, fill: kol-el),
    blok((2, 4), [anoda (2)], name: <anoda>, fill: kol-el),
    blok((2, 5), [anty-katoda (3)], name: <antykatoda>, fill: kol-el),
    blok((2, 6), [magnes (6)], name: <magnes>, fill: kol-el),
    tytul((2, 6.85), podpis[_silnik MEMS w obudowie drukowanej 3D_], name: <t-silnik>),
    node(
      enclose: (<katoda>, <anoda>, <antykatoda>, <magnes>, <t-silnik>),
      snap: false,
      layer: -2,
      inset: 8pt,
      fill: luma(252),
      stroke: (dash: "dashed", thickness: 0.8pt),
      name: <silnik>,
    ),
    tytul((2, 7.7), text(size: 9pt, weight: "bold")[komora próżniowa], name: <t-komora>),
    node(
      enclose: (<glowica>, <sonda>, <siatka>, <silnik>, <t-komora>),
      snap: false,
      layer: -3,
      inset: 12pt,
      fill: rgb("#f1f1f1"),
      stroke: 1.5pt,
      name: <komora>,
    ),

    jony(<katoda>, <siatka>),
    jony(<siatka>, <sonda>),

    // ---- pompa (nad komorą) ----
    blok((2, -2.5), [pompa próżniowa], name: <pompa>, fill: kol-ster),
    gaz(<komora>, <pompa>),

    // ---- próżniomierz i automatyczna kontrola zaworu ----
    blok((1, 0), [sterownik \ próżniomierza], name: <sterownik-pm>, fill: kol-pomiar),
    dane(<glowica>, <sterownik-pm>, marks: (none, none), stroke: st-el),
    blok((0, 2), [Arduino Nano], name: <arduino>, fill: kol-ster),
    el(<sterownik-pm>, (0, 0), <arduino>),

    blok((1, 2), [sterownik \ silnika krokowego], name: <a4988>, fill: kol-ster),
    el(<arduino>, <a4988>),
    blok((1, 3.3), [silnik krokowy], name: <krokowy>, fill: kol-ster),
    el(<a4988>, <krokowy>),
    blok((1, 4.5), [zawór iglicowy], name: <zawor>, fill: kol-ster),
    mech(<krokowy>, <zawor>),
    blok((1, 5.8), [źródło gazu], name: <zrodlo>, fill: kol-ster),
    gaz(<zrodlo>, <zawor>),
    gaz(<zawor>, (2, 4.5)),

    // ---- zasilanie wysokonapięciowe ----
    tytul((3, 0), podpis[*zasilacz WN*], name: <t-wn>),
    blok((3, 1), [$U_"d"$ \ #podpis[0 – 600 V]], name: <wn-d>, fill: kol-zas),
    blok((3, 4), [$U_"a"$ \ #podpis[0 – 2000 V]], name: <wn-a>, fill: kol-zas),
    blok((3, 5), [$U_"ak"$ \ #podpis[−100 - 100 V]], name: <wn-ak>, fill: kol-zas),
    node(
      enclose: (<t-wn>, <wn-d>, <wn-a>, <wn-ak>),
      snap: false,
      layer: -2,
      inset: 7pt,
      fill: luma(252),
      stroke: 1pt,
      name: <wn>,
    ),
    el(<wn-d>, <sonda>),
    el(<wn-a>, <anoda>),
    el(<wn-ak>, <antykatoda>),

    // ---- multimetry i komputer ----
    blok((3, 7), [3 multimetry \ $I_"a"$, $U_"a"$, $U_"ak"$], name: <multi>, fill: kol-pomiar),
    dane(<wn>, <multi>, marks: (none, "|>")),
    blok((2, 11), [komputer \ (quadrupole)], name: <komputer>, fill: kol-pomiar),
    dane(<komputer>, (0, 11), <arduino>),
    dane(<multi>, (3, 11), <komputer>, marks: (none, "|>")),
  )
}

// Schemat + legenda (rysunek ma ok. 15 cm szerokości - mieści się w tekście pracy bez skalowania).
#let schemat-stanowiska() = {
  align(center, schemat-stanowiska-rysunek())
  v(4pt)
  legenda-schematu()
}

#schemat-stanowiska()
