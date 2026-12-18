#import "template.typ": *
#import "graphs.typ": *
#import "schematy.typ": *
#import "ciag.typ": *
#import "mathUnits.typ": *
#import "@preview/lilaq:0.6.0" as lq
// UWAGA: ta sama wersja co w Lilaqu (0.6.0) - zero trzyma ustawienia w globalnym stanie
// "num-state", więc obie paczki muszą używać jednej instancji. Więcej w graphs.typ.
#import "@preview/zero:0.6.1": num
#import "@preview/wrap-it:0.1.1": wrap-content

#show: thesis

// works best with screens captured on half of my home monitor, in 140% terminal size
#let terminal-oc-font-size = 10pt

// Domyślny zapis liczb w całej pracy: notacja naukowa, znak mnożenia ⋅, 3 miejsca
// po przecinku. Definicje słowników są w graphs.typ (`doc-num`/`doc-round`), bo osie
// wykresów współdzielą ten stan - `graph(...)` przywraca je po każdym diagramie.
#zero.set-num(..doc-num)
#zero.set-round(..doc-round)

// niech będzie pochyły bo to taka śmieszna nazwa własna
#let fancy-words = ("quadrupol", "LLM")
// case-insensitive version:
// #show regex("(?i)(" + fancy-words.join("|") + ")[\\w'’-]*"): emph
// case-sensitve:
#show regex("(" + fancy-words.join("|") + ")[\\w'’-]*"): emph

#title-page(
  "Charakteryzacja silnika jonowego wykonanego technikami MEMS",
  "Mateusz Soszyński",
  "dr inż. Piotr Szyszka",
  "Inteligentna Elektronika",
  2026,
)

#heading(numbering: none)[Streszczenie]
Rozwój małych satelitów stwarza zapotrzebowanie na zminiaturyzowane układy napędowe, które umożliwiają manewrowanie przy ograniczonej dostępnej przestrzeni i mocy. Odpowiedzią na te potrzeby ma być badany w pracy prototypowy silnik jonowy wykonany technikami MEMS. Wykorzystuje on pułapkę elektronową do jonizacji gazu oraz ekstrakcję jonów do wytwarzania ciągu.

Celem pracy była charakteryzacja silnika. Ze względu na prototypowy charakter konstrukcji istotną jej częścią było przygotowanie stanowiska próżniowego oraz rozwiązań umożliwiających pomiary i kontrolę warunków pracy. Przeprowadzono badania parametrów elektrycznych i generowanego ciągu, uwzględniając wpływ wybranych warunków pracy silnika.

Przeprowadzone badania pozwoliły określić wybrane właściwości silnika oraz zidentyfikować ograniczenia jego obecnej konstrukcji. Uzyskane wyniki stanowią punkt wyjścia do dalszych pomiarów i prac nad poprawą wykorzystania gazu roboczego. Przygotowane stanowisko umożliwia prowadzenie dalszych badań prototypu.

*Słowa kluczowe:* silnik jonowy, MEMS, napęd kosmiczny, charakteryzacja, ciąg, próżnia, jonizacja, przepływ gazu

#pagebreak()

#heading(numbering: none)[Abstract]
The development of small satellites creates a demand for miniaturized propulsion systems capable of maneuvering within limited space and power constraints. The prototype ion thruster fabricated using MEMS techniques and studied in this thesis is intended to address these needs. It uses an electron trap to ionize gas and extracts the resulting ions to generate thrust.

The aim of this thesis was to characterize the thruster. Due to the prototype nature of the design, an important part of the work was the preparation of a vacuum test setup and solutions for measurement and control of operating conditions. The thruster's electrical parameters and generated thrust were investigated, taking into account the influence of selected operating conditions.

The study made it possible to determine selected characteristics of the thruster and identify limitations of its current design. The results provide a starting point for further measurements and work on improving propellant utilization. The test setup enables further investigation of the prototype.

*Keywords:* ion thruster, MEMS, spacecraft propulsion, characterization, thrust, vacuum, ionization, gas flow

#pagebreak()

#outline(title: "Spis treści", depth: 3)



= Wprowadzenie

== Miniaturyzacja satelitów

Branża kosmiczna przez ostatnie lata bardzo dojrzała i stała się dynamicznym, bogatym w innowacje rynkiem. Przestała ona należeć do kilku największych organizacji rządowych świata, a rozmyła się na wiele nowych firm i start-upów, które szybko wprowadzają zmiany w tym, co leci na orbitę naszej planety. Powszechnie używa się terminu "New Space" na ten trend @newSpaceWiki.

Jednym z najważniejszych aspektów tych innowacji jest miniaturyzacja - wznoszenie ładunku w kosmos to ogromne koszty, a każdy kilogram mniej to zaoszczędzone tysiące dolarów (@rys-koszty-startow).
Pomógł tu fakt, że miniaturyzacja dotyczy niemal wszystkich technologii, których używamy - przykładowo, dzięki branży mobilnej, która naciskała na energooszczędność procesorów w telefonach, z tych samych wydajniejszych i mniejszych procesorów mogą korzystać firmy kosmiczne.

#rys(
  "images/cost-space-launches-low-earth-orbit.svg",
  [Mimo gwałtownego spadku kosztów w ciągu ostatniej dekady, wzniesienie kilograma ładunku na niską orbitę wciąż wynosi \~2000\$ @owid-space-exploration-satellites],
  width: 90%,
) <rys-koszty-startow>

//> Czy takie "wnioski w podpisie zdj" to git pomysł? Czy powinienem tu też dopisać sam opis zdjecia (że "grafika z world in data") ?

Postępy w miniaturyzacji otworzyły drogę tzw. nanosatelitom, czyli satelitom do 10~kg. W ostatnich 10 latach wzniesiono na orbitę już tysiące takich satelitów, a w 2026 roku spodziewa się wzniesienia ponad 600 (@rys-nanosaty).

#rys(
  "images/Nanosats_years_2026-07-31.svg",
  [Liczba wzniesionych nanosatelitów w ostatnich latach @nanosatsDatabase.],
  width: 95%,
) <rys-nanosaty>


== Nanosatelity a nanosilniki

Mimo wspomnianych postępów miniaturyzacji napęd wciąż jest dość kosztownym objętościowo elementem, z którego projektanci nanosatelitów często rezygnują. Wśród ponad trzech tysięcy łącznie wzniesionych nanosatelitów jedynie \~280 posiada napęd @nanosatsDatabase.

Takie decyzje projektantów mogły być powodowane tym, że dotychczas nanosatelity wykonywały bardzo proste, krótkoterminowe misje. To jednak się zmienia, a załączony napęd zapewnia szereg możliwości:


*Utrzymywanie orbity*

Niska orbita okołoziemska to obszar, w którym wciąż występuje szczątkowa atmosfera. Stawia ona opór satelitom i z czasem wytraca ich prędkość, tym samym obniżając orbitę i prowadząc do upadku na Ziemię.

Zespołowi eksperymentalnego nanosatelity Beihangkongshi-1 udało się za pomocą silnika jonowego wykonać manewr podtrzymywania orbity, widoczny na @rys-orbita-beihang.

#rys(
  "images/41586_2021_4015_Fig4_HTML.webp",
  [a) Wysokość orbity satelity w ciągu trzech miesięcy - manewry 1A i 1B pokazują powrót do pierwotnej wysokości @rafalskyi2021iodine.],
  width: 90%,
) <rys-orbita-beihang>

W innym przypadku napęd bazujący na wodzie pozwolił satelicie Star Sphere 1 przedłużyć swoją misję o 2,5 roku @nasaSoa2026 (s. 83).


