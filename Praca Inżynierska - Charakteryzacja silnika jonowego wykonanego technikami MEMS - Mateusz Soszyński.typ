#import "template.typ": *
#import "graphs.typ": *
#import "ciag.typ": *
#import "mathUnits.typ": *
#import "@preview/lilaq:0.6.0" as lq
// UWAGA: ta sama wersja co w Lilaqu (0.6.0) - zero trzyma ustawienia w globalnym stanie
// "num-state", więc obie paczki muszą używać jednej instancji. Więcej w graphs.typ.
#import "@preview/zero:0.6.1": num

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

#heading(numbering: none)[Wstęp]
Streszczenie pracy.

*Słowa kluczowe:* silnik jonowy, MEMS

#pagebreak()

#heading(numbering: none)[Abstract]
Abstract of the thesis.

*Keywords:* ion thruster, MEMS

#pagebreak()

#outline(title: "Spis treści")



= Wprowadzenie

== Miniaturyzacja satelit

Branża kosmiczna przez ostatnie lata bardzo dojrzała, i stała się dynamicznym, bogatym w innowacje rynkiem. Przestała ona należeć do kilku największych organizacji rządowych świata, a rozmyła się na wiele nowych firm i start-up'ów, które szybko wprowadzają zmiany w tym, co leci na orbitę naszej planety. Powszechnie używa się terminu "New Space" na ten trend @newSpaceWiki.

Jednym z najważniejszych aspektów tych innowacji jest miniaturyzacja - wznoszenie ładunku w kosmos to ogromne koszta, a każdy kilogram mniej to zaoszczędzone tysiące dolarów.
Pomógł tu fakt, że miniaturyzacja dotyczy niemal wszystkich technologii których używamy - przykładowo, dzięki branży mobilnej, która naciskała na energooszczędność procesorów w telefonach, z tych samych wydajniejszych i mniejszych procesorów mogą korzystać firmy kosmiczne.

#rys(
  "images/cost-space-launches-low-earth-orbit.svg",
  [Mimo gwałtownego spadku kosztów w ciągu ostatniej dekady, wzniesienie kilograma ładunku na niską orbite wciąż wynosi \~2000\$ @owid-space-exploration-satellites],
  width: 90%,
)

//> Czy takie "wnioski w podpisie zdj" to git pomysł? Czy powinienem tu też dopisać sam opis zdjecia (że "grafika z world in data") ?

Postępy w miniaturyzacji otworzyły droge tzw. "Nano Satelitom", czyli satelit do 10~kg. W ostatnich 10 latach wzniesiono na orbite już tysiące takich satelit, a w 2026 roku spodziewa się wzniesienia ponad 600 @nanosatsDatabase.

#figure(caption: [Ilość wzniesionych "Nano Satelit" w ostatnich latach @nanosatsDatabase.], image(
  "images/Nanosats_years_2026-07-31.svg",
  width: 95%,
))


== Nano-satelity a nano-silniki

Mimo wspomnianych postępów miniaturyzacji, napęd wciąż jest dość kosztownym objętościowo elementem, z którego projektanci nano satelit często rezygnują. Wśród ponad trzech tysięcy łącznie wzniesionych nano satelit, jedyne \~280 posiada napęd @nanosatsDatabase.

#rys(
  "images/Nanosats_total_2026-07-31.svg",
  [Łączna liczba nano satelit. Na jasno-zielono liczba satelit z napędem @nanosatsDatabase.],
)

Takie decyzje projektantów mogły być powodowane tym, że dotychczasowo nano satelity wykonywały bardzo proste, krótkoterminowe misje. To jednak się zmienia, a załączony napęd zapewnia szereg możliwości:


*Utrzymywanie orbity*

Niska oribta okołoziemska to obszar, w którym wciąż występuje szczątkowa atmosfera. Stawia ona opór na satelitach, i z czasem wytraca ich prędkość, tym samym obniżając orbite i prowadząc do upadku na ziemie.

Zespołowi eksperymentalnej nano satelity Beihangkongshi-1 udało się, za pomocą silnika jonowego, wykonać manewr podtrzymywania orbity:

#rys(
  "images/41586_2021_4015_Fig4_HTML.webp",
  [a) Wysokość orbity satelity w ciągu trzech miesięcy - manewry 1A i 1B pokazują powrót do oryginalnej wysokości @rafalskyi2021iodine.],
  width: 90%,
)

W innym przypadku, napęd bazujący na wodzie pozwolił satelicie Star Sphere 1 przedłużyć swoją misje o 2,5 lat. @nasaSoa2026 (s. 83)


*Podnoszenie orbity*

Nano satelity są zazwyczaj wypuszczane jednocześnie, ze wspólnego kontenera na tej samej niskiej orbicie - napęd pozwala na jej podniesienie. Wspomniane wcześniej eksperymenty z nano satelitą Beihangkongshi-1 pozwoliły na wzniesienie orbity o 3 km.


*Unikanie kolizji*

Mimo ogromu przestrzeni na orbicie ziemi, unikanie kolizji może być konieczne w przypadku licznie zgrupowanych konstelacji, jak np. Starlink. Takie możliwości zaprezentowały np. NorSat-TD, GSM-T @nasaSoa2026 (s. 86, 89), czy wspomniana wcześniej Beihangkongshi-1 @rafalskyi2021iodine.


*Deorbitacja końca misji*


Wraz z rosnącą ilością satelit na orbicie pojawia się konieczność kontroli ich deorbitacji - w 2022 roku Amerykańska komisja FCC narzuciła zasade o obowiązkowej deorbitacji satelity do 5 lat po zakończeniu jej misji @fcc2022deorbit. Dla satelit bez napędu jest to wyzwanie - "Jak się zdeorbitować, kiedy nie ma nad tym kontroli?". *Muszą* więc tak modelować ich trajektorie, żeby same mimowolnie opadały niżej.

Kontrola nad deorbitacją umożliwiłaby więc planowanie dłuższych misji nanosatelit.


