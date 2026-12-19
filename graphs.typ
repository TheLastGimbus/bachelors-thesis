// Origin-style graphs (Lilaq) - main entry point: `graph`.
//
// NOTES FOR FUTURE AGENTS / THE AUTHOR:
// - Make all measurement graphs through `graph(...)`, not bare `lq.diagram`. Add new
//   options as `graph` parameters instead of copying code into the document.
// - Lilaq is pinned to 0.6.0 (the newest version published on Typst Universe). The
//   `lilaq-author` skill docs describe 0.7.0 - do not use 0.7.0-only features
//   (lq.plot-function, lq.geomspace, tick.stroke: none, ...).
// - Lilaq elements (lq.diagram, lq.tick, lq.grid, ...) are NOT native Typst elements:
//   use lq.set-diagram / lq.set-tick / lq.show_ (as `show: ...`) instead of `set`/`show`.
// - `lq.load-txt` applies converters to ALL columns of the file, including ones outside
//   `usecols`; text columns (e.g. a date) must be passed through:
//   `converters: (rest: float, "8": v => v)`.
// - `lq.place` percentages: y is measured from the TOP of the data area.
// - Fits are computed on the raw data (like Origin), not in log space. NaN points are
//   skipped. Polynomials are solved on a rescaled x (see `polyfit`) for numerical stability.
// - `derivative(y, x: none)` reproduces Origin's "1st derivative": the average of the
//   neighbouring segment slopes at interior points, the nearest segment slope at the edges.
//   Without `xs`, the element index of `ys` is used as the x coordinate.
// - Numbers in the fit table and the axis tick labels are formatted by the `zero` package
//   (same version as Lilaq 0.6.0 uses, so they share settings). Decimal commas across the
//   whole thesis (fit tables, tick labels, `num`) come from `decimal-separator: ","` -
//   set BOTH in `doc-num` below AND in the neutral state inside `graph(...)`, otherwise
//   the fit table and the axes would disagree. Zero's settings
//   live in a GLOBAL state ("num-state"), so document-wide `set-num`/`set-round` (e.g.
//   sci notation) leak into the tick labels - `graph(...)` neutralizes them for the
//   duration of the diagram and restores the document settings right after it.
// - Do not run typstyle on this file or `template.typ` without reviewing the diff first.
// - The thesis text is in Polish; the labels inside the fit table are Polish too.

#import "@preview/lilaq:0.6.0" as lq
#import "@preview/zero:0.6.1"

// Dokumentowe ustawienia zapisu liczb (paczka zero) - JEDYNE źródło prawdy, main document
// używa ich przez `#zero.set-num(..doc-num)` / `#zero.set-round(..doc-round)`.
// Muszą żyć tutaj, bo zero trzyma je w globalnym stanie "num-state", który współdzielą
// ticki Lilaqa: `graph(...)` na czas diagramu podmienia stan na neutralny, a po nim
// przywraca właśnie te wartości. Wersja zero = wersja wewnątrz Lilaqa 0.6.0 (jedna
// wspólna instancja paczki!).
#let doc-num = (product: math.dot, decimal-separator: ",", exponent: "sci")
#let doc-round = (precision: 3)

// Rozwiązuje układ równań A·x = b (eliminacja Gaussa z wyborem elementu głównego).
#let solve-linear(A, b) = {
  let n = b.len()
  // macierz rozszerzona [A | b]
  let M = A.enumerate().map(((i, row)) => row + (b.at(i),))
  for c in range(n) {
    let p = range(c, n).fold(c, (best, r) => if calc.abs(M.at(r).at(c)) > calc.abs(M.at(best).at(c)) { r } else { best })
    let tmp = M.at(c)
    M.at(c) = M.at(p)
    M.at(p) = tmp
    for r in range(c + 1, n) {
      let f = M.at(r).at(c) / M.at(c).at(c)
      M.at(r) = M.at(r).zip(M.at(c)).map(((a, b)) => a - f * b)
    }
  }
  let sol = (0,) * n
  for i in range(n - 1, -1, step: -1) {
    let s = range(i + 1, n).map(j => M.at(i).at(j) * sol.at(j)).sum(default: 0)
    sol.at(i) = (M.at(i).at(n) - s) / M.at(i).at(i)
  }
  sol
}