*Podnoszenie orbity*

Nanosatelity są zazwyczaj wypuszczane jednocześnie ze wspólnego kontenera na tej samej niskiej orbicie - napęd pozwala na jej podniesienie. Wspomniane wcześniej eksperymenty z nanosatelitą Beihangkongshi-1 pozwoliły na podniesienie orbity o 3 km.


*Unikanie kolizji*

Mimo ogromu przestrzeni na orbicie Ziemi unikanie kolizji może być konieczne w przypadku licznie zgrupowanych konstelacji, jak np. Starlink. Takie możliwości zaprezentowały np. NorSat-TD, GSM-T @nasaSoa2026 (s. 86, 89) czy wspomniany wcześniej Beihangkongshi-1 @rafalskyi2021iodine.


*Deorbitacja po zakończeniu misji*

Wraz z rosnącą liczbą satelitów na orbicie pojawia się konieczność kontroli ich deorbitacji - w 2022 roku amerykańska komisja FCC narzuciła zasadę obowiązkowej deorbitacji satelity do 5 lat po zakończeniu jego misji @fcc2022deorbit. Dla satelitów bez napędu jest to wyzwanie - "Jak się zdeorbitować, kiedy nie ma nad tym kontroli?". Projektanci *muszą* więc tak modelować ich trajektorie, żeby same mimowolnie opadały niżej. Kontrola nad deorbitacją umożliwiłaby więc planowanie dłuższych misji nanosatelitów.


*Misje poza niską orbitą Ziemi*

#let marcoText = par[Znaczna większość misji nanosatelitów jest na niskiej orbicie ziemskiej, ale zaczyna się dostrzegać ich potencjał na dalsze odległości - w 2018 roku satelita MarCO #footnote[Mars Cube One - nazwa wprost mówi, że jest to pierwszy _cubesat_ lecący na Marsa.] (@rys-marco) wykonał z sukcesem pierwszą misję nanosatelity na Marsie @jpl2018marco. Przy takich odległościach napęd do korekcji trajektorii jest obowiązkowy.]

#let marcoImg = [#rys("images/marco.jpg", [Satelita Mars Cube One @jpl2018marco.], width: 6cm) <rys-marco>]

#wrap-content(marcoImg, marcoText, align: bottom + right)


== Technologie silników

Na dzień dzisiejszy dysponujemy wieloma rodzajami silników - każdy rodzaj cechuje się typowymi dla siebie parametrami. Najważniejsze z nich to:
- ciąg - siła, którą silnik może wytwarzać (w niutonach),
- impuls właściwy - stosunek wytwarzanego ciągu do masy zużywanego paliwa (w sekundach),
- pobierana moc elektryczna - ile minimalnie/maksymalnie watów pobiera silnik w jednym momencie (w przypadku elektrycznych; w watach).

Dla nanosatelitów najważniejszy z nich trzech jest impuls właściwy - im większy, tym więcej ciągu można wytworzyć z takiej samej ilości gazu, a tym samym zmniejszyć objętość konstrukcji. Pobierana moc również jest ważna, ponieważ nanosatelity typowo dysponują maksymalnie 100 W. Maksymalny ciąg jest drugorzędny, ponieważ silnik może działać przez kilka miesięcy, żeby uzyskać ten sam efekt co mocniejszy silnik w krótszym czasie.


*Chemiczne*

Silniki chemiczne to w przypadku nanosatelitów głównie te wykorzystujące skompresowany gaz ("_cold gas thrusters_"). Ich konstrukcja jest dzięki temu bardzo prosta - wymagają tylko zbiornika na gaz i zaworu.

Są w stanie zapewnić szeroki zakres ciągu (10 #uN - 3,6 N), jednak mają bardzo mały impuls właściwy w porównaniu z elektrycznymi (40 - 110 s) @nasaSoa2026.

Przykładem zastosowania jest wspomniany wcześniej satelita Mars Cube One @jpl2018marco.

*Elektryczne*

W silnikach elektrycznych gaz rozpędzany jest energią elektryczną z ogniw słonecznych satelity, a nie energią paliwa. W silniku chemicznym prędkość wyrzutu ogranicza energia zgromadzona w paliwie, a w elektrycznym - jedynie budżet mocy. Dzięki temu impuls właściwy może być wielokrotnie wyższy niż w silnikach chemicznych.


==== Gridded ion thrusters (GIT)

// > zrobić slop check

Silniki jonowe z siatkami rozdzielają jonizację od przyspieszania: gaz jest najpierw jonizowany w komorze wyładowczej (wyładowaniem elektrycznym albo polem radiowym), a jony są wyciągane z plazmy i rozpędzane przez zestaw siatek pod wysokim napięciem @nasaSoa2026. Potrzebują też neutralizatora - katody, która emituje za wylotem elektrony, żeby wyrzucone jony nie zostawiały ładunku na satelicie @nasaSoa2026.

Osiągają ciąg 0,1 - 20 #mN i jedne z najwyższych impulsów właściwych - 500 - 3000 s @nasaSoa2026, przy poborze mocy rzędu kilkudziesięciu watów @nasaSoa2026. Wadą jest sam mechanizm ekstrakcji: jony odpychają się nawzajem, co ogranicza maksymalny ciąg, a siatki - odległe od siebie o ułamki milimetra - z czasem erodują i potrafią się zwierać @nasaSoa2026.

Przykładem zastosowania jest wspomniany wcześniej Beihangkongshi-1, którego silnik NPT30-I2 był pierwszym elektrycznym napędem zasilanym jodem na orbicie @rafalskyi2021iodine. Dla tej pracy istotna jest jeszcze jedna zaleta: skoro jonizacja i przyspieszanie są rozdzielone, prędkość wyrzutu wynika wprost z napięcia siatek, więc ciąg da się wyliczyć z prostych pomiarów elektrycznych @nasaSoa2026. Silnik będący tematem tej pracy jest silnikiem dokładnie tego typu, wykonanym w technologii MEMS. Przykładowy silnik tego typu pokazuje @rys-git.

#let h = 5cm
#grid(
  columns: 2,
  [#rys(
    "images/Electrostatic_ion_thruster-en.svg",
    [Schemat silnika GIT @raisanen_electrostatic_ion_thruster.],
    height: h,
  ) <rys-git-schemat>],
  [#rys("images/git.jpg", [Przykładowy silnik GIT firmy ThrustMe @thrustmeNpt30.], height: h)<rys-git>],
)


==== Hall effect thrusters (HET)

Silniki z efektem Halla działają na podobnej zasadzie co GIT, ale zamiast siatek wykorzystują skrzyżowane pola elektryczne i magnetyczne. Osiągają ciąg 0,25 - 55 mN i impuls właściwy 200 - 1920 s @nasaSoa2026. W porównaniu z silnikami jonowymi z siatkami dają większy ciąg przy tej samej mocy, ale kosztem niższego impulsu właściwego @krejci2018ieee.

To najliczniej latający napęd elektryczny w kosmosie - napędza konstelacje Starlink i OneWeb @nasaSoa2026. Na nanosatelitach praktycznie się jednak nie pojawia - najmniejszy silnik Halla, który poleciał (BHT-200), wymagał aż 250 W. Przez swoją zasadę działania są też trudne w miniaturyzacji @moskovitz2026lowpower. Przykładowy model na @rys-hall.

#let h = 5cm
#grid(
  columns: 2,
  [#rys(
    "images/hall-thruster-diagram.jpg",
    [Schemat silnika HET @staack_wfm_hall_thruster.],
    height: h,
  )<rys-hall-schemat>],
  [#rys("images/hall.jpg", [Przykładowy silnik Halla firmy SETS @hallThrusterSt100.], height: h) <rys-hall>],
)


