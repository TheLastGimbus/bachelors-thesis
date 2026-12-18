// Schematy blokowe (fletcher) - main entry point: `schemat-stanowiska`.
//
// OBSŁUGA (dla przyszłych agentów i autora):
// - Praca wstawia `schemat-stanowiska()` w `#figure(...)` jako `<rys-stanowisko>`; funkcja
//   zwraca rysunek + legendę. Plik renderuje się też SAMODZIELNIE (wywołanie na dole; przy
//   `#import` to wywołanie NIE przecieka do pracy - import binduje tylko nazwy):
//   `typst compile schematy.typ schemat.png --ppi 130` to najszybsza pętla podglądu.
// - Plików testowych NIE da się kompilować spoza roota projektu ("source file must be
//   contained in project root") - plik pomocniczy (np. `_t.typ` z `#import "schematy.typ": *`)
//   twórz W repo i usuwaj po sobie.
// - Po zmianach przekompiluj główny .typ (PDF leży obok; pre-commit robi to przy commicie).
//
// MECHANIKA FLETCHERA 0.6.0 (bolesne lekcje, nie odkrywaj od nowa):
// - `spacing` to PRZERWA między komórkami, nie odległość środków; szerokość kolumny =
//   najszerszy węzeł w niej. Rysunek jest centrowany, więc liczą się PRZERWY między ramkami,
//   nie bezwzględne pozycje.
// - WSPÓŁRZĘDNE UŁAMKOWE (np. `(3.6, 0)`) NIE służą do przesuwania: interpolują tylko między
//   sąsiednimi PEŁNYMI kolumnami; gdy sąsiad jest pusty, solver flexigrida się zapada i węzeł
//   nie rusza się wcale albo przesuwa w złą stronę. Nie używać do pozycjonowania.
// - Grupa "co jest w środku czego" = węzeł z `enclose: (...)`. Musi stać PO węzłach, które
//   obejmuje; grupy zagnieżdżone wymagają różnych `layer` (zewnętrzna niżej: komora -3,
//   silnik/wn -2). `inset` grupy musi być LICZBĄ - słownik `(x: .., y: ..)` wywala fletchera
//   w fazie rysowania. `snap: false` na grupach - inaczej asercja fletchera przy krawędziach.
// - Ramka grupy wynika z dzieci: przesunięcie/poszerzenie dziecka przestawia całą grupę.
//
// SUWAKI:
// - `rozmiar-schematu` - jedyna wielkość tekstu w pt; podpisy 0.875em, tytuł komory 1.125em,
//   legenda 1em. Przy 10pt rysunek mieści się w szerokości tekstu pracy (16 cm) NA STYK -
//   powiększając, zmierz szerokość renderu (pdftoppm + piksele).
// - Odstęp zasilacza od komory dostraja niewidoczny węzeł `<odstep-zasilacza>` (kolumna 3,
//   pusty, `width`): do przerwy trafia ok. POŁOWA jego nadwyżki nad najszerszy realny węzeł
//   kolumny. Docelowo przerwa zasilacza = przerwie sterownik-próżniomierz↔komora. Po zmianie
//   czcionki/tekstów dostrój go: Δwidth ≈ 2 × Δprzerwy (render w stałym ppi, porównaj granice
//   ramek w pikselach).
// - Najszerszy element pudełka silnika to jego tytuł - celowo ZŁAMANY na dwie linie
//   (`_silnik MEMS \ w obudowie drukowanej 3D_`). W jednej linii rozpycha komorę o ~2 cm
//   i rysunek przestaje mieścić się na stronie.
//
// TREŚĆ:
// - Rodzaje połączeń: `gaz` (niebieska, gruba), `el` (czarna), `dane` (szara kreskowana -
//   pomiar/USB), `mech` (brązowa kropkowana), `jony` (czerwona). Legenda używa tych samych
//   stałych `st-*`, więc nie może się rozjechać ze stylami krawędzi.
// - Czytelność w druku czarno-białym: rodzaj połączenia odróżnia STYL linii, nie sam kolor.
// - Numery 1-6 przy elektrodach = numery z legendy `<rys-konstrukcja-silnika>`. Sonda (5)
//   i siatka (4) są WEWNĄTRZ obudowy 3D (grupa `<silnik>`), więc wiązka jonów biegnie
//   katoda -> siatka -> sonda wewnątrz tej grupy.
// - Czego NIE ma na schemacie (celowo): przepływomierza Alicat, woltomierza EuroMeasure,
//   pompy wstępnej (to jest "pompa próżniowa"), pomiaru prądu sondy - wiązka mierzona jest
//   osobno, zob. rozdział "Ciąg".