// Dopasowanie wielomianu stopnia `degree` metodą najmniejszych kwadratów.
// Zwraca:
//  - coeffs: współczynniki (a, b1, b2, ...) rosnąco wg potęg x, do wyświetlenia,
//  - f:      funkcja x => y,
//  - r2:     współczynnik determinacji R².
// Równania normalne rozwiązujemy na przeskalowanym t = (x - średnia) / s, bo dla
// surowego x (np. do 1800 V, stopień 3) macierz jest fatalnie uwarunkowana.
// Współczynniki przeliczamy potem z powrotem na surowe x tylko do wyświetlenia.
#let polyfit(xs, ys, degree) = {
  let n = xs.len()
  let mu = xs.sum() / n
  let s = (calc.max(..xs) - calc.min(..xs)) / 2
  if s == 0 { s = 1 }
  let ts = xs.map(x => (x - mu) / s)
  // calc.pow(0, 0) jest niedozwolone w Typście, a t = 0 zdarza się dla równych
  // odstępów x; matematycznie x⁰ = 1 także dla x = 0.
  let p = (t, e) => if e == 0 { 1.0 } else { calc.pow(t, e) }

  let A = range(degree + 1).map(i => range(degree + 1).map(j => ts.map(t => p(t, i + j)).sum()))
  let b = range(degree + 1).map(i => ts.zip(ys).map(((t, y)) => y * p(t, i)).sum())
  let c = solve-linear(A, b) // współczynniki względem t

  // przeliczenie wielomianu od t na x schematem Hornera: t = x / s - mu / s
  let alpha = 1 / s
  let beta = -mu / s
  let raw = (0,)
  for ck in c.rev() {
    // raw := raw * (beta + alpha * x) + ck
    let next = (0,) * (raw.len() + 1)
    for (i, r) in raw.enumerate() {
      next.at(i) += beta * r
      next.at(i + 1) += alpha * r
    }
    next.at(0) += ck
    raw = next
  }
  raw = raw.slice(0, degree + 1)

  let f-t = t => c. enumerate().map(((k, ck)) => ck * p(t, k)).sum()
  let f = x => f-t((x - mu) / s)

  let y-mean = ys.sum() / n
  let ss-res = xs.zip(ys).map(((x, y)) => calc.pow(y - f(x), 2)).sum()
  let ss-tot = ys.map(y => calc.pow(y - y-mean, 2)).sum()
  let r2 = if ss-tot == 0 { 1 } else { 1 - ss-res / ss-tot }

  (coeffs: raw, f: f, r2: r2)
}

// Różniczka numeryczna dy/dx (taka jak "1st derivative" w Originie): nachylenie
// w punkcie to średnia nachyleń sąsiednich odcinków, na brzegach – nachylenie
// najbliższego odcinka. Wynik ma tyle samo elementów co `ys`.
//   y – wartości, x – opcjonalne współrzędne x; gdy pominięte, używany jest
//        indeks elementu (0, 1, 2, ...), czyli krok dx = 1.
#let derivative(y, x: none) = {
  let n = y.len()
  assert(n >= 2, message: "derivative: potrzebne co najmniej dwa punkty")
  let x = if x == none { range(n) } else {
    assert(x.len() == n, message: "derivative: x i y muszą mieć tyle samo elementów")
    x
  }

  let slopes = range(n - 1).map(i => {
    let dx = x.at(i + 1) - x.at(i)
    assert(dx != 0, message: "derivative: wartości x nie mogą się powtarzać")
    (y.at(i + 1) - y.at(i)) / dx
  })
  let middle = range(1, n - 1).map(i => (slopes.at(i - 1) + slopes.at(i)) / 2)
  (slopes.first(),) + middle + (slopes.last(),)
}