==== Electro-spray

Silniki elektrosprej nie mają komory wyładowczej jak silniki Halla i GIT - pole elektryczne wyciąga i wypycha zjonizowane krople paliwa z ostrych, mikroskopijnych końcówek połączonych ze zbiornikiem. Paliwem jest ciecz jonowa albo ciekły metal, a konstrukcja jest bardzo prosta: nie potrzeba zbiornika pod ciśnieniem ani zaworu, a zasilanie jest rzędu kilku watów. Są też dzięki temu łatwe w miniaturyzacji, co widać na @rys-electrospray.

Osiągają ciąg 20 #uN - 20 #mN i impuls właściwy 225 - 3000 s @nasaSoa2026. Ich wadą jest sam strumień - rozpylane kropelki przewodzą prąd i mogą osadzać się na elementach satelity, zanieczyszczając je i powodując zwarcia.

Pokrewna odmiana na ciekłym metalu ("_FEEP_") jest najczęściej latającym napędem elektrycznym w klasie nanosatelitów - 194 systemy firmy Enpulsion poleciały na 79 satelitach @enpulsionHeritage.

#let h = 7cm
#grid(
  columns: (45%, 55%),
  [#rys(
    "images/spray-diagram.jpg",
    [Schemat silnika elektrosprej @ackerman2015ion.],
    height: h,
  )<rys-electrospray-schemat> ],
  [#rys(
    "images/electrospray.jpg",
    [Małe silniki elektrosprej testowane przez badaczy z MIT @electrosprayMitNews.],
    height: h,
  ) <rys-electrospray>],
)


= Silnik MEMS i cel pracy

// STRUKTURA PUŁAPKI ELEKTRONOWEJ BAZUJĄCA NA KONSTRUKCJI PUŁAPKI PENNINGA

// Znajdź sobie:
// - jak działają pompy jonowe

Odpowiedzią na brak małych silników GIT jest zaprojektowany przez dr inż. Piotra Szyszkę prototypowy silnik jonowy MEMS - działa on na podobnej zasadzie co silniki GIT, jednak rozmiarem i mocą konkuruje z silnikami elektrosprej.

Silnik działa na zasadzie ekstrakcji jonów przez apertury po zjonizowaniu gazu w pułapce elektronowej, bazującej na konstrukcji pułapki Penninga (@rys-sym).

#rys("images/mems-symulacja-1.jpg", [Symulacja działania silnika.], width: 12cm) <rys-sym>

Sama jego konstrukcja jest nieskomplikowana - składa się z 3 równoległych płytek krzemowych, magnesu i kanalika doprowadzającego gaz. Na @rys-konstrukcja-silnika widać również elektrodę 5 - służy ona do pomiaru ciągu silnika poprzez wychwytywanie jonów. Siatka przed elektrodą (4) wyłapuje latające elektrony, aby nie zakłócały pomiaru. Geometrię poszczególnych płytek elektrod przedstawia @rys-elektrody.

#rys-oznaczony("images/3d-enc/pic-all-zoom.jpg", [Konstrukcja silnika:], radius: 7pt, width: 11cm, (
  (x: 75%, y: 60%, opis: "katoda"),
  (x: 55%, y: 55%, opis: "anoda"),
  (x: 33%, y: 50%, opis: "antykatoda"),
  (x: 80%, y: 33%, opis: "siatka filtrująca jony"),
  (x: 75%, y: 27%, opis: "sonda wychwytująca jony"),
  (x: 55%, y: 75%, opis: "miejsce na magnes."),
)) <rys-konstrukcja-silnika>


#figure(caption: [Obrys elektrod silnika - kolejno katoda, anoda i antykatoda.], grid(
  gutter: 2cm,
  columns: 3,
  image("images/katoda.svg"), image("images/anoda.svg"), image("images/anty-katoda.svg"),
)) <rys-elektrody>

Podczas pracy wylatujące z silnika jony tworzą plazmę, która świeci na niebiesko (@rys-plazma). Skalę rozmiarów silnika widać na @rys-mems-lapa.

#let h = 4.5cm
#grid(
  columns: (70%, 30%),
  [#rys("images/iron-man.jpg", [Silnik świecący plazmą podczas pracy.], height: h) <rys-plazma>],
  [#rys("images/mems-w-lapie.jpg", [Silnik w dłoni.], height: h) <rys-mems-lapa>],
)

*Cel pracy*

Celem mojej pracy jest scharakteryzowanie owego silnika - jego parametrów elektrycznych (np. charakterystyki prądowo-napięciowej) oraz fizycznych (np. generowanego ciągu). Z racji prototypowego etapu projektu oraz konieczności pracy w próżni duża część pracy została poświęcona przygotowaniu stanowiska pomiarowego oraz zaprojektowaniu jego autorskich elementów.

Charakterystyki pozwolą na określenie użyteczności i potencjalnych obszarów zastosowań rozwiązania, a przygotowane stanowisko pozwoli na dalszy, sprawniejszy rozwój projektu.


= Materiały i metody

Przeprowadzenie charakteryzacji silnika wymagało przygotowania stanowiska pomiarowego (@rys-stanowisko, @rys-stanowisko-zdjecie), zdolnego odtworzyć warunki kosmiczne i zasilać silnik. Składają się na nie:
- komora próżniowa,
- zasilacz wysokonapięciowy,
- aparatura pomiarowa.

Większość standardowych przyrządów była dostępna na miejscu, jednak żeby wpisać w nie silnik, musiałem opracować autorskie rozwiązania:
- obudowę silnika, drukowaną w 3D,
- oprogramowanie do zbierania pomiarów z mierników,
- automatyczną kontrolę zaworu komory próżniowej.

// > slop: Silnik znajduje się wewnątrz komory próżniowej, która jest cały czas odpompowywana pompą próżniową. Ciśnienie w komorze mierzy próżniomierz, a gaz roboczy (azot lub powietrze) trafia do silnika ze źródła gazu przez zawór iglicowy. Zawór obraca silnik krokowy, sterowany przez Arduino - to ono odczytuje sygnał z próżniomierza i utrzymuje zadany przepływ (rozdział o automatycznej kontroli zaworu).
//
// > Elektrody silnika zasilane są z zasilacza wysokonapięciowego, ustawianego ręcznie: anoda napięciem $U_"a"$, anty-katoda $U_"ak"$, a sonda wychwytująca jony napięciem $U_"d"$. Prąd anody oraz napięcia $U_"a"$ i $U_"ak"$ mierzą trzy multimetry. Wszystkie odczyty (multimetry i Arduino) zbiera komputer z programem quadrupole.

#figure(
  schemat-stanowiska(),
  caption: [
    Schemat blokowy stanowiska pomiarowego. Numery elektrod według @rys-konstrukcja-silnika.
  ],
) <rys-stanowisko>

#rys-oznaczony(
  "images/stanowisko.jpg",
  [Stanowisko pomiarowe:],
  (
    (x: 50%, y: 45%, opis: "Komora próżniowa"),
    (x: 9%, y: 53%, opis: "Próżniomierz"),
    (x: 78%, y: 14%, opis: "Zasilacz wysokonapięciowy"),
    (x: 75%, y: 75%, opis: "Multimetry"),
    (x: 18%, y: 70%, opis: "Komputer"),
    (x: 18%, y: 18%, opis: "Woltomierz EuroMeasure"),
    (x: 40%, y: 18%, opis: "Zasilacz do EuroMeasure"),
  ),
) <rys-stanowisko-zdjecie>

