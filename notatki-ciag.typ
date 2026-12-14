// Notatki "dla laika": jak z pomiaru prądu detektora wychodzi ciąg w niutonach.
// To NIE jest część pracy. Kompilacja: typst compile notatki-ciag.typ
// Liczby w tekście są liczone z tych samych danych i funkcji co rozdział "Ciąg" w pracy (ciag.typ).
#import "ciag.typ": *

#set page(paper: "a4", margin: 2cm)
#set text(font: "Liberation Serif", size: 11pt, lang: "pl")
#set par(justify: true)
#set heading(numbering: "1.")
#show figure.where(kind: table): set figure(supplement: "Tab.")
#show figure.where(kind: table): set figure.caption(position: top)
#show raw.where(block: false): set text(size: 0.9em)

#let wazne(body) = block(fill: luma(238), inset: 9pt, radius: 3pt, width: 100%, body)

// pomiar, na którym wszystko pokazujemy (ten z rys. 30-31 w pracy)
#let a = ciag-analiza(pomiary-ciagu.first())
#let q-e = elementaryCharge
#let u-pik = 300 // V
#let v-pik = calc.sqrt(2 * q-e * u-pik / a.masa) // m/s
#let n-jonow = a.di-wiazki / q-e // 1/s
#let mdot = n-jonow * a.masa // kg/s

#align(center)[
  #text(size: 17pt, weight: "bold")[Jak policzyć ciąg silnika – bez fizyki] \
  #text(size: 10pt)[notatki do rozdziału "Pomiary → Ciąg"; pomiar wzorcowy: #raw(a.m.plik + ".csv")]
]

#wazne[
  *W jednym zdaniu:* silnik wyrzuca naładowane atomy gazu (jony). Ciąg to "kopniak", który silnik dostaje w odpowiedzi – tym większy, im _więcej_ jonów wyleci i im _szybciej_ polecą. Prąd i napięcie, które mierzymy, pozwalają policzyć jedno i drugie.
]

= Krok po kroku

== Co to jest ciąg

Ciąg to siła, z jaką silnik popycha statek – jak odrzut wody z węża strażackiego, który szarpie wężem do tyłu. Zależy od dwóch rzeczy:

$ T = dot(m) dot v $

czyli *ile masy wyrzucamy w ciągu sekundy* ($dot(m)$, w kg/s) razy *z jaką prędkością* ($v$, w m/s). Jednostka: niuton, 1 N = 1 kg·m/s². Dla skali: nasz silnik daje ok. #fmt-pl(a.ciag * 1e6, digits: 1) µN, czyli tyle, ile waży ziarenko piasku (ok. 0,1 mg). Dla kosmosu to normalne – tam nic nie hamuje, więc nawet taka siła po tygodniach się sumuje.

== Czym są jony i po co nam one

Cząsteczka azotu ($"N"_2$) normalnie jest obojętna elektrycznie. W silniku wyładowanie wybija z niej elektron, więc zostaje cząsteczka z ładunkiem dodatnim: *jon* ($"N"_2^+$). Dwie zalety jonów: można je rozpędzić napięciem i można je *policzyć amperomierzem*, bo płynące jony to prąd.

== Ile jonów wylatuje w ciągu sekundy

Prąd to po prostu "ile ładunku przepływa w ciągu sekundy". Jeden jon niesie ładunek $e = 1,6 dot 10^(-19)$ C, więc

$ "liczba jonów na sekundę" = I / e $

U nas część prądu pochodząca od wiązki to $Delta I approx #fmt-pl(a.di-wiazki * 1e6, digits: 0)$ µA, czyli około #fmt-sci(n-jonow) jonów na sekundę (ok. pół biliarda na sekundę – dużo sztuk, ale to wciąż malutka ilość gazu). Każdy ma masę $m = #fmt-pl(a.gaz.masa, digits: 3)$ u $= #fmt-pl(a.masa * 1e26, digits: 2) dot 10^(-26)$ kg (skąd ta liczba – w sekcji o masie). Razem daje to
$ dot(m) = #fmt-sci(n-jonow) dot #fmt-pl(a.masa * 1e26, digits: 2) dot 10^(-26) "kg" approx #fmt-sci(mdot) "kg/s". $

== Jak szybko lecą