// Notatki od Sztucznego o deorbitacji - fajne, ale ja nie potrzebuje aż tyle o tym gadać
// - ESA (wewnętrzne wymogi, XI 2023): faza disposal w LEO skrócona "from 25 to a maximum of five years", P(sukcesu) > 90%, dodatkowe wymogi dla konstelacji @esoc2023requirements; Zero Debris Charter (2023) - niewiążący, cel na 2030 @esa2023charter
// - UWE-4 (1U, NanoFEEP): obniżenie orbity (2020) - pierwsza deorbitacja EP na 1U @kramer2020uwe4 @nasaSoa2026 (s. 86)
// - bez napędu zgodność z 5 latami = praca nisko → krótka misja:
//   - CubeSat 1-3U: start \<400 km → życie \<6 mies.; >550 km → >5 lat niezależnie od aktywności słonecznej @russell2026lifetime
//   - CubeSat 5 kg (i = 30°): 500 km → 7,4 lat; 550 km → 15,8; 600 km → 31,8; 650 km → 61,4 lat @brito2015decay (tab. 1-3); wniosek autorów: "the maximum altitude at which this satellite can be allocated is around 550 km" dla zgodności z europejskim kodem
//   - NASA SOTA: "at orbital altitudes beyond 500 km, there is no guarantee the spacecraft will deorbit within that timeframe and some may have trouble deorbiting in under 25 years" @nasaSota2023deorbit (s. 371-372)
//   - praktyka projektowa bez napędu: "spacecraft are launched in a lower orbit for a natural decay within a few years or equipped with deorbit systems" @nasaSota2023deorbit (s. 369-370)
// - z napędem: wyżej + dłużej + aktywne zejście na koniec:
//   - ExoTerra Courier (SEP, 12U): "provides up to 1 km/s of delta-v... spiraling to 800 km from a drop-off orbit of 400 km and then deorbiting" - operacja na 800 km (pasywnie niezgodna z 5 latami) + kontrolowana deorbitacja @nasaSoa2026 (s. 94)
//   - typowy cykl misji z EP: "orbit raising, orbit maintenance, and de-orbit" @nasaSoa2026 (s. 95-96)
//   - dla CubeSatów naukowych FCC przewiduje zwolnienia case-by-case (NASA SMD opiera deorbitację na naturalnym opadzie) @fcc2025guide
// - praktyka (ESA SER 2026): 88-99% satelitów \<1000 kg kończących misję od 2020 spełnia 25-letnią regułę - ale głównie *naturalnie* (niska orbita); przy progu 5 lat z niezgodnych naprawia zgodność tylko 5-35% @esa2026ser (Exec. Summary s. 5-6; Fig. 6.28)

// Punkt o formacjach - już mi sie troche nie chce, więc go odpuszczam na razie xd
// *Formacje / rendezvous*
// - CanX-4 i CanX-5: autonomiczne utrzymywanie formacji od 1 km do 50 m separacji @nasaSoa2026 (s. 77)
// - CPOD (2×3U, VACCO R236fa): zbliżenie z 997 km do minimum 0,36 km @nasaSoa2026 (s. 78)
// - GOMX-4B (NanoProp 6U): demonstracja lotu formacyjnego (2018) @nasaSoa2026 (s. 77)


*Misje poza niską orbitą ziemi*

// Notatki od sztucznego:
// - Lunar IceCube i LunaH-Map (6U, Artemis I): BIT-3 (jod stały) jako napęd główny transferu księżycowego @nasaSoa2026 (s. 89-90); LunaH-Map padł przez zablokowany zawór zbiornika - lekcja dla kwalifikacji @nasa2023lunahmap

Znaczna większość misji nanosatelit jest na niskiej orbicie ziemskiej, ale zaczyna się dostrzegać ich potencjał na dalsze odległości - w 2018 roku satelita MarCO #footnote[Mars Cube One - nazwa wprost mówi, że jest to pierwszy _cubesat_ lecący na marsa.] wykonał z sukcesem pierwszą misje nanosatelity na marsie @jpl2018marco. Przy takich odległościach, napęd do korekcji trajektorii jest obowiązkowy.

#rys("images/marco.jpg", [Satelita Mars Cube One @jpl2018marco.], width: 9cm)


== Technologie silników

Na dzień dzisiejszy dysponujemy wieloma rodzajami silników - każdy rodzaj cechuje się typowymi dla siebie parametrami. Najważniejsze z nich to:
- ciąg - siła, którą silnik może wytwarzać (w niutonach),
- impuls właściwy - stosunek wytwarzanego ciągu do masy zużywanego paliwa (w sekundach),
- pobierana moc elektryczna - ile minimalnie/maksymalnie watów pobiera silnik w jednym momencie (w przypadku elektrycznych; w watach).

Dla nano-satelit, najważniejszy z nich trzech jest impuls właściwy - im większy, tym więcej ciągu można wytworzyć z takiej samej ilości gazu, a tym samym zmniejszyć objętość konstrukcji. Pobierana moc również jest ważna, ponieważ nano-satelity typowo dysponują maksymalnie 100 W. Maksymalny ciąg jest drugorzędny, ponieważ silnik może działać przez kilka miesięcy, żeby uzyskać ten sam efekt jak mocnejszy silnik w krótszym czasie.


=== Chemiczne

Silniki chemiczne to w przypadku nano-satelit głównie te wykorzystujące skompresowany gaz ("_cold gas thrusters_"). Ich konstrukcja jest dzięki temu bardzo prosta - wymagają tylko zbiornika na gaz i zaworu.