== Obudowa silnika

Aby umieścić silnik w komorze próżniowej oraz przeprowadzać na nim eksperymenty, konieczne było zaprojektowanie obudowy, która:
- zmieści się w wąskiej tubie komory,
- połączy elektrycznie silnik z wyprowadzeniami poza komorą,
- doprowadzi gaz precyzyjnie do silnika,
- umożliwi szybką wymianę jego elementów.

Jako połączenie silnika ze światem zewnętrznym wykorzystaliśmy złącze, które było już wykorzystywane w innych projektach (@rys-obudowa-druk). Posiada ono płytkę PCB z otworem przepuszczającym gaz z zaworu oraz goldpiny połączone ze szczelnymi wyprowadzeniami na zewnątrz. Jako pierwszy etap projektowania obudowy zamodelowałem tę właśnie płytkę, a następnie dodawałem wokół niej kolejne elementy.

Pierwszy element (@rys-obudowa-tyl-przekroj, niebieski) jest złączem do otworu na gaz oraz otacza listwę żeńskich goldpinów, dzięki czemu całość jest stabilna mechanicznie. Drugi element (szary) zapewnia właściwą strukturę silnika:
- 5 szczelin na elementy, z otworami na pogo-piny do kontaktu elektrycznego,
- kanał przekierowujący gaz między anodę a antykatodę,
- miejsce na magnes.

Ostatnim elementem obudowy jest zatyczka (biała), którą nakłada się na otwartą część obudowy - zapobiega wydostawaniu się gazu bokiem.

#figure(caption: [Obudowa silnika z zatyczką i w przekroju.], {
  grid(
    columns: 2,
    image("images/3d-enc/all-angle.png"),
    // image("images/3d-enc/si_hs-angle-back.png"),
    // image("images/3d-enc/si_hs-angle.png"),
    // image("images/3d-enc/si_hs-side.png"),
    // image("images/3d-enc/si_hs-side-section.png"),
    image("images/3d-enc/si_hs-angle-section.png"),
  )
}) <rys-obudowa-tyl-przekroj>

Zaprojektowaną obudowę wydrukowałem na drukarce żywicznej Asiga (@rys-obudowa-druk). Posiada ona bardzo dużą precyzję, dzięki czemu wszystkie elementy idealnie do siebie pasowały - jest to szczególnie ważne w miejscach łączeń, przez które będzie przepływał gaz.

Drugim powodem wykorzystania drukarki żywicznej jest fakt, że w wydruku nie będą gromadzić się i wydostawać powietrze i wilgoć - tak dzieje się z wydrukami FDM przez ich porowate warstwy.

#figure(
  grid(
    columns: 2,
    image("images/3d-enc/pic-goldpin_hs-3.jpg"), image("images/3d-enc/pic-all.jpg"),
  ),
  caption: [Wydrukowana obudowa na płytce PCB.],
) <rys-obudowa-druk>

// > bardzo z dupy zdanie które nie wiem gdzie indziej wepchnąć xd a myśle że powinno sie pojawić, chociażby żeby klepać cytowania

Cały model wykonałem w programie Onshape @onshape.

== Urządzenia do pomiarów i ich automatyzacja

=== Wspólne oprogramowanie - "quadrupole"

Przeprowadzanie pomiarów na silniku wymaga powiązania odczytów z wielu urządzeń (często różnych marek) - napięcia głównego zasilacza, prądu przepływającego przez silnik czy ciśnienia w komorze. Większość nowoczesnych przyrządów posiada jakiś rodzaj interfejsu z komputerem i dedykowane oprogramowanie - interfejsy te różnią się, jednak są stosunkowo proste.

Okazało się, że w laboratorium dostrzeżono już ten problem i powstało oprogramowanie "quadrupole"#footnote[Nazwa pochodzi od pierwszego projektu, w którym był stosowany - stanowiska pomiarowego kwadrupolowych spektrometrów mas. Jest jednak dalej rozwijany do innych projektów.] (@rys-quadrupole) @quadrupole. Posiada ono zbiór skryptów, które sprowadzają komunikację z każdym przyrządem do wspólnej bazy, co umożliwia wykreślanie danych z nich na wspólnym wykresie i zapis pomiarów do pliku.

W quadrupole'u nie było obsługi mierników, z których korzystałem, dlatego zacząłem ją implementować we własnej kopii programu @quadrupoleFork.

#rys(
  "images/quadrupole-ss.png",
  [Program quadrupole połączony z przepływomierzem Alicat.],
  width: 12cm,
) <rys-quadrupole>

==== Wykorzystanie sztucznej inteligencji do implementacji

Zadanie implementacji komunikacji z przyrządami jest zadaniem zasadniczo powtarzalnym:
- znaleźć dokumentację producenta w internecie,
- napisać kod, który odczyta komendy wysyłane po USB,
- dostosować odczyt do formatu wymaganego przez quadrupole.

Wykorzystałem w tym celu środowisko programistyczne wykorzystujące modele LLM#footnote["Large Language Model" - "Duży Model Językowy", czyli model uczenia maszynowego, który posługuje się naturalnym językiem.] "OpenCode" @opencode, a w nim modele "DeepSeek V4.1 Flash" @deepseekai2026deepseekv41flash oraz "GLM-5.3-Flash" @glm5team2026glm5vibecodingagentic, z racji ich niskiego kosztu i prędkości. Otrzymywały one następujące zadanie:

#[
  #set par(first-line-indent: 0pt)

  > "Do tego komputera podłączony jest miernik _XYZ_, który obecnie odczytuje _ABC_. Skomunikuj się z nim oraz napisz jego implementację w quadrupole." (@rys-oc-qp-ut61-1)

  LLM następnie wyszukiwał dokumentację producenta (lub wręcz sam dekodował komunikaty USB, jeśli jej nie znalazł - @rys-oc-qp-ut61-2), pisał implementację na wzór już istniejących oraz uruchamiał napisany kod i sprawdzał, czy poprawnie odczytuje spodziewane "_ABC_".
]

Po wykonaniu zadania sprawdzałem wygenerowany kod i jego działanie - w znacznej większości przypadków nie wymagał poprawek.

#figure(
  terminal(read("images/oc-qp-ut61-1.txt"), font-size: terminal-oc-font-size),
  kind: image,
  caption: [Zapytanie o implementację komunikacji z miernikiem UT61E+ w quadrupole.],
) <rys-oc-qp-ut61-1>

#figure(
  terminal(read("images/oc-qp-ut61-2.txt"), font-size: terminal-oc-font-size),
  kind: image,
  caption: [LLM samodzielnie odkodowujący protokół komunikacji z miernikiem.],
) <rys-oc-qp-ut61-2>

=== Próżniomierz jako alternatywa dla przepływomierza

Początkowo do pomiaru przepływu gazu używaliśmy przepływomierza "Alicat Mass Flow Meter M". Okazało się jednak, że zakresy, w których poprawnie pracuje (>0,5 sccm), nie wystarczają dla przepływów, przy których chcemy testować silnik ($0.1 ~ 1.0 sccm$).

Założyliśmy, że skoro pompa próżniowa cały czas odprowadza tyle samo gazu, to po ustabilizowaniu się próżni musi występować korelacja między przepływem doprowadzanym do komory a ciśnieniem. Zebrane pomiary potwierdziły tę teorię (@wykres-przeplyw-cisnienie).