// Tabelka z wynikami dopasowania, jak w Originie (równanie, parametry, R²).
#let fit-table(fit) = {
  let deg = fit.coeffs.len() - 1
  let sub(k) = if k == 0 { $a$ } else if deg == 1 { $b$ } else { $b_#k$ }
  let eq = $y = #range(deg + 1).map(k => if k == 0 { $a$ } else if k == 1 { $#sub(k) x$ } else { $#sub(k) x^#k$ }).join($+$)$
  // threshold: bardzo duży – wyłącza grupowanie cyfr cienką spacją ("0.999 21");
  // exponent.sci – notacja naukowa dla bardzo małych/dużych wartości (np. 2.9873×10⁻⁷)
  let val(v) = zero.num(v, round: (mode: "figures", precision: 5), group: (threshold: 99), exponent: (sci: (-3, 5)))

  let rows = (
    ([Równanie], eq),
    ([Wyraz wolny $a$], val(fit.coeffs.at(0))),
    ..range(1, deg + 1).map(k => (if deg == 1 { [Nachylenie $b$] } else { [Współczynnik $b_#k$] }, val(fit.coeffs.at(k)))),
    ([$R^2$], val(fit.r2)),
  )
  box(fill: white, text(size: 0.8em, table(
    columns: 2,
    inset: 4pt,
    stroke: 0.5pt,
    align: (left, center),
    ..rows.flatten(),
  )))
}

// Domyślne style KOLEJNYCH serii na jednym wykresie – jak domyślne szablony Origina:
// kolory czarny, czerwony, niebieski, zielony, ... oraz symbole kwadrat, kółko,
// trójkąt, romb, ... (nazwy znaczników Lilaqa, zob. src/model/mark.typ w paczce).
#let series-colors = (
  black,
  red,
  rgb("025eba"), // niebieski
  rgb("008428"), // zielony
  orange,
  purple,
  rgb("d0119a"), // magenta
  rgb("00717a"), // morski (teal)
)
#let series-marks = ("s", "o", "^", "d", "+", "x", "v", "p6")

// Wykres w stylu Origina: czarne kwadraty, ticki tylko po lewej i na dole (ramka bez
// ticków z pozostałych stron), tabelka z dopasowaniem.
//
//   x, y         – tablice liczb (np. z lq.load-txt); przy wielu seriach `x` może być
//                  none, jeśli każda seria podaje własne x (pole x w słowniku serii).
//                  Wiele serii na WSPÓLNYM wykresie: `y` to wtedy tablica tablic liczb
//                  (wspólny `x`) albo tablica słowników opisujących poszczególne serie.
//                  Słownik serii może mieć pola: x (własne wartości x, domyślnie
//                  wspólne `x`), y, mode, color, mark, label (do legendy) – wszystko
//                  poza `y` opcjonalne. Kolor i symbol są dobierane automatycznie
//                  wg numeru serii (series-colors / series-marks), chyba że podane
//                  jawnie.
//   xscale/yscale – "linear" | "log" (nazwy skal Lilaqa)
//   fit          – none | "linear" | "poly2" | "poly3"; dopasowanie w surowych
//                  danych (jak w Originie), krzywa jest na całym zakresie x danych.
//                  TYLKO dla pojedynczej serii – przy wielu seriach
//                  fit musi być none
//   mode         – "points" | "points+line" | "line" (domyślny dla wszystkich serii)
//   xlim/ylim    – auto albo (min, max); każde z nich może samo być auto
//   grid-major/grid-minor – linie siatki przy głównych / pośrednich tickach
//   x-exponent/y-exponent – none | auto; Wyłącza/włącza skalowanie osi w postaci "×10^n"
//                  domyślnie dzieli ticki przez 10^n przy wartościach ≥ 1000
//   fit-pos      – gdzie wstawić tabelkę, np. top + left, bottom + right
//   legend-pos   – none albo wyrównanie (np. top + right): legenda Lilaqa z etykietami
//                  serii (`label` w słownikach); działa tylko gdy którąś serię opatrzono
//                  etykietą
#let graph(
  x,
  y,
  xlabel: none,
  ylabel: none,
  xscale: "linear",
  yscale: "linear",
  xlim: auto,
  ylim: auto,
  fit: none,
  mode: "points",
  grid-major: false,
  grid-minor: false,
  x-exponent: none,
  y-exponent: none,
  fit-pos: top + left,
  legend-pos: none,
  width: 100%,
  height: 7cm,
) = {
  // Jedna seria: elementy `y` to liczby. Wiele serii: pierwszy element `y` jest
  // tablicą (osobne wartości y) albo słownikiem (pełny opis serii).
  let is-series = s => type(s) == dictionary or type(s) == array
  let multi = type(y) == array and y.len() > 0 and is-series(y.first())
  let specs = if multi { y } else { ((y: y),) }
  assert(mode in ("points", "points+line", "line"), message: "mode: points | points+line | line")
  assert(fit in (none, "linear", "poly2", "poly3"), message: "fit: none | linear | poly2 | poly3")
  if multi {
    assert(fit == none, message: "graph: fit nie jest obsługiwany przy wielu seriach – dopasowanie działa tylko dla pojedynczej serii")
  }

  let data = specs.enumerate().map(((i, spec)) => {
    let d = if type(spec) == dictionary { spec } else { (y: spec) }
    assert("y" in d, message: "graph: seria-słownik musi mieć pole y")
    let sx = d.at("x", default: x)
    assert(sx != none, message: "graph: seria bez własnego x wymaga wspólnego x (pierwszy argument)")
    let mode = d.at("mode", default: mode)
    assert(mode in ("points", "points+line", "line"), message: "mode: points | points+line | line")

    let color = d.at("color", default: series-colors.at(calc.rem(i, series-colors.len())))
    let mark = d.at("mark", default: series-marks.at(calc.rem(i, series-marks.len())))
    let mark-size = d.at("mark-size", default: 4pt)

    lq.plot(
      sx,
      d.y,
      color: color,
      label: d.at("label", default: none),
      mark: if mode == "line" { none } else { mark },
      mark-size: mark-size,
      // stroke: none wyłącza linię łączącą punkty
      stroke: if mode == "points" { none } else { 0.7pt + color },
    )
  })

  // Dopasowanie: jedno, dla pojedynczej serii (x, y).
  let fit-children = ()
  if fit != none {
    let degree = if fit == "linear" { 1 } else { int(fit.last()) }
    // Lilaq pomija punkty z NaN przy rysowaniu, ale w dopasowaniu trzeba je usunąć samemu
    let pts = x.zip(y).filter(((a, b)) => not (float(a).is-nan() or float(b).is-nan()))
    let (fx, fy) = (pts.map(p => p.at(0)), pts.map(p => p.at(1)))
    let result = polyfit(fx, fy, degree)
    let (lo, hi) = (calc.min(..fx), calc.max(..fx))
    // na osi logarytmicznej próbkujemy gęsto w skali log, inaczej krzywa byłaby poszarpana
    let xs = if xscale == "log" {
      lq.linspace(calc.ln(lo), calc.ln(hi), num: 200).map(calc.exp)
    } else {
      lq.linspace(lo, hi, num: 200)
    }
    fit-children = (
      lq.plot(xs, result.f, color: red, mark: none, stroke: 0.7pt + red),
      // x/y w procentach = pozycja względem obszaru danych; UWAGA: y liczone od GÓRY
      lq.place(
        if fit-pos.x == right { 97% } else { 3% },
        if fit-pos.y == bottom { 97% } else { 3% },
        align: fit-pos,
        fit-table(result),
      ),
    )
  }

  let has-labels = specs.any(s => type(s) == dictionary and "label" in s)
  let legend = if legend-pos != none and has-labels { (position: legend-pos) } else { none }

  // Siatka: stroke = główne ticki, stroke-sub = pośrednie; none wyłącza dany rodzaj.
  // Pośrednie ticki istnieją domyślnie na obu skalach, więc wystarczy dać im stroke.
  let grid-line = 0.5pt + luma(80%)
  let grid = if grid-major or grid-minor {
    (
      stroke: if grid-major { grid-line } else { none },
      stroke-sub: if grid-minor { grid-line } else { none },
    )
  } else { none }

  // Lilaq NIE jest zwykłym elementem Typsta: `set tick(..)` nie zadziała, trzeba
  // lq.set-tick / lq.set-diagram (jako `show:`). Ticki Origina są skierowane na zewnątrz
  // (domyślnie w Lilaqu do wewnątrz).
  show: lq.set-tick(inset: 0pt, outset: 4pt)

  // Stan "num-state" paczki zero jest globalny (klucz stanu, nie instancja), więc
  // dokumentowe `#set-num(exponent: "sci")` / `#set-round(precision: 3)` wyciekają na
  // etykiety ticków Lilaqa (0.5 -> 5×10⁻¹, dopisywanie zer: 0.500). Dlatego na czas
  // diagramu ustawiamy wartości neutralne dla osi, a zaraz po nim przywracamy
  // dokumentowe (`doc-num`/`doc-round` u góry pliku). Wszystkie wartości są statyczne -
  // czytanie stanu przez `context` daje tu cykle layoutu i warning o braku konwergencji.
  [
    #zero.set-num(
      exponent: auto,
      decimal-separator: ",",
      round: (mode: "places", precision: none, pad: true, direction: "nearest", ties: "away-from-zero"),
    )
    #lq.diagram(
      width: width,
      height: height,
      xlabel: xlabel,
      ylabel: ylabel,
      xscale: xscale,
      yscale: yscale,
      xlim: xlim,
      ylim: ylim,
      grid: grid,
      legend: legend,
      // mirror = przeciwległy bok osi; `ticks: false` zostawia ramkę, ale bez ticków
      xaxis: (mirror: (ticks: false), exponent: x-exponent),
      yaxis: (mirror: (ticks: false), exponent: y-exponent),
      ..data,
      ..fit-children,
    )
    #zero.set-num(..doc-num)
    #zero.set-round(..doc-round)
  ]
}