Są w stanie zapewnić szeroki zakres ciągu (10 #uN - 3.6 N), jednak mają bardzo mały impuls właściwy w porównaniu z elektrycznymi (40 - 110 s) @nasaSoa2026.

Przykładem zastosowania jest wspomniany wcześniej satelita Mars Cube One @jpl2018marco.

=== Elektryczne

W silnikach elektrycznych gaz rozpędzany jest energią elektryczną z ogniw słonecznych satelity, a nie energią paliwa. W silniku chemicznym prędkość wyrzutu ogranicza energia zgromadzona w paliwie, a w elektrycznym - jedynie budżet mocy. Dzięki temu impuls właściwy może być wielokrotnie wyższy niż w silnikach chemicznych.


*Hall*

// To mi napisał sztuczny, ale troche nie chce pisać o ich sposobie działania kiedy tego tak naprawde nie umiem:
// Silniki Halla jonizują i przyspieszają gaz bezpośrednio w pierścieniowym kanale wyładowczym: elektrony emitowane z katody są przetrzymywane polem magnetycznym, jonizują przelatujące atomy, a powstałe jony są wyrzucane polem elektrycznym w stronę wylotu @nasaSoa2026.

Silniki Halla osiągają ciąg 0.25 - 55 mN i impuls właściwy 200 - 1920 s @nasaSoa2026. W porównaniu do silników jonowych z siatkami dają większy ciąg przy tej samej mocy, ale kosztem niższego impulsu właściwego @krejci2018ieee.

To najliczniej latający napęd elektryczny w kosmosie - napędza konstelacje Starlink i OneWeb @nasaSoa2026. Na nano-satelitach praktycznie się jednak nie pojawia - najmniejszy silnik Halla, który poleciał (BHT-200), wymagał aż 250 W. Przez swoją zasade działania są też trudne w miniaturyzacji @moskovitz2026lowpower.

#rys("images/hall.jpg", [Przykładowy silnika Halla firmy SETS @hallThrusterSt100.], width: 7cm)

*Electro-spray*

> zrobić slop check

Elektrosprej nie ma komory wyładowczej - pole elektryczne wyciąga jony (albo naładowane krople) prosto z powierzchni ciekłego paliwa, pokrywającego ostre końcówki emitorów @nasaSoa2026. Paliwem jest ciecz jonowa albo ciekły metal (np. ind), więc konstrukcja jest bardzo prosta: nie potrzeba zbiornika pod ciśnieniem ani zaworu, a zasilanie to zaledwie kilka watów @krejci2015siceps. Do tego gaz nie musi być jonizowany w objętości komory, co czyni tę technologię najłatwiejszą do miniaturyzacji @krejci2018ieee.

Osiągają ciąg 20 #uN - 20 #mN i impuls właściwy 225 - 3000 s @nasaSoa2026. Ich słabym punktem jest sam strumień - rozpylane kropelki przewodzą prąd, więc mogą osadzać się na elementach satelity, zanieczyszczając je i powodując zwarcia @nasaSoa2026.

Przykładem zastosowania są MEMS-owe tablice emitorów - S-iEPS na satelitach AeroCube-8 (od 2015) @krejci2015siceps, czy TILE na BeaverCube (2022) @alnaqbi2024review. Pokrewna odmiana na ciekłym metalu ("_FEEP_") jest w ogóle najczęściej latającym napędem elektrycznym w klasie nano-satelitów - 194 systemy firmy Enpulsion poleciały na 79 satelitach @enpulsionHeritage.

#rys("images/electrospray.jpg", [Małe silniki elektrosprej testowane przez badaczy z MIT @electrosprayMitNews.], width: 7cm)

*GIT - Gridded ion thrusters*

> zrobić slop check

Silniki jonowe z siatkami rozdzielają jonizację od przyspieszania: gaz jest najpierw jonizowany w komorze wyładowczej (wyładowaniem elektrycznym albo polem radiowym), a jony są wyciągane z plazmy i rozpędzane przez zestaw siatek pod wysokim napięciem @nasaSoa2026. Potrzebują też neutralizatora - katody, która emituje za wylotem elektrony, żeby wyrzucone jony nie zostawiały ładunku na satelicie @nasaSoa2026.

Osiągają ciąg 0.1 - 20 #mN i jedne z najwyższych impulsów właściwych - 500 - 3000 s @nasaSoa2026, przy poborze mocy rzędu kilkudziesięciu watów @nasaSoa2026. Wadą jest sam mechanizm ekstrakcji: jony odpychają się nawzajem, co ogranicza maksymalny ciąg, a siatki - odległe od siebie o ułamki milimetra - z czasem erodują i potrafią się zwierać @nasaSoa2026.

Przykładem zastosowania jest wspomniany wcześniej Beihangkongshi-1, którego silnik NPT30-I2 był pierwszym elektrycznym napędem zasilanym jodem na orbicie @rafalskyi2021iodine. Dla tej pracy istotna jest jeszcze jedna zaleta: skoro jonizacja i przyspieszanie są rozdzielone, prędkość wyrzutu wynika wprost z napięcia siatek, więc ciąg da się wyliczyć z prostych pomiarów elektrycznych @nasaSoa2026. Silnik będący tematem tej pracy jest silnikiem dokładnie tego typu, wykonanym w technologii MEMS.

#rys("images/git.jpg", [Przykładowy silnik GIT firmy ThrustMe @thrustmeNpt30.], width: 7cm)

// ABIE-X: On-orbit proof-of-concept experiment of air-breathing ion engine
// Ziomki twierdzą że "Very low Earth orbit" jeszcze nie śmiga bo jest opór powietrza, a oni zrobią silnik co będzie na tym działał
// https://www.sciencedirect.com/science/article/pii/S0094576526003620

// Electric propulsion for satellites and spacecraft: established technologies and novel approaches
//
// https://vpn.student.pwr.edu.pl/https//iopscience.iop.org/article/10.1088/0963-0252/25/3/033002/meta

// Electric propulsion for small satellites
//
// https://vpn.student.pwr.edu.pl/https//iopscience.iop.org/article/10.1088/0741-3335/57/1/014005

// Electric propulsion: comparisons between different concepts
//
// https://vpn.student.pwr.edu.pl/https///iopscience.iop.org/article/10.1088/0741-3335/53/12/124011

// Plasma propulsion for telecommunication satellites
//
// https://iopscience.iop.org/article/10.1088/1742-6596/1326/1/012001


// ==== *Jakie technologie napędu wykorzystują, jak często, i czemu takie a nie inne. Jakie są trendy wzrostowo-spadkowe wykorzystania*
//
// - co realnie lata na nanosatach (technologia → liczby):
//   - cold gas - liczbowo dominanta: "Among civilian applications, cold gas propulsion prevails over other chemical options" @shumeiko2026trends (s. 26, Fig. 20); MarCO (R236fa, 8 × 25 mN) @alnaqbi2024review (s. 11); MEMS: NanoProp 3U (butan; TW-1 2015, GOMX-4B 2018) @hsu2023compendium (s. 83-84)
//   - FEEP - najliczniejsza EP klasy nanosatelitarnej: 194 systemy Enpulsion (185 NANO + 2 MICRO R3 + 7 NANO AR3) na 79 satelitach od 2018 @enpulsionHeritage (abstrakt AIAA SciTech 2024)
//   - FEEP-MEMS na 1U: NanoFEEP (Ga, \<40 µN, \<3 W, 0,16 kg) @nasaSoa2026 (tab. 4-8)
//   - elektrospray MEMS: S-iEPS (MIT) - AeroCube-8A&B (2015); TILE (Accion) - BeaverCube (2022) @alnaqbi2024review (s. 29-30)
//   - jodowy GIT: NPT30-I2 - "As of July 2023, ThrustMe reported more than 100 systems on order" @nasaSoa2026 (s. 89); wg producenta 242 systemy wyniesione na >100 satelitów (2026) @thrustme2026hundred
//   - jod jako cold gas: I2T5 (0,2 mN) - pierwszy jodowy system w kosmosie (Xiaoxiang 1-08, 2019) @nasaSoa2026 (s. 22)
//   - PPT/VAT - dopiero wchodzi: DUPLEX (6U) dostarczony na ISS (IX 2025) @nasaSoa2026 (s. 27); w ocenie integracji smallsat: PPT 4/13 pkt, VAT "receiving zero points" @shumeiko2026trends (tab. 13, s. 33)
//   - Hall - na \<10 kg praktycznie nie lata: BHT-200 (13 mN, 250 W) - loty na mikrosatelitach (TacSat-2, FalconSat-5/6); mini-Hall 20 W (Aliena MUSIC-SI) dopiero status "engineering to flight" @nasaSoa2026 (tab. 4-10)
//   - chemiczne green: EPSS (ADN) - pierwszy chemiczny napęd na CubeSacie (LituanicaSAT-2, 2017) @hsu2023compendium (s. 131); woda + elektroliza: HYDROS-C (PTD-1, 2021) @alnaqbi2024review (s. 21-22)
// - czemu takie a nie inne:
//   - moc: nano-satelita 1-10 kg ma ~100 W na busa, CubeSat ~2 kg "few to tens of W" @hsu2023compendium (tab. 1, s. 4); przy EP \<75 mN/kW nawet 500 W daje tylko 38 mN @nasaSoa2026 (s. 65: "electric propulsion generally provides thrust-to-power levels below 75 mN/kW")
//   - → na napęd realnie zostaje kilka-kilkanaście W → FEEP/elektrospray (µN-sub-mN) albo cold gas; Hall (250 W+) odpada
//   - objętość i masa: "The miniaturization of propulsion technologies is challenging due to the limited volume available and limited power budget for propulsion systems in small satellites." @alnaqbi2024review (s. 2)
//   - przepisy wynoszenia: CDS - "Propulsion systems shall have at least 3 inhibits to activation" + zgodność z AFSPCMAN 91-710 @cdsRev14 (pkt 2.1.3-2.1.6, s. 10); hydrazyna toksyczna (SCAPE) → wysokie koszty integracji @nasaSoa2026
//   - paliwo: ksenon drogi i rzadki + presjonizowane zbiorniki vs jod stały niepresjonizowany: "propellant that can be stored unpressurized will help simplify satellite design and propulsion system integration and reduce the market demand for xenon" @rafalskyi2021iodine; ITAR-free @thrustmeNpt30
// - trendy:
//   - liczba systemów: 115 (2019) → 336 (2023) @hsu2023compendium (s. 15); elektryczne 155 vs chemiczne 167, ale TRL ≥ 7 ma ~37% chemicznych vs ~16% elektrycznych @hsu2023compendium (s. 9)
//   - EP dominuje w lotnych misjach smallsat: "predominance of electric propulsion technology, especially electrospray propulsion, accounting for 82% out of the 305 missions analyzed" @shumeiko2026trends (s. 25, Fig. 19) [zdanie wieloznaczne - przy pisaniu prozy sprawdzić Fig. 19]
//   - jod ↑ kosztem ksenonu: "the storage density of I2 is three times higher compared to xenon" @mazouffre2016ep (s. 22); popyt na ksenon może wyprzedzić podaż w ~10 lat @rafalskyi2021iodine
//   - FEEP i metalowe PPT ↑: "FEEPs and Metal PPTs are emerging, as they offer integration simplicity (no moving parts and solid propellant storage)" @hsu2023compendium (s. 16)
//   - MEMS/tablice emitorów ↑ @shumeiko2026trends (s. 12); green propellants i woda ↑ @hsu2023compendium (s. 17)
//   - na horyzoncie: ABEP dla VLEO - ABIE-X (proof-of-concept on-orbit) @yamamoto2026abiex
//
// // Tu koniec punktów, reszta notatek jest stara
//
// ==== Dalsze notatki od Sztucznego
//
// // SZKIC - notatki, docelowo przerobić na pełną prozę.
// // Układ: potrzeba -> stan ogólny -> co lata -> kierunki -> wyzwania -> puenta.
//
// *Zakresy parametrów urządzeń dla smallsatów (NASA SOTA 2026):* @nasaSoa2026
// - cold gas: 10 µN - 3.6 N, I~sp~ 40-110 s
// - elektrotermiczne: 0.1 mN - 1 N, I~sp~ 20-350 s
// - elektrospray: 20 µN - 20 mN, I~sp~ 225-3000 s
// - silnik jonowy z siatkami (GIT): 0.1-20 mN, I~sp~ 500-3000 s
// - Hall: 0.25-55 mN, I~sp~ 200-1920 s
// - PPT/VAT: 4-500 µN, I~sp~ 87-3200 s
//
// *Co realnie lata (technologie + przykłady):*
// - cold gas - dominanta liczbowo; MarCO (2018): pierwsze międzyplanetarne napędzane CubeSaty, VACCO MiPS (mikrotechnologia ChEMS™), R236fa, 8 × 25 mN, 755 N·s, ΔV 40 m/s @vaccoMarco @hsu2023compendium (s. 110) @nasaSoa2026
// - jod jako zimny gaz: ThrustMe I2T5 (sublimacyjny) - pierwszy jod w kosmosie (Xiaoxiang 1-08, 2019; potem NAPA-2, Spire L3C, Robusta-3A) @nasaSoa2026
// - FEEP: Enpulsion Nano (IFM Nano, ind) - pierwszy lot 2018 (Flock 3P, \~220 µN); łącznie 185 syst. NANO (+9 innych) na 79 satelitach od 2018 - najbardziej rozpowszechniony EP klasy nanosatelitarnej @nasaSoa2026 @enpulsionHeritage
// - MEMS-FEEP: NanoFEEP (TU Dresden / Morpheus Space; głowica Ø13 × 21 mm, \< 6 g, gal) na UWE-4 - pierwsza EP na 1U; lecz 3 z 4 głowic anomalie, m.in. impingement strumienia na antenę @bock2018nanofeep @kramer2020uwe4 @nasaSoa2026
// - elektrospray: MIT iEPS / Accion TILE - tablice emitorów typu MEMS (loty: AeroCube-8A&B 2015, BeaverCube/TILE-2 2022 @alnaqbi2024review s. 29-30); impulsy \< 10 µN·s; precyzję dowiódł Busek CMNT na LISA Pathfinder @hsu2023compendium @nasaSoa2026
// - GIT na jodzie: ThrustMe NPT30-I2 (RF, 1U/1.5U, do \~5.5 kN·s w 1U) - pierwsza elektryczna EP na jodzie (Beihangkongshi-1, 2020/21, zmiana wysokości \~700 m, publikacja w Nature); > 100 szt. w zamówieniach @rafalskyi2021iodine @thrustmeNpt30 @nasaSoa2026
// - GIT: Busek BIT-3 (RF, jod stały) jako napęd główny Lunar IceCube i LunaH-Map (6U, Artemis I); LunaH-Map unieruchomił zablokowany zawór zbiornika - przykład ryzyka kwalifikacji @nasaSoa2026
// - Hall: na klasie \< 10 kg praktycznie nie lata (Busek BHT-200, 250 W - loty na mikrosatelitach TacSat-2, FalconSat-5/6; planowany jodowy Hall na 12U NASA iSat anulowany) @nasaSoa2026 (tab. 4-10) @hsu2023compendium
// - chemiczne miniaturyzowane: EPSS na ADN (NanoAvionics, LituanicaSAT-2; uwaga: LMP-103S to preparat ECAPS HPGP - latał na ArgoMoon), hybrydowy MiPS na ArgoMoon (Artemis I), elektroliza wody HYDROS-C (NASA PTD-1) - wysoki TRL, lecz toksyczność i masa zbiorników/przelotowych @nasaSoa2026 (s. 71, 73)
//
// *Kierunki badawcze (najbliżej tematu pracy):*
// - mikrofabrykacja/MEMS jako droga do "scalania" napędu: tablice elektrospray, NanoFEEP (Si), ChEMS - brak ruchomych części, produkcja seryjna, paliwo stałe w strukturze @levchenko2018micropropulsion @alnaqbi2024review
// - nanomateriały: emitory polowe (CNT itp.), poprawa wydajności i trwałości mikroźródeł jonów @levchenko2018nanomaterials
// - jod zamiast ksenonu: gęstość magazynowania \~3× większa, stały przy niskiej pr. pary; otwarte pytania: silny utleniacz, kompatybilność materiałowa, trwałość długoterminowa @nasaSoa2026 @rafalskyi2021iodine
// - ABEP do VLEO: pobieranie gazu atmosferycznego jako paliwa; ABIE-X (2026) - pierwsze on-orbit proof-of-concept @yamamoto2026abiex; Kreios Space + NanoAvionics (2026) - plan pierwszej orbitalnej demonstracji ABEP @kreios2026abep; przegląd mechanizmów @duppada2026abep
// - bezpaliwowe (propellantless): żagle, drag sails, plasma brake - tanie deorbitacje, ale bez kontroli trajektorii @nasaSoa2026
//
// *Wyzwania (luka, którą adresuje ta praca):*
// - moc: siła EP przy \< 75 mN/kW → sub-mN przy mocy nanosatelity; misje wymagają długich okien pracy @nasaSoa2026
// - pomiar: siły rzędu µN wymagają mikrowag i głębokiej próżni - charakteryzacja mikro-napędów to wąskie gardło @hsu2023compendium
// - trwałość: kondensacja metalu (In/Ga) na elektrodach, jod jako utleniacz, degradacja emitorów; mało długich testów życia @nasaSoa2026
// - integracja: impingement strumienia na panele/payload (przypadek UWE-4) - potrzeba dobrej charakterystyki plazmy @kramer2020uwe4 @nasaSoa2026
// - kwalifikacja: brak standardów TRL/kwalifikacji dedykowanych mikro-napędom @hsu2023compendium @nasaSoa2026
// - puenta: FEEP i GIT na jodzie przeszły z pokazów do operacyjnej fazy; silniki jonowe w technologii MEMS z siatkami dopiero wchodzą - stąd potrzeba charakterystyki prototypu (ta praca)


=== Badane rozwiązanie ?

STRUKTURA PUŁAPKI ELEKTRONOWEJ BAZUJĄCA NA KONSTRUKCJI PUŁAPKI PENNINGA

Znajdź sobie:
- jak działają pompy jonowe

Silnik działa na zasadzie ekstrakcji jonów przez siatkę po zjonizowaniu gazu przez wyładowanie typu Penninga. Sama jego konstrukcja jest nieskomplikowana - składa się na 3 równoległe płytki krzemowe, magnes, i kanalik doprowadzający gaz. Na zdjęciu poniżej widać również elektrody 4 i 5 - wychwytują one jony wyrzucone przez silnik, aby później dało się zmierzyć generowany przez niego ciąg.

#rys-oznaczony("images/3d-enc/pic-all-zoom.jpg", [Konstrukcja silnika:], radius: 7pt, width: 11cm, (
  (x: 75%, y: 60%, opis: "katoda"),
  (x: 55%, y: 55%, opis: "anoda"),
  (x: 33%, y: 50%, opis: "anty-katoda"),
  (x: 80%, y: 33%, opis: "siatka filtrująca jony"),
  (x: 75%, y: 27%, opis: "sonda wychwytująca jony"),
  (x: 55%, y: 75%, opis: "miejsce na magnes."),
)),