#let (pressure-pa, mass-flow) = lq.load-txt(
  read("sccm equals f(U_prozniomiez)/filter/steady_points.csv"),
  delimiter: ",",
  skip-rows: 1,
  usecols: (4, 2),
  converters: (rest: float, "4": u => calc.pow(10, (1.667 * (float(u)) - 9.333)), "6": v => v),
)

#figure(
  graph(
    pressure-pa,
    mass-flow,
    xscale: "log",
    yscale: "log",
    xlim: (0.001, 0.1),
    ylim: (0.001, 0.1),
    xlabel: [Ciśnienie [Pa]],
    ylabel: [Strumień masy [mg/s]],
    fit: "poly3",
    width: 90%,
    height: 8cm,
  ),
  caption: [Funkcja strumienia masy w zależności od ciśnienia w komorze.],
) <wykres-przeplyw-cisnienie>

Stosunkowo dobrze pasująca okazała się funkcja sześcienna. Tak więc odczyty z próżniomierza we wszystkich pomiarach traktowaliśmy jako odczyt przepływu po przeliczeniu przez:

$ y["mg/s"] = f(x["Pa"]) = -81.755 * x^3 + 12.655 * x^2 + 0.29 * x + 2.17 * 10^(-3) $

a następnie przeliczeniu mg/s na sccm.

== Automatyczna kontrola zaworu

Przepływ gazu do silnika regulowany jest zaworem iglicowym. W celu uzyskania żądanego przepływu w teorii wystarczyłoby więc nastawić pokrętło w miejsce, w którym przepływomierz/próżniomierz wskaże dany pomiar.

W praktyce jednak okazało się, że cały układ - gdzie gaz wpływa przez zawór, rozpręża się w komorze, a następnie jest odpompowywany przez pompę próżniową - ma długi okres stabilizacji. Często przeprowadzanie charakterystyki kończyło się z 80% przepływu początkowego, co czyniło go mało wiarygodnym.

Zaprojektowałem więc system aktywnej kontroli przepływu z regulatorem PID. Sygnał z próżniomierza jest bezpośrednio podłączony do Arduino, które steruje silnikiem krokowym, aby utrzymywać przepływ na zadanym poziomie.

==== Projekt części mechanicznych

Analogicznie jak w przypadku obudowy silnika, w pierwszej kolejności zamodelowałem sam zawór, a następnie resztę części dookoła niego (@rys-kretacz-model).


#rys-oznaczony("images/kretacz/all.png", [Model nakładki utrzymującej silnik krokowy na zaworze:], width: 11cm, (
  (x: 15%, y: 35%, opis: "zawór iglicowy (niebieski)"),
  (x: 70%, y: 60%, opis: "silnik krokowy"),
  (x: 40%, y: 40%, opis: "nakładka na pokrętło"),
  (x: 55%, y: 30%, opis: "nakładka utrzymująca silnik"),
)) <rys-kretacz-model>


// > tu tak samo z dupy zdanie jak z obudową. może też w jakimś ogólnikowym rozdziale o "używanych narzędziach" będzie to?

Model uchwytu, tak samo jak obudowy silnika, w całości zaprojektowałem w Onshape @onshape. Wydrukowałem go na własnej drukarce Prusa Mini, ponieważ wydruk FDM jest szybszy i wytrzymalszy od żywicznego (@rys-kretacz-irl).

#rys-oznaczony("images/kretacz/irl.jpg", [Wydrukowana konstrukcja zamontowana na zaworze.], radius: 8pt, width: 11cm, (
  (x: 10%, y: 20%, opis: "komora próżniowa"),
  (x: 50%, y: 25%, opis: "zawór iglicowy (niebieski)"),
  (x: 85%, y: 25%, opis: "silnik krokowy przymocowany nakładką"),
  (x: 30%, y: 80%, opis: "Arduino sterujące systemem"),
)) <rys-kretacz-irl>

==== Kod sterownika

Analogicznie jak w przypadku obsługi mierników w quadrupole, cały kod do sterownika został napisany przez model LLM - tym razem wykorzystałem większy model "Claude Sonnet 5.5" @anthropic2026sonnet55 z racji jego wysokich wyników w testach naukowych @openrouter2026compare_sonnet55_v41flash. W zapytaniu (@rys-oc-kretacz) wyszczególniłem:
- docelowy mikrokontroler (Arduino Nano),
- urządzenia, z którymi sterownik będzie pracował:
  - komorę próżniową z zaworem,
  - sterownik silnika krokowego,
  - próżniomierz i jego sygnał wyjściowy,
- notatki z wcześniejszymi obliczeniami dla próżniomierza,
- wymagane tryby działania, sterowane przez USB:
  - ręczny, podając stopnie obrotu zaworu,
  - automatyczny, stabilizujący ciśnienie,
  - automatyczny, stabilizujący przepływ,
- odczyt ciśnienia i przepływu po USB.

W otrzymanym kodzie dostosowałem prędkości obrotowe silnika oraz parametry PID do rzeczywistych warunków.

#figure(
  terminal(read("images/oc-kretacz-1-2.txt"), font-size: 8.7pt),
  kind: image,
  caption: [Zapytanie do OpenCode o sterownik do automatycznej kontroli zaworu oraz odpowiedź LLM'a z opisem funkcji i instrukcjami użycia.],
) <rys-oc-kretacz>

Analogicznie jak z profesjonalnymi miernikami, poprosiłem LLM'a o zaimplementowanie obsługi sterownika zaworu w quadrupole (@rys-oc-qp-kretacz) - zadawania docelowego ciśnienia oraz jego odczytu.

#figure(
  terminal(read("images/oc-qp-kretacz-1.txt"), font-size: terminal-oc-font-size),
  kind: image,
  caption: [Zapytanie do OpenCode o implementację sterownika zaworu w quadrupole.],
) <rys-oc-qp-kretacz>


==== Kalibracja ADC w Arduino

Dzięki odczytowi próżniomierza przez sterownik zaworu mogliśmy oszczędzić sobie dodatkowych mierników na stanowisku. Obniżałoby to jednak precyzję tego odczytu, ponieważ:
- przetwornik ADC w Arduino jest niższej jakości,
- sygnał z próżniomierza 0-10 V jest przepuszczany przez dzielnik napięcia 1:2, a następnie mnożony razy 2 - tolerancja rezystorów może dodać odchyłek.

Przygotowałem więc charakterystykę napięciowo-napięciową między wskazaniem Arduino a miernika EuroMeasure, który jest najdokładniejszym w laboratorium (@wykres-kalibracja-adc).

#let (arduino-v, em-v) = lq.load-txt(
  read("kretacz/euromeasure_vs_arduino.csv"),
  delimiter: "\t",
  skip-rows: 2,
  usecols: (0, 1),
  // ostatnia kolumna (data jako napis) nie jest liczbą
  converters: (rest: float, "3": v => v),
)
// plik zawiera odczyt Arduino po dzielniku 1:2 – przeliczamy na napięcie wejściowe
#let arduino-v = arduino-v.map(v => v * 2)

#figure(
  graph(
    arduino-v,
    em-v,
    xlabel: [Napięcie Arduino [V]],
    ylabel: [Napięcie EuroMeasure [V]],
    fit: "linear",
    width: 60%,
    height: 5cm,
  ),
  caption: [Napięcie na mierniku EuroMeasure w funkcji napięcia odczytanego przez Arduino.],
) <wykres-kalibracja-adc>

Wynika z niego, że odczyt z Arduino należy przeliczyć funkcją:

$ y = x*1.02 - 0.0236 $

Wdrożenie tej kalibracji w kodzie sterownika pokazuje @kod-kalibracja.

