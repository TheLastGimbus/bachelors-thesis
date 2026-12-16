// Krótkie notatki do rozdziału "Przegląd literatury". NIE jest częścią pracy.
// Kompilacja: typst compile notatki-przeglad-literatury.typ
// Numery stron = numery wydrukowane na stronie. Bibliografia: wspólny bibliography.bib.
#set page(paper: "a4", margin: 2cm)
#set text(font: "Liberation Serif", size: 11pt, lang: "pl")
#set par(justify: true)
#set heading(numbering: "1.")
#show figure.where(kind: table): set figure(supplement: "Tab.")
#show figure.where(kind: table): set figure.caption(position: top)

#let uwaga(body) = block(fill: rgb("#fff3cd"), inset: 9pt, radius: 3pt, width: 100%, body)

#align(center)[#text(size: 16pt, weight: "bold")[Przegląd literatury - notatki]]

#uwaga[
  *Trzy rzeczy do wiedzenia:*
  + Literatura dzieli napędy inaczej niż Ty: *chemiczne* i *elektryczne*; elektrosprej, GIT i Hall to podtypy elektrycznych (elektrostatycznych) @nasaSoa2026[s. 65] @alnaqbi2024review[sekcja 3]. NASA: „HETs are a form of ion propulsion” @nasaSoa2026[s. 90], więc „jonowe = Hall + GIT” jest ok. RF to podtyp GIT (obok DC) @nasaSoa2026[s. 86].
  + Zimny gaz NASA zalicza do chemicznych, Alnaqbi nie (brak reakcji) - jedno zdanie wyjaśnienia wystarczy.
  + Twoje „2000 km/h": pasuje do zimnego gazu (0,4-1,1 km/s), ale chemia ma do 5,5 km/s @mazouffre2016ep. Podawaj Isp w sekundach.
]

= Zakresy parametrów (jedna tabela do pracy)

#figure(
  caption: [Urządzenia dla małych satelitów, NASA SOTA 2026 @nasaSoa2026[s. 66].],
  table(
    columns: 3,
    align: (left, left, left),
    table.header[*Technologia*][*Ciąg*][*Isp [s]*],
    [Hydrazyna], [0,25-28 N], [180-285],
    [Zimny gaz], [10 µN-3,6 N], [40-110],
    [Elektrosprej (+FEEP)], [20 µN-20 mN], [225-3000],
    [GIT], [0,1-20 mN], [500-3000],
    [Hall], [0,25-55 mN], [200-1920],
  ),
)

Ograniczenie elektrycznych: ciąg/moc \< 75 mN/kW, czyli 500 W daje najwyżej 38 mN @nasaSoa2026[s. 65]. Nanosatelita 1-10 kg ma ok. 100 W na cały statek, CubeSat „few to tens of W” @hsu2023compendium[s. 4].

= Chemiczne (+ zimny gaz)

- $v_e$ ograniczone energią w paliwie, max ok. 5,5 km/s; w elektrycznych energia pochodzi z zewnątrz @mazouffre2016ep.
- Niskie Isp (tabela). Hydrazyna: „corrosive, toxic, and potentially carcinogenic”, wymaga skafandrów SCAPE, utrudnia lot z innymi ładunkami @nasaSoa2026[s. 68].
- Napęd na CubeSacie musi spełniać AFSPCMAN 91-710 i mieć 3 zabezpieczenia przed aktywacją @cdsRev14[s. 10].
- Plusy (uczciwie): prosty, tani, dobry do orientacji; zimny gaz jest nietoksyczny @nasaSoa2026[s. 76]. Przykład: MarCO (zimny gaz R236fa) @nasaSoa2026[s. 78].

= Elektrosprej / FEEP

- Jony lub krople wyciągane z cieczy (ciecz jonowa, ciekły ind/gal) polem elektrycznym @nasaSoa2026[s. 83].
- Dobrze się miniaturyzuje, bo nie ma jonizacji w objętości @krejci2018ieee[sekcja VI.C]. MIT S-iEPS (MEMS): 74 µN, Isp \> 1150 s, \< 1,5 W, 0,2U, bez neutralizera @krejci2015siceps. NanoFEEP: \< 40 µN, \< 3 W, 0,16 kg @nasaSoa2026[s. 112].
- Wady: przewodzący strumień może zwierać i zanieczyszczać panele @nasaSoa2026[s. 84]; osad paliwa kończy życie głowicy, kropelki obniżają Isp @nasaSoa2026[s. 85]; degradacja elektrochemiczna @oreilly2021review[sekcja 3.1]. Na UWE-4 3 z 4 głowic miały anomalie @nasaSoa2026[s. 86].