#figure(caption: [Obrys elektrod silnika - kolejno katoda, anoda, i anty-katoda.], grid(
  gutter: 2cm,
  columns: 3,
  image("images/katoda.svg"), image("images/anoda.svg"), image("images/anty-katoda.svg"),
))

= Cel pracy

Celem mojej pracy jest scharakteryzowanie prototypowego silnika jonowego zaprojektowanego przez dr inż. Piotra Szyszkę.

Ponieważ projekt jest w bardzo wczesnej fazie, większość mojej pracy polegała na zaprojektowaniu całego stanowiska pomiarowego, a sama charakteryzacja zajęła mniejszą część pracy.

= Charakteryzacja

Przeprowadzenie charakteryzacji silnika wymagało od nas wpierw przygotowania stanowiska pomiarowego. Większość standardowych przyrządów była dostępna na miejscu, jednak żeby z nimi pracować, musiałem opracować autorskie rozwiązania:
- obudowę silnika, drukowaną w 3D
- oprogramowanie do zbierania pomiarów z mierników
- automatyczną kontrole zaworu komory próżniowej


== Stanowisko pomiarowe

Nasze stanowisko znajdowało się w budynku M6-bis na ul. Długiej.

#rys-oznaczony(
  "images/stanowisko.jpg",
  "Całe stanowisko pomiarowe",
  (
    (x: 50%, y: 45%, opis: "Komora próżniowa"),
    (x: 9%, y: 53%, opis: "Próżniomierz"),
    (x: 78%, y: 14%, opis: "Zasilacz wysokonapięciowy"),
    (x: 75%, y: 75%, opis: "Multimetry"),
    (x: 18%, y: 70%, opis: "Komputer"),
    (x: 18%, y: 18%, opis: "Woltomierz EuroMeasure"),
    (x: 40%, y: 18%, opis: "Zailacz do EuroMeasure"),
  ),
)