Napięcie działa jak wysokość zjeżdżalni: im wyższe napięcie, tym więcej energii dostaje jon, który "zjechał". Jon, który przeszedł różnicę napięć $U$, ma energię $e U$ (to właśnie 1 _elektronowolt_ [eV] na każdy wolt). Z energii liczymy prędkość, bo energia ruchu to $m v^2 slash 2$:

$ e U = 1/2 m v^2 quad arrow.r.double quad v = sqrt(2 e U / m) $

Dla jonu o energii 300 eV wychodzi $v approx #fmt-pl(v-pik / 1000, digits: 0)$ km/s – dziesiątki razy szybciej niż pocisk karabinowy. Dlatego silniki jonowe są tak oszczędne: duża prędkość wyrzutu.

== Problem: nie wszystkie jony lecą tak samo szybko

Jony powstają w różnych miejscach wyładowania, więc mają różne energie. Żeby policzyć ciąg, trzeba wiedzieć, *ile jonów ma jaką energię*. Do tego służy sonda z regulowanym napięciem:

#wazne[
  *Analogia z piłkami i górką.* Wyobraź sobie, że rzucasz tenisówki pod górkę. Wysokość górki to napięcie sondy $U_d$. Piłka z małą energią nie wejdzie i zawróci; z dużą – przejdzie i trafi do kosza (sondy). Kosz liczy piłki, które przeszły (to prąd sondy). Podnosząc górkę, odcinasz najpierw najwolniejsze piłki, potem coraz szybsze – aż nie przejdzie żadna.
]

Dokładnie to widać na rys. 30 w pracy: prąd sondy zmienia się "schodkami" w miarę podnoszenia napięcia. Uwaga na znak: u nas prąd jonów wychodzi *ujemny* (tak ma miernik), więc wykres idzie w górę, w stronę zera – to znaczy, że jonów jest coraz mniej. Dodatnia końcówka wykresu to najpewniej elektrony zbierane przez sondę.

== Wykres schodków → wykres pików (różniczka)

Wysokość schodka przy danym napięciu to *ile jonów miało akurat taką energię*. Żeby to zobaczyć, bierzemy nachylenie wykresu – to różniczka (rys. 31). Powstaje coś w rodzaju histogramu: pik przy ok. 300 V mówi, że większość jonów ma energię rzędu 300 eV. Pik przy −90 V nie jest wiązką (wypada dokładnie na napięciu anty-katody), więc go nie liczymy. Stąd w obliczeniach odcięcie $U_d >= 100$ V.

== Składamy wszystko w ciąg

Dla każdego odcinka między dwoma kolejnymi punktami pomiarowymi robimy to samo co wyżej: liczba jonów ($Delta I slash e$) razy ich pęd ($m v$) – i sumujemy odcinki. Po skróceniu stałych:

$ T = sum_k Delta I_k dot sqrt(2 m U_k / e) $

(wzór z pracy). Poniżej ta suma rozpisana na kolejne odcinki dla pomiaru wzorcowego. Każdy wiersz to jedna "porcja" jonów; ostatnia kolumna to jej wkład w ciąg.

