// Obliczenia ciągu silnika z pomiarów sondą (analizator z opóźnianiem) - jedno miejsce na wszystko.
//
// JAK DODAĆ NOWY POMIAR:
// 1. Wrzuć plik CSV do `pomiary/ciag/` (3 pierwsze linie to nagłówek, potem: U_detektora [V],
//    I_detektora [mA], I_anody [mA], ...; napięcie rosnąco).
// 2. Dopisz jeden wiersz do `pomiary-ciagu` poniżej (plik bez ".csv", gaz, ciśnienie w hPa, U_a, U_ak).
// 3. Gotowe: tabele (`ciag-tabela-plikow`, `ciag-tabela-wynikow`) wezmą go same,
//    a wykresy dostaniesz przez `#ciag-wykresy(ciag-analiza(pomiary-ciagu.last()))`.
// Nowy gaz: dopisz go do `gazy` i do `gasDensities` (te same klucze).
// Opis całości "dla laika": `notatki-ciag.typ`.

#import "graphs.typ": derivative, graph
#import "mathUnits.typ": *

#let elementaryCharge = 1.602176634e-19 // C
#let atomicMass = 1.66053907e-27 // kg, 1 u

// ---- przepływ gazu z ciśnienia (kalibracja próżniomierza, zob. `sccm equals f(U_prozniomiez)`) ----
#let gasDensities = (
  n2: 1.145,
  air: 1.184,
  o2: 1.308,
  ar: 1.633,
  he: 0.164,
  h2: 0.0824,
  co2: 1.808,
)
#let mgsToSccm(mgs, rho: gasDensities.air) = (mgs * 60) / rho
// p in Pa, returns mg/s
#let pressureToFlowMgs(p) = -81.7547 * calc.pow(p, 3) + 12.65459 * calc.pow(p, 2) + 0.29089 * p + 0.00217

// ---- masy gazów ----
// Standardowe masy atomowe [u] (wartości konwencjonalne IUPAC, za Wikipedią: Standard atomic weight;
// argon: wartość dla ziemskiej atmosfery 39,948). Masa cząsteczki = suma mas atomów.
// Masa jonu różni się od masy cząsteczki o masę jednego elektronu (5,5·10⁻⁴ u) - pomijamy.
#let atomicWeights = (H: 1.008, He: 4.0026, C: 12.011, N: 14.007, O: 15.999, Ar: 39.948)
// Powietrze: średnia masa molowa suchego powietrza 28,9652 g/mol (Wikipedia: Density of air).
// Klucze takie same jak w `gasDensities`.
#let gazy = (
  n2: (nazwa: "azot", wzor: $"N"_2$, jon: $"N"_2^+$, masa: 2 * atomicWeights.N),
  air: (nazwa: "powietrze", wzor: [mieszanina], jon: [głównie $"N"_2^+$, $"O"_2^+$], masa: 28.9652),
  o2: (nazwa: "tlen", wzor: $"O"_2$, jon: $"O"_2^+$, masa: 2 * atomicWeights.O),
  ar: (nazwa: "argon", wzor: $"Ar"$, jon: $"Ar"^+$, masa: atomicWeights.Ar),
  he: (nazwa: "hel", wzor: $"He"$, jon: $"He"^+$, masa: atomicWeights.He),
  h2: (nazwa: "wodór", wzor: $"H"_2$, jon: $"H"_2^+$, masa: 2 * atomicWeights.H),
  co2: (nazwa: "dwutlenek węgla", wzor: $"CO"_2$, jon: $"CO"_2^+$, masa: atomicWeights.C + 2 * atomicWeights.O),
)