=== Obudowa silnika

Aby umieścić silnik w komorze próżniowej oraz przeprowadzać na nim eksperymenty, konieczne było zaprojektowanie obudowy, która:
- zmieści się w wąskiej tubie komory
- połączy elektrycznie silnik do wyprowadzeń poza komore
- doprawadzi gaz precyzyjnie do silnika
- umożliwi szybką wymiane jego elementów

Jako połączenie silnika ze światem zewnętrznym wykorzystaliśmy złącze, które było już wykorzystywane w innych projektach. Posiada ono płytkę PCB z otworem przepuszczającym gaz z zaworu, oraz goldpiny połączone ze szczelnymi wyprowadzeniami na zewnątrz.

Jako pierwszy etap projektowania obudowy, zamodelowałem tą właśnie płytkę, a następdnie dodawałem wokół niej kolejne elementy.

#grid(
  columns: (40%, 60%),
  rys("images/3d-enc/pic-pcb.jpg", [Złącze komory próżniowej.], height: 6cm),
  rys("images/3d-enc/pcb-angle.png", [Model płytki PCB.], height: 6cm),
)

Pierwszy element jest złączem do otworu na gaz, oraz otacza listwę damskich goldpinów, dzięki czemu całość jest stabilna mechanicznie.

#figure(caption: "Pierwszy element obudowy - połączenie z płytką PCB.", grid(
  // columns: 3,
  columns: 2,
  image("images/3d-enc/goldpin_hs-angle.png", height: 6cm),
  // image("images/3d-enc/goldpin_hs-angle-section.png"),
  image("images/3d-enc/goldpin_hs-side-section.png", height: 6cm),
))

Drugi element zapewnia właściwą strukturę śilnika:
- 5 szczelin na elementy, z otworami na pogo-piny do kontaktu elektrycznego
- kanał przekierowujący gaz między anode a anty-katode
- miejsce na magnes

#figure(caption: [Obudowa silnika od tylnej strony i w przekroju.], {
  grid(
    columns: 2,
    image("images/3d-enc/si_hs-angle-back.png"),
    // image("images/3d-enc/si_hs-angle.png"),
    // image("images/3d-enc/si_hs-side.png"),
    // image("images/3d-enc/si_hs-side-section.png"),
    image("images/3d-enc/si_hs-angle-section.png"),
  )
})