#let seg = a.segmenty.filter(s => s.uzyty)
#figure(
  caption: [Wkład kolejnych odcinków w ciąg (pomiar #raw(a.m.plik + ".csv")). Suma ostatniej kolumny to szukany ciąg.],
  text(size: 9pt, table(
    columns: 4,
    align: center,
    inset: 3.5pt,
    table.header(strong[$U_k$ \[V\]], strong[$Delta I_k$ \[µA\]], strong[$v$ \[km/s\]], strong[wkład $T_k$ \[nN\]]),
    ..seg
      .map(s => (
        fmt-pl(s.u, digits: 0),
        fmt-pl(s.di * 1e6, digits: 1),
        fmt-pl(s.v / 1000, digits: 1),
        fmt-pl(s.t * 1e9, digits: 0),
      ))
      .flatten(),
    table.cell(colspan: 3, align: right, strong[Suma $T$ =]),
    strong(fmt-pl(a.ciag * 1e9, digits: 0) + " nN = " + fmt-pl(a.ciag * 1e6, digits: 2) + " µN"),
  )),
)

Szybka kontrola "na piechotę": wszystkie jony ($dot(m) approx #fmt-sci(mdot)$ kg/s) lecą z prędkością piku (#fmt-pl(v-pik / 1000, digits: 0) km/s), więc $T approx dot(m) v approx #fmt-pl(mdot * v-pik * 1e6, digits: 2)$ µN – blisko wyniku z tabeli (#fmt-pl(a.ciag * 1e6, digits: 2) µN). Jeśli te dwie liczby by się mocno rozjeżdżały, to jest błąd w obliczeniach.

== Moc i "wydajność" (niuton na wat)

Silnik pobiera prąd z zasilacza. Moc to napięcie razy prąd: $P = U_a dot I_a$. U nas $U_a = #fmt-pl(a.m.u-a, digits: 0)$ V, a średni prąd anody w punktach użytych do całki to $I_a = #fmt-pl(a.i-a * 1e3, digits: 2)$ mA, więc $P = #fmt-pl(a.moc, digits: 2)$ W.

Wydajność to *ile ciągu dostajemy za każdy wat* z zasilacza – jak spalanie w samochodzie, tylko odwrotnie (tam: ile litrów na 100 km, tu: ile ciągu na wat):

$ eta = T / P = #fmt-pl(a.sprawnosc * 1e6, digits: 2) "µN/W" $

Im więcej, tym lepiej. Zwykle podaje się to w µN/W (to to samo co mN/kW). Warto w literaturze znaleźć wartości dla innych silników jonowych i się do nich odnieść – tego jeszcze nie mam sprawdzonego, więc w pracy nie piszę żadnego porównania.

== Skąd się bierze masa $m$

Masa jonu to po prostu masa cząsteczki gazu (elektron waży 1800 razy mniej, więc pomijamy). Chemicy podają masy w jednostce *u* (unit; 1 u $= 1,66 dot 10^(-27)$ kg, to mniej więcej masa jednego protonu). Masę cząsteczki dostajemy, dodając masy atomów:

$ m("N"_2) = 2 dot 14,007 "u" = 28,014 "u" = 4,65 dot 10^(-26) "kg" $

Masy atomów (14,007 dla azotu itd.) to tabelaryczne wartości IUPAC, które przepisałem z Wikipedii (@standardAtomicWeightWiki); masa powietrza to średnia po jego składnikach (@densityOfAirWiki). Pierwotnie wpisałem 28,0134 z pamięci (starsza wartość 14,0067 × 2); różnica jest rzędu $10^(-5)$, a ciąg zależy od $sqrt(m)$, więc nie ma wpływu na wynik.

#ciag-tabela-gazow(caption: [Masy gazów używane w obliczeniach (źródła jak wyżej). Nowy gaz = jeden wiersz w `gazy` w pliku `ciag.typ`.])

== Co tu jest założone (czyli kiedy wynik może być zły)

- *Sonda zbiera całą wiązkę (100 %).* Tak przyjęliśmy. Jeśli w rzeczywistości zbiera np. połowę, ciąg jest dwa razy większy.
- *Wszystkie jony to $"N"_2^+$ (lub średnie powietrze).* Gdyby część cząsteczek się rozpadła (N⁺ ma połowę masy), wynik się zmieni o kilkadziesiąt procent. Bez spektrometru mas nie sprawdzimy.
- *Wszystkie jony mają ładunek +1.* Jon z ładunkiem +2 dostaje 2× więcej energii z tego samego napięcia.
- *Prąd sondy to tylko jony.* W rzeczywistości jon uderzający w sondę wybija z niej elektrony, co zawyża prąd. Dodatkowo przy dużych napięciach (ostatnie punkty) sonda zbiera elektrony. W pomiarze wzorcowym odcinki od 450 V w górę stanowią około #fmt-pl(a.segmenty.filter(s => s.u >= 450).map(s => s.t).sum() / a.ciag * 100, digits: 0) % ciągu – tyle może być zawyżone.
- *Moc to tylko anoda.* Anty-katody i sondy nie mierzyliśmy; prawdopodobnie niewiele pobierają.
- *Napięcie sondy = energia jonu.* To działa tylko wtedy, gdy zero skali sondy jest w tym samym potencjale, w którym jony "startują". Jeśli nie, pik jest przesunięty.

= Jak zrobić nowy pomiar (checklista)

+ Zrób pomiar w tym samym formacie co poprzednie: CSV w `pomiary/ciag/`, 3 pierwsze linie to nagłówek, potem kolumny: napięcie detektora \[V\], prąd detektora \[mA\], prąd anody \[mA\]. Napięcie ma rosnąć i nie może się powtarzać.
+ Dopisz *jeden wiersz* do listy `pomiary-ciagu` w `ciag.typ` (nazwa pliku bez `.csv`, gaz, ciśnienie w hPa, napięcie anody, napięcie anty-katody).
+ Skompiluj pracę – nowy pomiar pojawi się sam w tabelach z plikami i wynikami (w pracy).
+ Chcesz też jego wykresy? Wstaw `#ciag-wykresy(ciag-analiza(pomiary-ciagu.last()))`.

#ciag-tabela-plikow(caption: [Wszystkie pliki z pomiarami ciągu. *Do sprawdzenia:* `pow8e-3.csv` (nazwa vs nagłówek) i `pow2.5e-4-siatka.csv` (pusty nagłówek).])

#ciag-tabela-wynikow()

== Funkcje do wielokrotnego użytku

Wszystkie są w `ciag.typ` (poza `derivative` i `graph` – te są w `graphs.typ`).

#figure(
  caption: [Funkcje do obsługi pomiarów ciągu.],
  text(size: 9pt, table(
    columns: (auto, 1fr, auto),
    align: (left, left, left),
    inset: 4pt,
    table.header(strong[Funkcja / zmienna], strong[Co robi], strong[Zwraca]),
    `pomiary-ciagu`, [Lista pomiarów – *tu dopisujesz nowe* (plik, gaz, ciśnienie, $U_a$, $U_"ak"$).], [tablica],
    `gazy`, [Masy i oznaczenia gazów. Nowy gaz dopisz też do `gasDensities`.], [słownik],
    `ciag-wczytaj(plik)`, [Czyta CSV z `pomiary/ciag/` (puste komórki → `none`).], [tablica wierszy],
    `ciag-analiza(m, u-min: 100)`, [*Główna funkcja*: ciąg, moc, sprawność, przepływ, pochodna – wszystko dla jednego pomiaru. `u-min` to dolna granica całkowania \[V\].], [słownik],
    `thrustSegments(u, i, masa, u-min)`, [Wkład każdego odcinka w ciąg (jak w tab. wyżej).], [tablica],
    `thrustFromRetarding(u, i, masa, u-min)`, [Sam ciąg w N z krzywej $I(U)$ ($u$ w V, $i$ w A, masa w kg).], [liczba (N)],
    `ciag-wykres-pradu(a)`, [Wykres prądu detektora w zależności od napięcia.], [rysunek],
    `ciag-wykres-rozniczki(a)`, [Wykres różniczki prądu detektora.], [rysunek],
    `ciag-wykres-gestosci(a)`, [Wykres gęstości ciągu względem prędkości jonów (całka pod krzywą = $T$).], [rysunek],
    `ciag-wykresy(a)`, [Te trzy wykresy naraz, z podpisami.], [3 rysunki],
    `ciag-tabela-plikow()`, [Tabela: pliki i warunki pomiaru.], [tabela],
    `ciag-tabela-wynikow()`, [Tabela: $I_a$, $P$, $Delta I$, $T$, $T slash P$.], [tabela],
    `ciag-tabela-gazow()`, [Tabela mas gazów.], [tabela],
    `pressureToFlowMgs(p)`, [Ciśnienie \[Pa\] → przepływ \[mg/s\] (kalibracja próżniomierza).], [liczba],
    `mgsToSccm(mgs, rho)`, [mg/s → sccm dla danego gazu.], [liczba],
    `fmt-pl(x, digits)`, [Liczba z przecinkiem dziesiętnym i "−".], [tekst],
    `derivative(y, x)`, [Różniczka numeryczna jak w Originie (`graphs.typ`).], [tablica],
    `graph(x, y, ...)`, [Wykres w stylu Origina (`graphs.typ`).], [wykres],
  )),
)

Co zawiera słownik z `ciag-analiza` (nazwy pól): `ciag` \[N\], `moc` \[W\], `sprawnosc` \[N/W\], `i-a` \[A\], `di-wiazki` \[A\], `przeplyw` \[sccm\], `masa` \[kg\], `u`, `i-d-ua` \[µA\], `d-i-d` \[µA/V\], `segmenty`, `gaz`, `m` (wiersz z listy pomiarów).

= Źródła

#bibliography("bibliography.bib", style: "ieee", title: none, full: false)