#figure(supplement: "Kod", caption: [Skalibrowana funkcja odczytu napięcia.], [
  ```cpp
  // Składniki A i B
  const float CAL_GAIN = 1.02f;
  const float CAL_OFFSET = 0.0236f;

  float readVoltage() {
    float vcc = readVcc();
    analogRead(PIN_ADC);
    // Uśrednianie 16 odczytów
    long sum = 0;
    for (int i = 0; i < 16; i++) sum += analogRead(PIN_ADC);
    // Kalibracja odczytu z napięciem zasilania
    float v = sum / 16.0f / 1023.0f * vcc * DIVIDER;
    // Kalibracja funkcją liniową
    return v * CAL_GAIN + CAL_OFFSET;
  }
  ```]) <kod-kalibracja>


= Pomiary

== Charakterystyki prądowo-napięciowe

Charakterystyka prądowo-napięciowa to podstawowy pomiar, który pozwoli np. znaleźć napięcie anody, przy którym płynie największy prąd - a więc jest generowana największa liczba jonów (@wykres-iv-anody).

#let sccm-list = ("0.12", "0.15", "0.17", "0.265")
#let sccm-pl(sccm) = sccm.replace(".", ",")
#let i-a-series(sccm) = {
  let (u-a, i-a) = lq.load-txt(
    read("pomiary/i_a-u_a/u_ak_100V/u_ak_100V sccm_" + sccm + ".csv"),
    delimiter: "\t",
    skip-rows: 2,
    usecols: (1, 2),
    // ostatnia kolumna (czas jako napis) nie jest liczbą – pomijamy jej konwersję
    converters: (rest: float, "8": v => v),
  )
  // I_a jest zapisane w A – przeliczamy na µA dla czytelności osi
  (x: u-a, y: i-a.map(v => v * 1e6), label: [#sccm-pl(sccm)~sccm])
}

#figure(
  caption: [
    Charakterystyki prądowo-napięciowe anody dla różnych przepływów. Stałe:

    $U_"ak" = 100 volt$.
  ],
  graph(
    none,
    sccm-list.map(i-a-series),
    width: 10cm,
    height: 8cm,
    xlim: (600, 1600),
    ylim: (0, 350),
    xlabel: [$U_"a"$ [V]],
    ylabel: [$I_"a"$ [µA]],
    legend-pos: top + right,
  ),
) <wykres-iv-anody>

Charakterystykę przeprowadziłem dla różnych przepływów gazu, żeby zobaczyć też, jakie ma on znaczenie. Widać, że dla $Q = 0.12 sccm$ silnik nie generuje jonów w żadnym stopniu - dopiero przy $Q approx 0.15 sccm$ charakterystyka nabiera kształtu. W kolejnych seriach prąd maksymalny rośnie wraz z większym przepływem.

Optymalne napięcie dla anody przypada na 1000 V i właśnie z takim parametrem była przeprowadzana reszta pomiarów.


== Kondycjonowanie silnika

Podczas przeprowadzania pomiarów zauważyłem, że pierwsze zawsze wychodziły bardzo niespójne, za to po paru próbach później wyglądały znacznie lepiej. Sprawdziłem więc, jak silnik zachowuje się od pierwszego uruchomienia danego dnia, pozostawiony na dłużej ze stałym zasilaniem (@wykres-wygrzewanie):

#let firstTime = -1.0
#let (time, I_a) = lq.load-txt(
  read("pomiary/i_a-u_a/u_ak_100V sccm_0.15 u_a_1000V stabilnosc przed wygrzaniem.csv"),
  delimiter: "\t",
  skip-rows: 60,
  usecols: (0, 2),
  converters: (
    rest: float,
    "6": v => v,
  ),
)
#let lastRow = 1700
#let (time, I_a) = (time.slice(0, lastRow), I_a.slice(0, lastRow))
#let firstTime = time.at(0)
#let (time, I_a) = (time.map(t => (t - firstTime) / 60), I_a.map(i => i * 1e6))

#figure(
  caption: [
    Prąd anody podczas wygrzewania przy stałych:

    $U_"a" = 1000" V"$, $U_"ak" = 100 "V", Q = 0.15 sccm$.
  ],
  graph(
    time,
    I_a,
    xlabel: "Czas [min]",
    ylabel: [Prąd anody \[#(sym.mu)A\]],
    width: 12cm,
    height: 5cm,
  ),
) <wykres-wygrzewanie>

Jak widać, nieustabilizowany silnik dodawał aż 140 #uAmp do prądu anody. Źródłem tego jest najpewniej wilgoć i wszelakie cząsteczki, które osiadły na powierzchni silnika podczas nieobecności w laboratorium. Różnicę w charakterystyce przed i po pokazuje @wykres-wygrzanie-porownanie.

#figure(
  caption: [
    Charakterystyka prądowo-napięciowa przed i po wygrzaniu. Stałe:

    $U_"ak" = 100 volt, Q = 0.15 sccm$.
  ],
  grid(
    columns: 2,
    {
      let (u-a, i-a) = lq.load-txt(
        read("pomiary/i_a-u_a/u_ak_100V sccm_0.15 przed wygrzaniem.csv"),
        delimiter: "\t",
        skip-rows: 2,
        usecols: (1, 2),
        converters: (rest: float, "6": v => v),
      )
      let (u-a, i-a) = (u-a, i-a.map(i => i * 1e6))
      graph(
        u-a,
        i-a,
        height: 128pt,
        xlim: (600, 1600),
        xlabel: [$U_"a"$ [V]],
        ylabel: [$I_"a"$ [µA]],
      )
    },
    {
      let (u-a, i-a) = lq.load-txt(
        read("pomiary/i_a-u_a/u_ak_100V sccm_0.15 po wygrzaniu.csv"),
        delimiter: "\t",
        skip-rows: 2,
        usecols: (1, 2),
        converters: (rest: float, "6": v => v),
      )
      let (u-a, i-a) = (u-a, i-a.map(i => i * 1e6))
      graph(
        u-a,
        i-a,
        xlim: (600, 1600),
        height: 128pt,
        xlabel: [$U_"a"$ [V]],
        ylabel: [$I_"a"$ [µA]],
      )
    },
  ),
) <wykres-wygrzanie-porownanie>


== Ciąg

#let atomicMassKg = 1.66053907e-27 // 1u to kg
#let elementaryCharge = 1.602176634e-19

Ponieważ silnik generuje ciąg rzędu #(sym.mu)N, mierzenie go standardowymi metodami (np. tensometrami) byłoby bardzo problematyczne. Zdecydowałem więc mierzyć go pośrednio - wyłapując jony wylatujące z silnika i obliczając ich energię.

Jony to dodatnio naładowane atomy/molekuły (pozbawione jednego lub więcej elektronów) - są zatem nieobojętne elektrycznie i to właśnie wykorzystałem. Naprzeciwko silnika jest umieszczona sonda~(5), na której zbierane jony będą generować prąd (@rys-konstrukcja-sondy). Do tego przed sondą znajduje się siatka~(4) podłączona do masy, która wyłapuje elektrony wyrzucone z jonów. Nie generują prawie żadnego ciągu, a wpływałyby mocno na pomiar.

#rys-oznaczony("images/3d-enc/pic-all-zoom.jpg", [Konstrukcja silnika:], radius: 7pt, width: 11cm, (
  (x: 75%, y: 60%, opis: "katoda"),
  (x: 55%, y: 55%, opis: "anoda"),
  (x: 33%, y: 50%, opis: "antykatoda"),
  (x: 80%, y: 33%, opis: "siatka filtrująca jony"),
  (x: 75%, y: 27%, opis: "sonda wychwytująca jony"),
  (x: 55%, y: 75%, opis: "miejsce na magnes."),
)) <rys-konstrukcja-sondy>