Ostatnim elementem obudowy jest zatyczka, którą nakłada się na otwartą część obudowy - zapobiega wydostawaniu się gazu bokiem.

#rys("images/3d-enc/all-angle.png", "Wszystkie elementy obudowy razem.", width: 9cm),

Zaprojektowaną obudowę wydrukowałem na drukarce żywicznej Asiga. Posiada ona bardzo dużą precyzję, dzięki czemu wszystkie elementy idealnie do siebie pasowały - jest to szczególnie ważne w miejscach łączeń, przez które będzie przepływał gaz.

Drugim powodem wykorzystania drukarki żywicznej jest fakt, że w wydruku nie będzie gromadzić i wydostawać się powietrze i wilogoć - tak dzieje się z wydrukami FDM przez ich porowate warstwy.

#figure(
  grid(
    columns: 2,
    image("images/3d-enc/pic-goldpin_hs-3.jpg"), image("images/3d-enc/pic-all.jpg"),
  ),
  caption: [Wydrukowana obudowa na płytce PCB.],
)

> bardzo z dupy zdanie które nie wiem gdzie indziej wepchnąć xd a myśle że powinno sie pojawić, chociażby żeby klepać cytowania

Cały model wykonałem w programie Onshape @onshape.

=== Urządzenia do pomiarów i ich automatyzacja

==== Oprogramowanie "quadrupole"

Przeprowadzanie pomiarów na silniku wymaga powiązania odczytów z wielu urządzeń (często różnych marek) - napięcie głównego zasilacza, prąd przepływający przez silnik, czy ciśnienie w komorze. Większosć nowoczesnych przyżądów posiada jakiś rodzaj interfejsu z komputerem i dedykowane oprogramowanie - interfejsy te różnią się, jednak są stosunkowo proste.

Okazało się, że w laboratorium dostrzeżono już ten problem, i powstało oprogramowanie "quadrupole" @quadrupole. Posiada ono zbiór skryptów, które sprowadzają komunikację z każdym przyżądem do wspólnej bazy, co umożliwia wykreślanie danych z nich na wspólnym wykresie i zapis do pomiarów pliku.

W quadrupole'u nie było obsługi mierników z których korzystałem, dlatego zacząłem je impolementować we własnej kopii programu @quadrupoleFork.

#rys("images/quadrupole-ss.png", [Program quadrupole połączony z przepływomierzem Alicat.], width: 85%)

==== Wykorzystanie sztucznej inteligencji do implementacji

Zadanie implementacji komunikacji przyżądów jest zadaniem zasadniczo powtarzalnym:
- znaleźć dokumentacje producenta w internecie
- napisać kod który odczyta komendy wysyłane po USB
- dostosować odczyt do formatu wymaganego przez quadrupole

Na dzień dzisiejszy, modele sztucznej inteligencji (precyzyjniej "LLM-y" #footnote["Large Language Model" - "Duży Model Językowy", czyli model uczenia maszynowego który posługuje się naturalnym językiem.]) radzą sobie świetnie z takimi zadaniami. Uruchomione w odpowiednim programie potrafią już nie tylko pisać kod, ale też uruchamiać komendy na komputerze, testować własny kod z rzeczywistością i poprawiać go aż do uzyskania zarządanego efektu.

Wykorzystując program OpenCode @opencode zadawałem LLM'owi następujące zadanie:

#[
  #set par(first-line-indent: 0pt)

  > "Do tego komputera podłączony jest miernik _XYZ_, który obecnie odczytuje _ABC_. Skomunikuj się z nim oraz napisz jego implementacje w quadrupole.

  LLM następnie wyszukiwał dokumentacjie producenta (lub wręcz samemu dekodował komunikaty USB jeśli jej nie znalazł), pisał implementacje na wzór już istniejących, oraz sprawdzał, czy poprawnie odczytuje ona spodziewane "_ABC_".
]
#figure(terminal(read("images/oc-qp-ut61-1.txt"), font-size: terminal-oc-font-size), kind: image, caption: [Zapytanie o implementacje komunikacji z miernikiem UT61E+ w quadrupole.]),

#figure(
  terminal(read("images/oc-qp-ut61-2.txt"), font-size: terminal-oc-font-size),
  kind: image,
  caption: [LLM samodzielnie odkodowujący protokół komunikacji z miernikiem.],
)

==== Próżniomierz jako alternatywa dla przepływomierza

Początkowo, do pomiaru przepływu gazu używaliśmy przepływomierza "Alicat Mass Flow Meter M". Okazało się jednak, że zakresy w których poprawnie pracuje (>0,5 sccm) nie wystarczają dla przepływów na których chcemy testować silnik ($0.1 ~ 1.0 sccm$).

Założyliśmy, że skoro pompa próżniowa cały czas odprowadza tyle samo gazu, to po ustabilizowaniu się próżni, musi występować korelacja miedzy przepływem doprowadzanym do komory, a ciśnieniem. Zebrane pomiary potwierdziły tą teorie.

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
)

Stosunkowo dobrze pasująca okazała się funkcja sześcienna. Tak więc, odczyty z próżniomierza, we wszystkich pomiarach, traktowaliśmy jako odczyt przepływu po przeliczeniu przez:

$ y["mg/s"] = f(x["Pa"]) = -81.755 * x^3 + 12.655 * x^2 + 0.29 * x + 2.17 * 10^(-3) $

a następnie przeliczając mg/s na sccm.

=== Automatyczna kontrola zaworu

Przepływ gazu do silnika regulowany jest zaworem z precyzyjnym pokrętłem. W celu uzyskania żądanego przepływu w teorii wystarczyłoby więc nastawić pokrętło w miejsce, w którym przepływomierz/próżniomierz wskaże dany pomiar.

W praktyce jednak okazało się, że w całym układzie gazu wpływającego przez zawór, rozprężającego się w komorze, a następnie odpompowywanego przez pompę próżniową - występuje spora bezwładność. Często przeprowadzanie charakterystyki kończyło się z 80% przepływu początkowego, co czyniło go mało wiarygodnym.

Zaprojektowałem więc "nakładkę" na pokrętło z silnikiem krokowym, sterowanym przez Arduino, które na bierząco monitoruje ciśnienie w komorze.

==== Projekt części mechanicznych

Analogicznie jak w przypadku obudowy silnika, w pierwszej kolejności zamodelowałem sam zawór, a następnie reszte części dookoła niego.

#rys("images/kretacz/all.png", [Model nakładki utrzymującej silnik krokowy na zaworze.], width: 10cm),

> tu tak samo z dupy zdanie jak z obudową. może też w jakimś ogólnikowym rozdziale o "używanych narzędziach" będzie to?

Model uchwytu, tak samo jak obudowy silnika, w całości zaprojektowałem w Onshape @onshape.

#rys("images/kretacz/irl.jpg", [Wydrukowana konstrukcja zamontowana na zaworze.], width: 70%)

