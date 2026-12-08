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
// - `derivative(ys, xs: none)` reproduces Origin's "1st derivative": the average of the
//   neighbouring segment slopes at interior points, the nearest segment slope at the edges.
//   Without `xs`, the element index of `ys` is used as the x coordinate.
// - Numbers in the fit table and the axis tick labels are formatted by the `zero` package
//   (same version as Lilaq 0.6.0 uses, so they share settings). For a decimal comma
//   across the whole thesis: `#zero.set-num(decimal-separator: ",")`.
// - Do not run typstyle on this file or `template.typ` without reviewing the diff first.
// - The thesis text is in Polish; the labels inside the fit table are Polish too.

#import "@preview/lilaq:0.6.0" as lq
#import "@preview/zero:0.6.1"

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

  let A = range(degree + 1).map(i => range(degree + 1).map(j => ts.map(t => calc.pow(t, i + j)).sum()))
  let b = range(degree + 1).map(i => ts.zip(ys).map(((t, y)) => y * calc.pow(t, i)).sum())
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

  let f-t = t => c.enumerate().map(((k, ck)) => ck * calc.pow(t, k)).sum()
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

// Wykres w stylu Origina: czarne kwadraty, ticki tylko po lewej i na dole (ramka bez
// ticków z pozostałych stron), tabelka z dopasowaniem.
//
//   x, y         – tablice liczb (np. z lq.load-txt)
//   xscale/yscale – "linear" | "log" (nazwy skal Lilaqa)
//   fit          – none | "linear" | "poly2" | "poly3"; dopasowanie w surowych
//                  danych (jak w Originie), krzywa jest na całym zakresie x danych
//   mode         – "points" | "points+line" | "line"
//   xlim/ylim    – auto albo (min, max); każde z nich może samo być auto
//   grid-major/grid-minor – linie siatki przy głównych / pośrednich tickach
//   x-exponent/y-exponent – none | auto; Wyłącza/włącza skalowanie osi w postaci "×10^n"
//                  domyślnie dzieli ticki przez 10^n przy wartościach ≥ 1000
//   fit-pos      – gdzie wstawić tabelkę, np. top + left, bottom + right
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
  width: 100%,
  height: 7cm,
) = {
  assert(mode in ("points", "points+line", "line"), message: "mode: points | points+line | line")
  assert(fit in (none, "linear", "poly2", "poly3"), message: "fit: none | linear | poly2 | poly3")

  let data = lq.plot(
    x,
    y,
    color: black,
    mark: if mode == "line" { none } else { "s" },
    mark-size: 4pt,
    // stroke: none wyłącza linię łączącą punkty
    stroke: if mode == "points" { none } else { 0.7pt + black },
  )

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

  lq.diagram(
    width: width,
    height: height,
    xlabel: xlabel,
    ylabel: ylabel,
    xscale: xscale,
    yscale: yscale,
    xlim: xlim,
    ylim: ylim,
    grid: grid,
    legend: none,
    // mirror = przeciwległy bok osi; `ticks: false` zostawia ramkę, ale bez ticków
    xaxis: (mirror: (ticks: false), exponent: x-exponent),
    yaxis: (mirror: (ticks: false), exponent: y-exponent),
    data,
    ..fit-children,
  )
}