Ciąg \[N\] to iloczyn masy wyrzucanej na sekundę \[kg/s\] i jej prędkości \[m/s\]. Będziemy zatem potrzebować obu tych składników.

=== Obliczenia wyrzucanej masy

Ponieważ znaczna większość jonów ma jeden brakujący elektron, niesie sobą ładunek $Q = 1 e$ (#num(elementaryCharge) C). Prąd to z definicji "ilość ładunku w czasie" - dzieląc więc mierzony prąd przez ładunek jednego jonu, otrzymamy ich liczbę w ciągu jednej sekundy:

$
  I = Q/t quad => quad I / Q = 1/t \
$

Teraz wystarczy przemnożyć ich liczbę przez masę. Masa jednej cząsteczki to:

$ m = n * A_r * m_u $
gdzie:
- n - liczba atomów w jednej cząsteczce jonu,
- $A_r$ - względna masa atomowa danego gazu,
- $m_u$ - stała masy atomowej (#num(atomicMassKg) kg).


Przykładowo masa atomowa azotu to 14 unitów i zazwyczaj występuje on w postaci dwóch atomów ($"N"_2^+$):

$ m_N_2^+ = 2 * 14 * #num(atomicMassKg) kg = #num(2 * 14 * atomicMassKg) kg $

Łącząc te dwie zależności, otrzymujemy funkcję na ilość wyrzucanej masy w czasie:

$ m/t = f(I) = I/e * m $
gdzie:
- $I$ - prąd zmierzony na sondzie \[A\],
- $e$ - ładunek elektryczny jednego jonu \[C\],
- $m$ - masa jednej cząsteczki jonu.


=== Obliczenia prędkości jonów

Wylatujące jony będą miały różne prędkości i trzeba zmierzyć, jaka ich liczba przypada na jaką prędkość. Dokonałem tego podziału poprzez ustawianie coraz wyższego napięcia na sondzie.

Ta metoda wykorzystuje fakt, że jon, który przejdzie przez napięcie $U$, musi mieć energię co najmniej $e * U$, a to można zrównać ze wzorem na energię kinetyczną: $1/2 m v^2$ - jest zależna od masy (którą znamy) i prędkości, której szukamy:

$ e U = 1/2 m v^2 quad => quad v = sqrt(2 e U / m) $

gdzie:
- $e$ - ładunek elementarny pojedynczego jonu [C],
- $U$ - napięcie na sondzie [V],
- $m$ - masa cząsteczki jonu [kg],
- $v$ - prędkość jonu [m/s].

Zwiększając napięcie na sondzie, zaobserwujemy coraz mniejszy przepływ prądu, a to będzie oznaczać, że "właśnie odcięliśmy jony o prędkości mniejszej niż $v$".

=== Obliczenia ciągu

Przypominając wzór na ciąg: $T = m/t * v$ - potrzeba przemnożyć dwa poprzednie wzory. Gdyby wszystkie jony były jednakowe:

$
  T = m/t * v quad = quad I/e * m * sqrt(2 e U / m) =\
  = I * sqrt(1/e^2) * sqrt(m^2) * sqrt(2e * U/m) quad = quad I * sqrt(2e * U/m * m^2 * 1/e^2) = \
  = I sqrt(2 (m U)/e)
$

Ponieważ trzeba policzyć indywidualnie liczbę jonów o danej prędkości, użyjemy tego wzoru jako całki z pomiarów prądowo-napięciowych:

$ T = integral (d I)/(d U) sqrt((2 m U)/e) d U approx sum_k Delta I_k sqrt(frac(2 m U_k, e)) $


=== Obliczenia impulsu właściwego

Impuls właściwy to ciąg przypadający na ciężar paliwa zużywanego w ciągu sekundy:

$ I_"sp" = T / (dot(m)_"gaz" * g_0) $
gdzie:
- $T$ - ciąg [N],
- $dot(m)_"gaz"$ - masa gazu doprowadzanego do silnika [kg/s],
- $g_0$ - przyspieszenie ziemskie (9,81 m/s²).

Przepływ w sccm przelicza się na masę, mnożąc go przez gęstość gazu $rho$:

$ dot(m)_"gaz" = Q * rho $

Przykładowo gęstość azotu w 25 °C i pod ciśnieniem 1 atm to $rho = #fmt-pl(gasDensities.n2, digits: 3) "kg/m"^3 = #fmt-pl(gasDensities.n2, digits: 3) "mg/cm"^3$, więc 1 sccm ($1 "cm"^3$ na minutę) to #fmt-pl(gasDensities.n2, digits: 3) mg na minutę, czyli #fmt-sci(gasDensities.n2 / 60 * 1e-6) kg/s.

=== Pomiary

Pomiar ciągu wykonałem w warunkach, w których silnik pracował jak dotąd z największą mocą - napięcie anody 1000 V, antykatody -90 V oraz duży przepływ 0,842 sccm.

#let a = ciag-analiza(pomiary-ciagu.find(p => p.plik == "azot2.5e-4"))

Na @wykres-ciag-prad widać, jak prąd rośnie najbardziej w okolicach 300 V i zaczyna się stabilizować po 500 V:

#ciag-wykres-pradu(a, width: 12cm, height: 6cm) <wykres-ciag-prad>

Po przeliczeniu każdego z punktów pomiarowych na prędkość jonów i otrzymywany z nich ciąg widać, jak całościowy ciąg silnika składa się z rozkładu Gaussa o środku \~48 km/s (@wykres-ciag-gestosc).

#ciag-wykres-gestosci(a, width: 12cm, height: 6cm) <wykres-ciag-gestosc>

*Ciąg*

Korzystając z pełnego wzoru, ciąg silnika to #underline($T = #calc.round(a.ciag * 1e6, digits: 3) uN$). Moc silnika wynosiła w tym przypadku $P = #a.m.u-a "V" * #calc.round(a.i-a * 1e6, digits: 0) uAmp = #calc.round(a.moc * 1e3) "mW"$, a więc sprawność silnika to #underline($eta = T/P = #calc.round((a.ciag * 1e6) / a.moc, digits: 3) uN/W$).

*Impuls właściwy*

#let g0 = 9.80665
#let mdot-gaz = a.przeplyw * gasDensities.at(a.m.gaz) / 60 * 1e-6 // sccm * mg/cm3 -> kg/s
#let mdot-jon = a.di-wiazki / elementaryCharge * a.masa
#let isp = a.ciag / (mdot-gaz * g0)

$
  dot(m)_"gaz" = #fmt-pl(a.przeplyw, digits: 3) "cm"^3"/min" * #fmt-pl(gasDensities.at(a.m.gaz), digits: 3) "mg/cm"^3
  = #fmt-pl(a.przeplyw * gasDensities.at(a.m.gaz), digits: 3) "mg/min"
  = #fmt-sci(mdot-gaz) "kg/s"
$

$
  I_"sp" = T / (dot(m)_"gaz" * g_0)
  = (#fmt-sci(a.ciag) "N") / (#fmt-sci(mdot-gaz) "kg/s" * #fmt-pl(g0, digits: 2) "m/s"^2)
  = #underline($#fmt-pl(isp, digits: 1) "s"$)
$

To bardzo mało w porównaniu z klasycznymi silnikami jonowymi (500 - 3000 s). Żeby sprawdzić dlaczego, policzmy, ile z tego gazu faktycznie wylatuje jako jony:

$
  dot(m)_"jon" = (Delta I) / e * m
  = (#fmt-pl(a.di-wiazki * 1e6, digits: 1) "µA") / (#fmt-sci(elementaryCharge) "C") * #fmt-sci(a.masa) "kg"
  = #fmt-sci(mdot-jon) "kg/s"
$

Jest to tylko #fmt-pl(mdot-jon / mdot-gaz * 100, digits: 2)% masy dopływającego gazu - reszta jest niezjonizowana i ulatnia się bez udziału w ciągu. Gdyby liczyć impuls właściwy tylko z jonów, wyszłoby:

$
  I_"sp,jon" = T / (dot(m)_"jon" * g_0)
  = (#fmt-sci(a.ciag) "N") / (#fmt-sci(mdot-jon) "kg/s" * #fmt-pl(g0, digits: 2) "m/s"^2)
  = #fmt-pl(a.ciag / (mdot-jon * g0), digits: 0) "s"
$

Tyle osiągnąłby silnik, który zamienia na jony cały gaz. Poprawa sprawności jonizacji jest więc głównym sposobem na zwiększenie impulsu właściwego.


= Wnioski ogólne i podsumowanie

== Ciąg i sprawność

Pomiary wykazały, że silnik generuje ciąg rzędu 1 #uN, używając przy tym \~1 W. Porównując to z dzisiejszymi konstrukcjami (@wykres-rodziny), widać, że jest to obszar zajmowany przez silniki typu elektrosprej. Może więc okazać się użyteczny, ponieważ nie niesie za sobą ryzyka osiadania kropelek cieczy, jak w silnikach elektrosprej.

W kolejnych eksperymentach możemy sprawdzić minimalne i maksymalne granice silnika - zarówno jeśli chodzi o pobór mocy, jak i przepływ gazu. Szeroki zakres mocy pozwalałby stosować go w różnych warunkach i skalach satelitów.

Widać natomiast, że przez małą sprawność wyraźnie odstaje od linii, na której leży większość silników. Może być to częściowo spowodowane przez bardzo niski stopień jonizacji gazu (#fmt-pl(mdot-jon / mdot-gaz * 100, digits: 2)%). Ten natomiast można by poprawić, np. dodając kanaliki, które doprowadzałyby gaz bezpośrednio do otworów w elektrodach, zamiast pozwalać mu swobodnie dryfować między nimi.

// Punkty danych: (x: moc [W], y: ciąg [mN]) - źródła w tabeli @tab-rodziny.
#let bigMark = 6pt
#let rodziny = (
  (label: [GIT], x: (421, 4300, 55, 459), y: (17.2, 166, 0.8, 15), mark-size: bigMark),
  (label: [HET], x: (350, 700, 1350, 5000), y: (20, 40, 80, 300), mark-size: bigMark),
  (label: [Elektrosprej/FEEP], x: (0.1, 1, 1.5), y: (0.003, 0.008, 0.074), mark-size: bigMark),
  (label: [Niniejsza praca], x: (0.851,), y: (0.001286,), mark: "s4", mark-size: 12pt),
)

#figure(
  caption: [Porównanie sprawności badanego silnika na tle trzech rodzin napędów (źródła danych: @tab-rodziny).],
  graph(
    none,
    rodziny,
    xscale: "log",
    yscale: "log",
    xlim: (0.01, 10000),
    ylim: (0.0001, 1000),
    xlabel: [Moc elektryczna [W]],
    ylabel: [Ciąg [mN]],
    legend-pos: top + left,
    width: 10cm,
    height: 8cm,
  ),
) <wykres-rodziny>

== Wykorzystanie LLM'ów w laboratorium

Praca w laboratorium wiąże się z nieustannym rozwiązywaniem problemów, często na kreatywne sposoby. LLM'y okazały się szczególnie pomocne w pisaniu drobnych, niszowych dla mojej pracy programów. Taką niszą jest przykładowo oprogramowanie mierników: te dostarczane przez producenta mają szereg funkcji, ale obsługują tylko własne produkty. Do mojej pracy potrzebne było tylko zapisywanie odczytów, ale z różnych przyrządów.

Wykorzystanie LLM'ów znacznie przyspieszyło pracę i pomogło mi skupić się na ważniejszych aspektach.

== Ograniczenia

Najwolniejszym etapem pracy było zaprojektowanie i wydrukowanie obudowy silnika. Konieczność idealnego dopasowania elementów połączona z długim czasem wydruku na drukarce Asiga spowodowała, że iterowanie kolejnych rozwiązań było bardzo problematyczne, a jednocześnie blokowało dalszą pracę.


== Dalsza praca nad projektem

Pomiary wykazały, że silnik nie cechuje się jeszcze wydajnością w skali przemysłu, ale ma do tego potencjał - warto więc kontynuować nad nim pracę. Z pewnością się tego podejmę, ponieważ dotychczas praca nad nim pozwoliła mi:
- zyskać nową wiedzę w dziedzinie zastosowań kosmicznych,
- doświadczyć pracy w laboratorium badawczym,
- wykorzystać w praktyce umiejętności nabyte na studiach.

Dalsze badania, które można przeprowadzić nad silnikiem, to przykładowo:
- poprawienie dopływu gazu do otworów w elektrodach,
- przetestowanie wydajności z różnymi gazami,
- przystosowanie oprogramowania i aparatury do autonomicznego przeprowadzania eksperymentów.

== Podziękowania

Biorąc pod uwagę całość mojej pracy w laboratorium, chciałbym serdecznie podziękować mojemu opiekunowi dr. inż. Piotrowi Szyszce oraz wszystkim pracownikom i doktorantom Katedry Mikrosystemów za _szczególną_ otwartość i pomocność podczas wdrażania się w pracę w laboratorium oraz rozwiązywania wszelakich problemów napotkanych na drodze.


= Dodatki

#figure(
  caption: [Punkty danych z wykresu @wykres-rodziny wraz ze źródłami.],
  table(
    columns: 5,
    align: (left, left, right, right, left),
    inset: 4pt,
    stroke: 0.5pt,
    [*Silnik*], [*Rodzina*], [*Moc*], [*Ciąg*], [*Źródło*],
    [13-cm XIPS], [GIT (DC)], [421 W], [17,2 mN], [@goebel2008fundamentals],
    [25-cm XIPS], [GIT (DC)], [4,3 kW], [166 mN], [@goebel2008fundamentals],
    [RIT-10 (Artemis)], [GIT RF], [459 W], [15 mN], [@goebel2008fundamentals],
    [SPT-50], [Hall], [350 W], [20 mN], [@goebel2008fundamentals],
    [SPT-70], [Hall], [700 W], [40 mN], [@goebel2008fundamentals],
    [SPT-100], [Hall], [1,35 kW], [80 mN], [@goebel2008fundamentals],
    [SPT-140], [Hall], [5 kW], [300 mN], [@goebel2008fundamentals],
    [NPT30-I2 (jod)], [GIT RF], [55 W], [0,8 mN], [@rafalskyi2021iodine],
    [AIS ILIS], [elektrosprej], [\<0,1 W], [3 µN], [@oreilly2021review],
    [NanoFEEP (UWE-4)], [FEEP], [1 W], [8 µN], [@bock2017nanofeep],
    [S-iEPS (moduł 8 emiterów)], [elektrosprej], [1,5 W], [74 µN], [@krejci2015siceps],
    [Silnik z niniejszej pracy], [GIT MEMS], [0,851 W], [1,286 µN], [—],
  ),
) <tab-rodziny>

#bibliography("bibliography.bib", style: "ieee", title: "Bibliografia", full: false)