= Silniki jonowe

*Hall*
- Najliczniej latający napęd elektryczny (Starlink, OneWeb) @nasaSoa2026[s. 90]; Isp niższe niż GIT, ale większy ciąg/moc @krejci2018ieee[sekcja II].
- W małej skali sprawność spada: poniżej ok. 500 W rośnie stosunek powierzchni do objętości, więcej strat na ściankach @moskovitz2026lowpower; magnetyk się nasyca i brakuje miejsca @smirnov2007cht.
- Najmniejsze: MUSIC-SI 20 W, spaceware nano 60 W @nasaSoa2026[s. 114].

*GIT (DC i RF)*
- Plazma w komorze, jony przyspieszane siatkami, potrzebny neutralizer @nasaSoa2026[s. 86].
- Miniaturowe: BIT-3 (jod, 1 mN, 70 W), NPT30-I2 (jod, \< 1,3 mN, \< 81 W), RIT µX (\< 0,5 mN, \< 50 W) @nasaSoa2026[s. 113]; MiXI 0,03-1,54 mN @wirz2008mixi.
- Wady: ładunek przestrzenny ogranicza ciąg, siatki erodują i zwierają się od zanieczyszczeń (szczelina \< 1 mm), skomplikowana elektronika WN @nasaSoa2026[s. 86-87].
- Plus ważny dla Twojej metody: ciąg i prędkość jonów łatwo policzyć z pomiarów, bo jonizacja i przyspieszanie są rozdzielone, a wynik mało zależy od ciśnienia w komorze @nasaSoa2026[s. 86].

= Dlaczego silnik jonowy MEMS pasuje do niszy

*Za:*
+ Wysokie Isp = mało paliwa, a zbiornik jest „natural barrier towards miniaturization” @krejci2018ieee[sekcja VI.C].
+ Paliwo gazowe: bez toksyczności hydrazyny i bez zwarć od cieczy/metalu jak w elektrosprejach @nasaSoa2026[s. 68, 84].
+ Precedens: chipowy MEMS-owy silnik jonowy z TU Dresden, 1 cm#super[2], jeden zasilacz DC, argon: Isp 1700 s, ok. 30 µN, jonizacja 28%; dla azotu szacunek 2150 s @tajmar2017mems.
+ Ciąg rzędu µN-sub-mN to i tak maksimum przy kilkunastu watach (limit 75 mN/kW).

*Przeciw (recenzent może to znać):*
+ Holste i in.: silniki z plazmą ograniczoną ściankami (RIT, Hall, ECR) „not miniaturizable”, bo sprawność spada z rozmiarem; FEEP skaluje się odwrotnie @holste2020ion. Krejci i Lozano: podobnie, miniaturyzację ogranicza jonizacja i katoda @krejci2018ieee[sekcje II, VI.B].
+ Elektrosprej już lata w tej samej niszy (S-iEPS, AeroCube-8) @krejci2015siceps.

*Proponowane ujęcie:* nisza = gaz + MEMS + mikro-moc; GIT i Hall się nie skalują, elektrosprej wymaga cieczy; pułapka magnetyczna ma to pogodzić. Wtedy Holste jest motywacją, nie dziurą.

= Pułapka Penninga (grupa z Wrocławia)

- Jonizator MEMS: trzy elektrody + magnes, tworzą „electron trap”; anoda ok. 1000-1500 V, anty-katoda ok. -200 V, B ok. 0,5 T, ciśnienie $10^(-4)$-$10^(-3)$ mbar @grzebyk2019glow - to układ z Twojego rysunku.
- Jonizacja elektronowa do 10% dzięki „Penning-like electron trap” @szyszka2018ionizer.
- Hipoteza (nie cytat): pułapka wydłuża drogę elektronów, więc rozwiązuje problem z Holste. Potwierdź u promotora.
- To były jonizatory do spektrometrii, bez pomiaru ciągu.

= Do sprawdzenia przez Ciebie

- *Holste 2020:* widziałem tylko fragmenty (paywall). Przeczytaj przez VPN uczelni.
- *Rafalskyi 2021 (Nature):* sprawdziłem tylko metadane, nie treść.
- W `bibliography.bib` brakuje danych: Moskovitz (autorzy), Smirnov (tom, strony), Wirz (autorzy).
- Dane producentów (BIT-3 itd.) to deklaracje; NASA sama pisze, że ich nie weryfikowała @nasaSoa2026[s. 111].

#bibliography("bibliography.bib", style: "ieee", title: "Bibliografia", full: false)