// ---- lista pomiarów (TU DOPISUJESZ NOWE) ----
// plik: nazwa w pomiary/ciag/ bez ".csv"   gaz: klucz z `gazy`   p: ciśnienie [hPa]
// u-a: napięcie anody [V]   u-ak: napięcie anty-katody [V] (none = nieznane)
// opcjonalnie: siatka: true (pomiar z siatką), uwagi: "tekst"
#let pomiary-ciagu = (
  (plik: "azot2.5e-4", gaz: "n2", p: 2.5e-4, u-a: 1000, u-ak: -90),
  (plik: "azot5.9e-5", gaz: "n2", p: 5.9e-5, u-a: 1000, u-ak: -80),
  (plik: "pow2.5e-4", gaz: "air", p: 2.5e-4, u-a: 1000, u-ak: -100, uwagi: "spadek 123 V na rezystorze anodowym"),
  (
    plik: "pow2.5e-4-siatka",
    gaz: "air",
    p: 2.5e-4,
    u-a: 1000,
    u-ak: none,
    siatka: true,
    uwagi: "pusty nagłówek - U_a przyjęte jak w pozostałych, U_ak nieznane",
  ),
  (plik: "pow5.9e-5", gaz: "air", p: 5.9e-5, u-a: 1000, u-ak: -90),
  (
    plik: "pow8e-3",
    gaz: "air",
    p: 8e-5,
    u-a: 1000,
    u-ak: -100,
    uwagi: "nazwa pliku mówi 8e-3, nagłówek 8e-5 (przyjęto nagłówek); brak prądu anody",
  ),
)

// ---- formatowanie liczb po polsku ----
#let fmt-pl(x, digits: 2) = if x == none { "–" } else {
  str(calc.round(x, digits: digits)).replace(".", ",").replace("-", "−")
}
// 2,5·10⁻⁴
#let fmt-sci(x) = {
  let e = calc.floor(calc.log(x, base: 10))
  let mant = calc.round(x / calc.pow(10.0, e), digits: 2)
  $#fmt-pl(mant) dot 10^#fmt-pl(e, digits: 0)$
}

// ---- obliczenia ----
// Wkład każdego odcinka między sąsiednimi punktami pomiarowymi w ciąg:
//   T_k = ΔI_k · sqrt(2 m U_k / e),  gdzie U_k to środek odcinka.
// u in V (rosnąco), i in A, mass in kg, u-min in V (odcina jony o energii poniżej u-min)
// Zwraca tablicę słowników (u [V], di [A], v [m/s], t [N], uzyty [bool]).
#let thrustSegments(u, i, mass, u-min: 0) = range(u.len() - 1).map(k => {
  let u-mid = (u.at(k) + u.at(k + 1)) / 2
  let di = i.at(k + 1) - i.at(k)
  let uzyty = u-mid >= u-min
  let u-pos = calc.max(u-mid, 0)
  (
    u: u-mid,
    di: di,
    v: calc.sqrt(2 * elementaryCharge * u-pos / mass),
    t: if uzyty { di * calc.sqrt(2 * mass * u-pos / elementaryCharge) } else { 0 },
    uzyty: uzyty,
  )
})
// returns N
#let thrustFromRetarding(u, i, mass, u-min: 0) = thrustSegments(u, i, mass, u-min: u-min).map(s => s.t).sum()

// Wczytuje CSV z pomiary/ciag/. Zwraca tablicę słowników (u [V], i-d [mA], i-a [mA] lub none).
#let ciag-wczytaj(plik) = {
  let num(s) = if s.trim() == "" { none } else { float(s) }
  csv("pomiary/ciag/" + plik + ".csv")
    .slice(3)
    .filter(r => r.at(0).trim() != "")
    .map(r => (u: num(r.at(0)), i-d: num(r.at(1)), i-a: if r.len() > 2 { num(r.at(2)) } else { none }))
}

// Pełna analiza jednego pomiaru `m` (wiersz z `pomiary-ciagu`). u-min: dolna granica całkowania [V].
// Moc P = U_a · średni |I_a| z punktów, które wchodzą do całki (U_d >= u-min).
#let ciag-analiza(m, u-min: 100) = {
  let d = ciag-wczytaj(m.plik)
  let gaz = gazy.at(m.gaz)
  let masa = gaz.masa * atomicMass
  let u = d.map(r => r.u)
  let i-d = d.map(r => r.i-d * 1e-3) // A
  let seg = thrustSegments(u, i-d, masa, u-min: u-min)
  let ciag = seg.map(s => s.t).sum()
  let di-wiazki = seg.filter(s => s.uzyty).map(s => s.di).sum()

  let i-a-pkt = d.filter(r => r.u >= u-min and r.i-a != none).map(r => calc.abs(r.i-a) * 1e-3)
  let i-a = if i-a-pkt.len() > 0 { i-a-pkt.sum() / i-a-pkt.len() } else { none }
  let moc = if i-a != none and m.u-a != none { m.u-a * i-a } else { none }

  (
    m: m,
    gaz: gaz,
    masa: masa,
    u: u,
    i-d-ua: i-d.map(x => x * 1e6),
    d-i-d: derivative(i-d.map(x => x * 1e6), x: u), // µA/V
    segmenty: seg,
    di-wiazki: di-wiazki, // A
    ciag: ciag, // N
    i-a: i-a, // A
    moc: moc, // W
    sprawnosc: if moc != none { ciag / moc } else { none }, // N/W
    przeplyw: mgsToSccm(pressureToFlowMgs(m.p * 1e2), rho: gasDensities.at(m.gaz)), // p z hPa na Pa
  )
}