#import "@preview/fletcher:0.6.0" as fletcher: diagram, edge, node

// Jedyna wielkość tekstu na schematach (w pt) - wszystko inne jest względne (em),
// więc zmiana tej jednej liczby skaluje cały rysunek z zachowaniem proporcji.
#let rozmiar-schematu = 10pt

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

#let podpis(body) = text(size: 0.875em, body)

#let blok(pos, body, fill: luma(245), ..args) = node(pos, align(center, body), fill: fill, ..args)
#let tytul(pos, body, ..args) = node(pos, align(center, body), stroke: none, fill: none, ..args)

// Legenda rodzajów połączeń: próbka linii + opis.
#let legenda-schematu() = {
  let probka(stroke, opis) = box(
    stack(
      dir: ltr,
      spacing: 4pt,
      box(width: 1cm, baseline: -2pt, line(length: 100%, stroke: stroke)),
      opis,
    ),
  )
  set text(size: rozmiar-schematu)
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
  set text(size: rozmiar-schematu)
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
    blok((2, 3), [anty-katoda (3)], name: <antykatoda>, fill: kol-el),
    blok((2, 4), [anoda (2)], name: <anoda>, fill: kol-el),
    blok((2, 5), [katoda (1) \ _połączona z masą_], name: <katoda>, fill: kol-el),
    blok((2, 6), [magnes (6)], name: <magnes>, fill: kol-el),
    tytul((2, 6.9), podpis[_silnik MEMS \ w obudowie drukowanej 3D_], name: <t-silnik>),
    node(
      enclose: (<sonda>, <siatka>, <antykatoda>, <anoda>, <katoda>, <magnes>, <t-silnik>),
      snap: false,
      layer: -2,
      inset: 8pt,
      fill: luma(252),
      stroke: (dash: "dashed", thickness: 0.8pt),
      name: <silnik>,
    ),
    tytul((2, 7.7), text(size: 1.125em, weight: "bold")[komora próżniowa], name: <t-komora>),
    node(
      enclose: (<glowica>, <silnik>, <t-komora>),
      snap: false,
      layer: -3,
      inset: 12pt,
      fill: rgb("#f1f1f1"),
      stroke: 1.5pt,
      name: <komora>,
    ),

    jony(<antykatoda>, <siatka>),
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
    tytul((3, 0), podpis[*zasilacz \ wysokonapięciowy*], name: <t-wn>),
    blok((3, 1), [$U_"d"$ \ #podpis[0 - 600 V]], name: <wn-d>, fill: kol-zas),
    blok((3, 4), [$U_"a"$ \ #podpis[0 - 2000 V]], name: <wn-a>, fill: kol-zas),
    blok((3, 3), [$U_"ak"$ \ #podpis[-100 - 100 V]], name: <wn-ak>, fill: kol-zas),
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
    blok((3, 7), [3 multimetry \ $I_"a"$, $U_"a"$, $U_"ak"$ \ _(i inne konfiguracje)_], name: <multi>, fill: kol-pomiar),
    dane(<wn>, <multi>, marks: (none, "|>")),
    blok((2, 11), [komputer \ (quadrupole)], name: <komputer>, fill: kol-pomiar),
    dane(<komputer>, (0, 11), <arduino>),
    dane(<multi>, (3, 11), <komputer>, marks: (none, "|>")),

    // Niewidoczny dystans rozpychający kolumnę 3 (zasilacz, multimetry): ok. połowa
    // jego nadwyżki szerokości nad pozostałymi węzłami tej kolumny trafia na odstęp
    // zasilacza od komory. Zmieniaj `width`, żeby przerwę powiększyć/zmniejszyć.
    node((3, 9), [], width: 3.82cm, stroke: none, fill: none, name: <odstep-zasilacza>),
  )
}

// Schemat + legenda (rysunek ma ok. 15 cm szerokości - mieści się w tekście pracy bez skalowania).
#let schemat-stanowiska() = {
  align(center, schemat-stanowiska-rysunek())
  v(4pt)
  legenda-schematu()
}

#schemat-stanowiska()