==== Kod sterownika

Analogicznie jak w przypadku obsługi mierników w quadrupole, cały kod do sterownika został napisany przez LLM'a. W zapytaniu wyjaśniłem dokładnie, jaka jest rola sterownika, w jakim środowisku pracuje, i na jakich jego funkcjach mi zależy. Wskazałem również swoje notatki na komputerze z obsługi próżniomierza. W ciągu 30 sekund LLM napisał klarowny kod który spełniał wszystkie założenia.

#figure(
  terminal(read("images/oc-kretacz-1-2.txt"), font-size: 8pt),
  kind: image,
  caption: [Zapytanie do OpenCode o sterownik do automatycznej kontroli zaworu, oraz odpowiedź LLM'a z opisem funkcji i instrukcjami użycia.],
)

Analogicznie jak z profesjonalnymi miernikami, poprosiłem LLM'a o zaimplementowanie obsługi sterownika zaworu w quadrupole.

#figure(
  terminal(read("images/oc-qp-kretacz-1.txt"), font-size: terminal-oc-font-size),
  kind: image,
  caption: [Zapytanie do OpenCode o implementacje sterownika zaworu w quadrupole.],
)


==== Kalibracja ADC w Arduino

Dzięki odczytowi próżniomierza przez sterownik zaworu, mogliśmy oszczędzić sobie dodatkowych mierników na stanowisku. Obniżałoby to jednak precyzje tego odczytu, ponieważ:
- przetwornik ADC w Arduino jest niższej jakości
- sygnał z próżniomierza 0-10 V jest przepuszczany przeż dzielnik napięcia 1:2, a następnie mnożony razy 2 - tolerancja rezystorów może dodać odchyłek

Przygotowałem więc charakterystyke napięciowo-napięciową między wskazaniem Arduino a miernika EuroMeasure, który jest najdokładniejszym w laboratorium.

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
)

Wynika z niego, że odczyt z Arduino należy przeliczyć funkcją:

$ y = x*1.02 - 0.0236 $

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
    // Kalibacja odczytu z napięciem zasilania
    float v = sum / 16.0f / 1023.0f * vcc * DIVIDER;
    // Kalibracja funkcją liniową
    return v * CAL_GAIN + CAL_OFFSET;
  }
  ```])


= Pomiary

== Charakterystyki prądowo-napięciowe

Charakterystyka prądowo-napięciowa to podstawowy pomiar który pozwoli np. znaleźć napięcie anody przy którym płynie największy prąd - a więc jest generowana największa ilość jonów.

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
)

Charakterystykę przeprowadziłem dla różnych przepływów gazu, żeby zobaczyć też jakie ma on znaczenie. Widać, że dla $Q = 0.12 sccm$ silnik nie generuje jonów w żadnym stopniu - dopiero przy $Q approx 0.15 sccm$ charakterystyka nabiera kształtu. W kolejnych seriach prąd maksymalny rośnie wraz z zwiększym przepływem.

Optymalne napięcie dla anody przypada na 1000 V, i właśnie z takim parametrem była przeprowadzana reszta pomiarów.


== Wygrzewanie silnika

Poczas przeprowadzania pomiarów zauważyłem, że pierwsze zawsze wychodziły bardzo niespójne, za to po paru próbach później wyglądały znacznie lepiej. Sprawdziłem więc jak silnik zachowuje się od pierwszego uruchomienia danego dnia, pozostawiony na dłużej, ze stałym zasilaniem:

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
)

Jak widać nie wygrzany silnik dodawał aż 140 #uAmp do prądu anody. Źródłem tego jest najpewniej wilgoć i wszelakie cząsteczki które osiadły na powierzchni silnika podczas nieobecności w laboratorium.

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
)


== Ciąg

#let atomicMassKg = 1.66053907e-27 // 1u to kg
#let elementaryCharge = 1.602176634e-19

Ponieważ silnik generuje ciąg rzędów #(sym.mu)N, mierzenie go standardowymi metodami (np. tensometrami) byłoby bardzo problematyczne. Zdecydowałem więc mierzyć go pośrednio - wyłapując jony wylatujące z silnika i obliczając ich energie.

Jony to dodatnio naładowane atomy/molekuły (pozbawione jednego lub więcej elektronów) - są zatem nieobojętne elektrycznie, i to właśnie wykorzystałem. Naprzeciwko silnika jest umieszczona sonda~(5), na której zbierane jony będą generować prąd. Do tego przed sondą znajduje się siatka~(4) podłączona do masy, która wyłapuje elektrony wyrzucone z jonów. Nie generują prawie żadnego ciągu, a wpływałyby mocno na pomiar.

#rys-oznaczony("images/3d-enc/pic-all-zoom.jpg", [Konstrukcja silnika:], radius: 7pt, width: 11cm, (
  (x: 75%, y: 60%, opis: "katoda"),
  (x: 55%, y: 55%, opis: "anoda"),
  (x: 33%, y: 50%, opis: "anty-katoda"),
  (x: 80%, y: 33%, opis: "siatka filtrująca jony"),
  (x: 75%, y: 27%, opis: "sonda wychwytująca jony"),
  (x: 55%, y: 75%, opis: "miejsce na magnes."),
)),

Ciąg \[N\] to iloczyn masy wyrzucanej na sekunde \[kg/s\] i jej prędkości \[m/s\]. Będziemy zatem potrzebować obu tych składników.

=== Obliczenia wyrzucanej masy

Ponieważ znaczna większość jonów ma jeden brakujący elektron, niesie sobą ładunek $Q = 1 e$ (#num(elementaryCharge) C). Prąd to z definicji "ilość ładunku w czasie" - dzieląc więc mierzony prąd przez ładunek jednego jonu, otrzymamy ich ilość w ciągu jednej sekundy:

$
  I = Q/t quad => quad I / Q = 1/t \
$

Teraz wystarczy przemnożyć ich ilość razy masę. Masa jednej cząsteczki to:

$ m = n * A_r * m_u $
Gdzie:
- n - liczba atomów w jednej cząsteczce jonu,
- $A_r$ - względna masa atomowa danego gazu,
- $m_u$ - stała masy atomowej (#num(atomicMassKg) kg).


Przykładowo masa atomowa azotu to 14 unitów, i zazwyczaj występuje on w postaci dwóch atomów ($"N"_2^+$):

$ m_N_2^+ = 2 * 14 * #num(atomicMassKg) kg = #num(2 * 14 * atomicMassKg) kg $

Łącząc te dwie otrzymujemy funkcje na ilość wyrzucanej masy w czasie:

$ m/t = f(I) = I/e * m $
Gdzie:
- $I$ - prąd zmierzony na sondzie \[A\],
- $e$ - ładunek elektryczny jednego jonu \[C\],
- $m$ - masa jednej cząsteczki jonu.


=== Obliczenia prędkości jonów

Wylatujące jony będą miały różne prędkości, i trzeba zmierzyć jaka ich ilość przypada na jaką prędkość. Dokonałem tego podziału poprzez ustawianie coraz wyższego napięcia na sondzie.

Ta metoda wykorzystuje fakt, że jon, który przejdzie przez napięcie $U$ musi mieć energię conajmniej $e * U$, a to można zrównać z wzorem na energie kinetyczną: $1/2 m v^2$ - jest zależna od masy (którą znamy), i prędkości, której szukamy:

$ e U = 1/2 m v^2 quad => quad v = sqrt(2 e U / m) $

Gdzie:
- $e$ - ładunek elementarny pojedynczego jonu [C]
- $U$ - napięcie na sondzie [V]
- $m$ - masa cząsteczki jonu [kg]
- $v$ - prędkość jonu [m/s]

Zwiększając napięcie na sondzie zaobserwujemy coraz mniejszy przepływ prądu, a to będzie oznaczać, że "właśnie odcieliśmy jony, o prędkośći mniejszej niż $v$".

=== Obliczenia ciągu

Przypominając wzór na ciąg: $T = m/t * v$ - potrzeba przemnożyć dwa poprzednie wzory. Gdyby wszystkie jony były jednakowe:

$
  T = m/t * v quad = quad I/e * m * sqrt(2 e U / m) =\
  = I * sqrt(1/e^2) * sqrt(m^2) * sqrt(2e * U/m) quad = quad I * sqrt(2e * U/m * m^2 * 1/e^2) = \
  = I sqrt(2 (m U)/e)
$

Ponieważ trzeba policzyć indywidualnie ilość jonów o danej prędkości, użyjemy tego wzoru jako całki z pomiarów prądowo-napięciowych:

$ T = integral (d I)/(d U) sqrt((2 m U)/e) d U approx sum_k Delta I_k sqrt(frac(2 m U_k, e)) $


=== Pomiary

Pomiar ciągu wykonałem w warunkach, w których silnik pracował jak dotąd z największą mocą - napięcie anody 1000 V, anty-katody -90 V, oraz duży przepływ 0,842 sccm.

#let a = ciag-analiza(pomiary-ciagu.find(p => p.plik == "azot2.5e-4"))

Na wykresie prądowo-napięciowym widać, jak prąd rośnie najbardziej w okolicach 300 V, i zaczyna się stabilizować po 500 V:

#ciag-wykres-pradu(a, width: 12cm, height: 6cm)

Po przeliczeniu każdego z punków pomiarowych na prędkość jonów i otrzymywany z nich ciąg, widać jak całościowy ciąg silnika składa się z rozkładu gausa o środku \~48 km/s:

#ciag-wykres-gestosci(a, width: 12cm, height: 6cm)

Korzystając z pełnego wzoru, ciąg silnika to #underline($T = #calc.round(a.ciag * 1e6, digits: 3) uN$). Moc silnika wynosiła w tym przypadku $P = #a.m.u-a "V" * #calc.round(a.i-a * 1e6, digits: 0) uAmp = #calc.round(a.moc * 1e3) "mW"$, a więc sprawność silnika to #underline($eta = T/P = #calc.round((a.ciag * 1e6) / a.moc, digits: 3) uN/W$).


== Wnioski z pomiarów



= Wnioski ogólne i podsumowanie

> slop check całego tego rozdziału

Ostatnim pytaniem jest, gdzie na tle innych napędów plasują się zmierzone parametry. @wykres-rodziny pokazuje ciąg w funkcji mocy elektrycznej dla dobrze udokumentowanych przedstawicieli czterech głównych rodzin napędów elektrycznych (GIT z jonizacją wyładowaniem DC, silniki Halla, elektrospraye i FEEP-y oraz GIT-y z jonizacją RF); punkty danych wraz ze źródłami zestawia @tab-rodziny. Obie osie są logarytmiczne, a każda rodzina tworzy charakterystyczne pasmo rozciągnięte wzdłuż przekątnej: silniki Halla i duże GIT-y zajmują rejon od setek watów do kilowatów i od kilkunastu do kilkuset mN, elektrospraye i FEEP-y schodzą do mikro-Newtonów przy pojedynczych watach, a silniki jonowe RF wypełniają pasmo od kilkudziesięciu do kilkuset watów.

// Punkty danych: (x: moc [W], y: ciąg [mN]) - źródła w tabeli @tab-rodziny.
#let bigMark = 6pt
#let rodziny = (
  (label: [GIT (DC)], x: (421, 4300), y: (17.2, 166), mark-size: bigMark),
  (label: [Silniki Halla], x: (350, 700, 1350, 5000), y: (20, 40, 80, 300), mark-size: bigMark),
  (label: [Elektrospray/FEEP], x: (1, 1.5), y: (0.008, 0.074), mark-size: bigMark),
  (label: [GIT RF], x: (55, 459), y: (0.8, 15), mark-size: bigMark),
  (label: [Niniejsza praca], x: (0.851,), y: (0.001286,), mark: "s4", mark-size: 10pt),
)

#figure(
  caption: [
    Ciąg w funkcji mocy elektrycznej dla przedstawicieli głównych rodzin napędów elektrycznych
    (punkty danych i źródła: @tab-rodziny) oraz zmierzony punkt pracy silnika
    z niniejszej pracy (pomarańczowy krzyżyk). Obie osie logarytmiczne.
  ],
  graph(
    none,
    rodziny,
    xscale: "log",
    yscale: "log",
    xlim: (0.1, 10000),
    ylim: (0.0001, 1000),
    xlabel: [Moc elektryczna [W]],
    ylabel: [Ciąg [mN]],
    legend-pos: top + left,
    width: 12cm,
    height: 9cm,
  ),
) <wykres-rodziny>

#figure(
  caption: [
    Punkty danych z wykresu @wykres-rodziny wraz ze źródłami. Podane wartości to punkty
    nominalne przy mocy wejściowej silnika podanej w źródle, a nie pełne mapy
    przepustowości. S-iEPS to moduł ośmiu emiterów wraz z układem zasilania.
  ],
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
    [NanoFEEP (UWE-4)], [FEEP], [1 W], [8 µN], [@bock2017nanofeep],
    [S-iEPS (moduł 8 emiterów)], [elektrospray], [1,5 W], [74 µN], [@krejci2015siceps],
    [Silnik z niniejszej pracy], [GIT MEMS], [0,851 W], [1,286 µN], [—],
  ),
) <tab-rodziny>

Silnik z niniejszej pracy (851 mW, 1,286 µN) wypada dokładnie w rejonie elektrosprayów i FEEP-ów - najniższomocowym zakątku tej przestrzeni projektowej. W odróżnieniu od nich jest to jednak silnik jonowy z siatką, zasilany zwykłym gazem (azotem), a nie cieczą jonową lub ciekłym metalem. Z wykresu widać też, że poniżej jednego wata nie ma obecnie żadnego latającego silnika jonowego z siatką - to nisza, którą mogą zapełnić właśnie rozwiązania wykonane technikami MEMS, jak opisywany w pracy prototyp.

#bibliography("bibliography.bib", style: "ieee", title: "Bibliografia", full: false)