// Podpis z "stałymi" pomiaru
#let ciag-stale(a) = {
  let m = a.m
  (
    [$U_a = #fmt-pl(m.u-a, digits: 0)" V"$],
    if m.u-ak != none { [$U_"ak" = #fmt-pl(m.u-ak, digits: 0)" V"$] },
    [$Q = #fmt-pl(a.przeplyw, digits: 3) "sccm"$],
  )
    .filter(x => x != none)
    .join([, ])
}

#let newYlim(x, y, xlim) = {
  let ySlice = y.slice(
    x.enumerate().find(((i, x)) => x >= xlim.first()).first(),
    if xlim.at(1) == auto {
      none
    } else {
      x.enumerate().rev().find(((i, x)) => x <= xlim.at(1)).first() + 1
    },
  )
  let min = calc.min(..ySlice)
  let max = calc.max(..ySlice)
  let margin = (max - min) * 0.1
  (min - margin, max + margin)
}

// Wykres prądu detektora w funkcji napięcia (rys. 31 w pracy).
#let ciag-wykres-pradu(a, ..graphArgs) = figure(
  caption: [
    Prąd detektora w zależności od napięcia na nim. Stałe:

    #ciag-stale(a)
  ],
  graph(
    a.u,
    a.i-d-ua,
    xlim: (0, 600),
    ylim: newYlim(a.u, a.i-d-ua, (0, 600)),
    mode: "points+line",
    xlabel: [Napięcie detektora [V]],
    ylabel: [Prąd detektora [#(sym.mu)A]],
    ..graphArgs,
  ),
)

// Wykres różniczki prądu detektora (rys. 32 w pracy).
#let ciag-wykres-rozniczki(a, ..graphArgs) = figure(
  caption: [
    Różniczka prądu detektora w zależności od napięcia na nim. Stałe:

    #ciag-stale(a)
  ],
  graph(
    a.u,
    a.d-i-d,
    xlim: (0, 600),
    ylim: newYlim(a.u, a.d-i-d, (0, 600)),
    mode: "points+line",
    xlabel: [Napięcie detektora [V]],
    ylabel: [Różniczka prądu detektora [$(#(sym.mu)A)/V$]],
    ..graphArgs,
  ),
)

// Wykres gęstości ciągu względem prędkości jonów (rys. 33 w pracy). Gęstość dT/dv =
// (dI/dU)·(m·v/e)², bo po podstawieniu U = m·v²/2e wzór (9) przyjmuje postać
// T = ∫ dT/dv dv (całka trapezowa po tych punktach = ciąg z tabeli wyników).
// Rysujemy punkty z U_d > 0 (dla ujemnych prędkość byłaby urojona); km/s jak
// w tabeli w `notatki-ciag.typ`. W odróżnieniu od wkładów pojedynczych odcinków
// (ΔI_k·√(2mU_k/e)) gęstość jest "wygładzona" różniczką, więc pik wygląda jak Gauss.
#let ciag-wykres-gestosci(a, ..graphArgs) = {
  let v = a.u.map(u => if u > 0 { calc.sqrt(2 * elementaryCharge * u / a.masa) } else { none })
  let idx = range(a.u.len()).filter(i => v.at(i) != none)
  let gestosc = idx.map(i => a.d-i-d.at(i) * 1e-6 * calc.pow(a.masa * v.at(i) / elementaryCharge, 2) * 1e12)
  let xLim = (25, 65)
  figure(
    caption: [
      Gęstość wkładu w ciąg w zależności od prędkości jonów. Stałe:

      #ciag-stale(a)
    ],
    graph(
      idx.map(i => v.at(i) / 1000),
      gestosc,
      xlim: xLim,
      ylim: (0, newYlim(idx.map(i => v.at(i) / 1000), gestosc, xLim).at(1)),
      mode: "points+line",
      xlabel: [Prędkość jonów [km/s]],
      ylabel: [Gęstość ciągu [$nN/"(km/s)"$]],
      ..graphArgs,
    ),
  )
}

// Trzy wykresy pomiaru: prąd detektora, jego różniczka i gęstość ciągu.
#let ciag-wykresy(a) = {
  ciag-wykres-pradu(a)
  ciag-wykres-rozniczki(a)
  ciag-wykres-gestosci(a)
}

// ---- tabele ----
#let _tabela(columns, header, rows, caption) = figure(
  caption: caption,
  text(size: 9pt, table(
    columns: columns,
    align: (left,) + (center,) * (columns.len() - 1),
    inset: 4pt,
    table.header(..header.map(h => strong(h))),
    ..rows.flatten(),
  )),
)

// Tabela z masami gazów (źródło podaj w podpisie, np. https://en.wikipedia.org/wiki/Standard_atomic_weight)
#let ciag-tabela-gazow(caption: [Masy cząsteczek i jonów gazów.]) = _tabela(
  (auto, auto, auto, auto, auto),
  ([Gaz], [Cząsteczka], [Jon], [$m$ \[u\]], [$m$ \[$10^(-26)$ kg\]]),
  gazy
    .values()
    .map(g => (
      g.nazwa,
      g.wzor,
      g.jon,
      fmt-pl(g.masa, digits: 3),
      fmt-pl(g.masa * atomicMass * 1e26, digits: 2),
    )),
  caption,
)

// Lista wszystkich plików z pomiarami wraz z warunkami
#let ciag-tabela-plikow(
  lista: pomiary-ciagu,
  caption: [Pliki z pomiarami ciągu (`pomiary/ciag/`) i warunki pomiaru.],
) = _tabela(
  (auto, auto, auto, auto, auto, auto, 1fr),
  ([Plik], [Gaz], [$p$ \[hPa\]], [Przepływ \[sccm\]], [$U_a$ \[V\]], [$U_"ak"$ \[V\]], [Uwagi]),
  lista.map(m => {
    let a = ciag-analiza(m)
    let uwagi = (if m.at("siatka", default: false) { "z siatką" }, m.at("uwagi", default: none)).filter(x => x != none)
    (
      raw(m.plik + ".csv"),
      gazy.at(m.gaz).nazwa,
      fmt-sci(m.p),
      fmt-pl(a.przeplyw, digits: 3),
      fmt-pl(m.u-a, digits: 0),
      fmt-pl(m.u-ak, digits: 0),
      text(size: 0.9em, uwagi.join("; ")),
    )
  }),
  caption,
)

// Wyniki: ciąg, moc, sprawność dla każdego pomiaru
#let ciag-tabela-wynikow(
  lista: pomiary-ciagu,
  caption: [Ciąg, pobór mocy i sprawność silnika (całkowanie od $U_d >= 100$ V).],
) = _tabela(
  (auto, auto, auto, auto, auto, auto),
  (
    [Plik],
    [$I_a$ \[mA\]],
    [$P$ \[W\]],
    [$Delta I$ \[µA\]],
    [$T$ \[µN\]],
    [$T slash P$ \[µN/W\]],
  ),
  lista.map(m => {
    let a = ciag-analiza(m)
    (
      raw(m.plik + ".csv"),
      fmt-pl(if a.i-a != none { a.i-a * 1e3 } else { none }, digits: 3),
      fmt-pl(a.moc, digits: 3),
      fmt-pl(a.di-wiazki * 1e6, digits: 1),
      fmt-pl(a.ciag * 1e6, digits: 2),
      fmt-pl(if a.sprawnosc != none { a.sprawnosc * 1e6 } else { none }, digits: 2),
    )
  }),
  caption,
)
