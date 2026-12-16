# Notatki: Przegląd literatury (materiał źródłowy, NIE gotowa proza)

Zebrane z PDF-ów z `papers/` (wyciągnąłem tekst `pdftotext`, więc cytaty są dosłowne i weryfikowalne
pod numerem strony/paragrafu) + z wyszukiwań. Cytaty po angielsku celowo - przetłumaczysz przy pisaniu.
Na końcu: gotowe wpisy do `bibliography.bib` + szkielet rozdziału + pułapki.

---

## 0. Jak szkic promotora układa się do literatury (WAŻNE - 3 rozjazdy)

Szycik Szyszki (silniki: chemiczne / jonowe z podtypami / electrospray) jest *prawie* zgodny z klasyfikacją
standardową, ale recenzent mógłby się przyczepić w trzech miejscach:

1. **Standardowa taksonomia EP jest inna na górnym poziomie.** Literatura dzieli napędy na
   *chemiczne* i *elektryczne*, a elektryczne na **trzy rodziny wg mechanizmu przyspieszania**:
   elektrotermiczne, elektrostatyczne, elektromagnetyczne. To definicja Jahna, powtarzana w każdym
   przeglądzie:
   - Garrigues & Coche 2011, sec. 3, s. 4: *"the technology of electric thrusters can be subdivided
     into three categories: Electrothermal propulsion: the electric energy is used to heat the
     propellant that is expanded through a nozzle. Electrostatic propulsion: the electric energy is
     used to accelerate propellant ions. Electromagnetic propulsion: the electromagnetic forces
     permit the acceleration of a propellant plasma."* (to parafraza definicji Jahna [1] - Jahn 1968,
     "Physics of Electric Propulsion")
   - Keidar et al. 2015, s. 1-2: *"The variety of these devices can be divided into three main
     categories dependent on the mechanism of acceleration: (i) electrothermal, (ii) electrostatic
     and (iii) electromagnetic."*
   - Mazouffre 2016, abstrakt/s. 2: *"Plasma thrusters are classically grouped into three categories
     according to the thrust generation process: electrothermal, electrostatic and electromagnetic
     devices."*
   → Czyli "3 typy" z szycika (chemiczne/jonowe/electrospray) = **praktyka inżynierska**, nie
   taksonomia. Najbezpieczniej: przedstawić standardową taksonomię (z 3 cytowaniami, jak wyżej),
   a potem powiedzieć, że w praktyce smallsatowej interesujące rodziny to GIT/Hall/elektrospray -
   i taka struktura i tak da się złożyć w te same podrozdziały.

2. **Hall to nie jest "podtyp silnika jonowego" w sensie wąskim.** Hall nie ma siatek (to "gridless
   ion thruster" - Garrigues 2011, s. 6: *"HETs are often called gridless ion thrusters"*), a jego
   klasyfikacja jest sporna nawet w literaturze: Mazouffre (tab. 3, s. 6) wpina go w
   *electromagnetic*, sam pisze (s. 12): *"The HT is the only example of a hybrid
   electrostatic-electromagnetic plasma accelerator"*, a Garrigues (s. 8): *"the ion acceleration
   in a HET can also be regarded as a result of the azimuthal electron current across the radial
   magnetic field; these thrusters are sometimes classified in electromagnetic thrusters."*
   → Jak chcesz trzymać Halla wśród "jonowych", masz na to cytowanie ("gridless ion thruster"),
   ale lepiej jawnie napisać, że to akcelerator hybrydowy i klasyfikacja bywa różna.

3. **Liczba "2000 km/h" dla chemicznych jest zaniżona ~2x.** Chemia wylatuje 2-5 km/s
   (7000-18000 km/h). Dobrze cytowalne liczby:
   - Conde 2019, s. 3: *"shuttle main engines deliver hot gases with v_ex ~ 4.4 km/s"* oraz
     *"The highest achievable gas speed in conventional chemical thrusters is limited to
     v_ex << 5.5 km/s by the maximum energy stored per unit mass of the propellant"*
   - Mazouffre 2016, tab. 3, s. 6: chemiczne ciekłe I_sp 200-400 s, cold gas ~50 s
     (→ v_e = I_sp·g₀ ≈ 2-4 km/s).
   → Argument "chemia wylatuje za wolno" jest w pełni uzasadniony, tylko niech liczby stoją.

---

## 1. Rodzina po rodzinie (fakta + cytaty)

### 1.1. Chemiczne
- Zasada: energia chemiczna paliwa → energia kinetyczna przez dyszę. Mazouffre 2016, s. 2:
  *"Propellant mass economy is the main advantage of EP with respect to chemical propulsion for
  which acceleration originates in the conversion of chemical energy into kinetic energy through
  an expansion process"*.
- Sufit prędkości wylotu: Conde 2019, s. 3 (cytat w pkt 0.3 wyżej) - wynika z energii wiązania
  chemicznego, nie da się przeskoczyć bez zewnętrznego źródła energii.
- Przykład z równania Ciołkowskiego (świetny do pracy, gotowy przykład liczbowy) - Conde 2019, s. 3:
  transfer GTO→GEO: przy v_ex ~4.4 km/s paliwo to 405 kg na satelicie 1000 kg; przy 20 km/s -
  tylko 78 kg. *"m_p/m_f = 0.405 ... this calculation leads to m_p = 405 kg for a 1000 kg satellite.
  Increasing v_ex ~ 20 km/s this calculation leads to m_p/m_f = 0.078"*.
- Małe satelity: cold gas to liczbowo dominanta (masz to w bulletach: @shumeiko2026trends,
  MarCO @vaccoMarco) - I_sp ~40-110 s, czyli i tak o rząd gorsza od EP.

### 1.2. Elektryczne - elektrotermiczne (resistojet, arcjet)
- Mazouffre 2016, s. 5, sec. 3.1: grzanie prądem Joule'a / łuk; I_sp sufit z temperatury ścianek.
  Cytat kluczowy do uzasadnienia "dlaczego nie elektrotermiczne": Mazouffre 2016, s. 5:
  *"EP offers two strategies to circumvent the limitations illustrated by equation (12): where the
  propellant can be heated to a very high temperature an electrothermal approach can be taken;
  where the kinetic energy production does not rest on a thermal process an
  electrostatic/electromagnetic approach can be taken."* - czyli elektrotermiczne wciąż tną I_sp
  termiką materiałową (I_sp ≤ ~500 s, tab. 3 s. 6).
- Keidar 2015, s. 2: *(i) Electrothermal thrusters employ electric energy to heat propellant. In
  this case the acceleration mechanism is based on the pressure gradient, which is the same
  acceleration mechanism as the one employed in chemical thrusters.* - czyli "to wciąż chemia,
  tylko grzana prądem".

### 1.3. Elektryczne - elektrostatyczne
#### a) Gridded ion thruster (GIT) - RODZINA SILNIKA Z PRACY
- Definicja + rozdział jonizacji od przyspieszania: Mazouffre 2016, s. 9, sec. 4.1:
  *"The propellant ionization and ion acceleration processes are physically separated in a GIE,
  contrary to the thrusters previously described. This special feature permits a fine tuning of
  thrust and exhaust velocity."*
- **Podtypy wg sposobu jonizacji** (to jest właśnie "gridded / RF /..." z szycika). Garrigues &
  Coche 2011, s. 6:
  *"Different types of GIEs exist according to the method used to ignite the plasma discharge.
  Among them, a dc electron bombardment with multipole confinement (also called Kaufman source)
  in the United States and the United Kingdom, a RF ion source in Germany, and an electron
  cyclotron resonance source in Japan."*
  - To samo u Mazouffrego 2016, s. 9: *"GIEs are classified according to the way electrical energy
    is transferred to the gaseous propellant"* + opis DC (hollow cathode, 10-50 eV), RF (s. 9:
    *"RF ion engines offer several advantages with respect to DC engines despite a slightly lower
    thrust efficiency: the internal cathode is not required, magnetic confinement is unnecessary
    and the erosion of the chamber is reduced"*) i ECR/mikrofalowy (2.45 GHz, Hayabusa - s. 9).
- Fizyka ekstrakcji: prawo Childa-Langmuira ogranicza gęstość prądu. Mazouffre 2016, s. 10, wz.
  (15)-(16) + komentarz: *"This equation shows that the thrust is proportional to the open area of
  the grids, i.e. to the size of the device, and independent of the nature of the propellant."*
  → **To jest fizyczne uzasadnienie skalowania w dół do chipu**: ciąg ∝ powierzchnia, więc GIT
  skaluje się do µ-wymiarów naturalnie (mniejszy odstęp siatek d_ef f ~ 1 mm → w MEMS jeszcze
  mniejszy → wyższa dopuszczalna gęstość prądu przy niższym napięciu).
- Parametry klasy (Mazouffre 2016, tab. 3 s. 6 + sec. 4.2 s. 10): I_sp ~3000 s, ciąg 1e-3-0.1 N,
  moc 0.1-5 kW, życie >30 000 h, sprawność ciągu >70%, dywergencja wiązki ~10°, T/P ~30-40 mN/kW.
- Dziedzictwo lotów (GIT to najbardziej "lotna" technologia EP):
  - SERT-1, 20.07.1964 - pierwszy lot EP z silnikiem jonowym (NASA Glenn; strona GRC:
    grc.nasa.gov/WWW/ion/past/60s/sert1.htm). Mazouffre 2016, s. 1: *"The first in-space
    demonstrations of EP occurred in 1964 and were achieved with an ion engine aboard the Space
    Electric Rocket Test (SERT-1) spacecraft"*. Garrigues 2011, s. 4: to samo + daty.
  - Deep Space 1 (fot. 30 cm GIE - Garrigues 2011, fig. 3, s. 6), Hayabusa (ECR) - Mazouffre s. 9.
  - RF: RIT-10 (Giessen) latał na EURECA i ARTEMIS (Art. Holste 2020 + IEPC-2003-031:
    "FORTY-YEARS OF GIESSEN EP-ACTIVITIES"; ARTEMIS użyła RIT-10 do ratowania orbity po
    awarii rakiety - świetny story, patrz też IEPC-1991-001).
- **Miniaturyzowane GIT-y (stan sztuki najbliżej pracy):**
  - µN-RIT (Giessen/ArianeGroup): µNRIT-2.5 - zakres ciągu 50-500 µN, moc RF <15 W
    (IEPC-2011-013: "Performance verification of the µNRIT-2.5 thruster on the Nanobalance
    Facility"); I_sp do 3420 s przy U 800-2000 V (Gollor, IEPC-2007-019). Kandydat do misji typu
    LISA/NGGM. → dowód, że GIT da się zmniejszyć do µN przy kilku-w-kilku W, ale to wciąż
    konwencjonalna mechanika + lampka RF, nie MEMS.
  - **MEMS-chip Tajmara** (TU Dresden) - w `papers/`: Tajmar, Laufer, Bock 2017, J. Phys.: Conf.
    Ser. 840 012012: *"a compact MEMS ion thruster on the chip with a size of only 1cm² that can be
    simply attached to a gas feeding line"* + *"It provides a specific impulse greater than 1000 s
    and only requires a single DC voltage"*. Ale uwaga: to silnik **field-emission** (a'la FEEP z
    gazem), NIE wyładowanie plazmowe - dobra pozycja do pokazania, że "MEMS + jonowy" istnieje,
    a Twoja praca robi to inaczej (Penning + ekstrakcja przez siatkę).
  - Kontekst Penninga w MEMS: Green, Malhotra, Gianchandani 2013, JMEMS 22(2), 309-317 -
    "Sub-Torr Chip-Scale Sputter-Ion Pump Based on a Penning Cell Array Architecture"
    (Uniwersytet Michigan) - ta sama fizyka (komórki Penninga na chipie), tylko do pomp jonowych.
    Użyteczne, żeby pokazać, że mikrozrobiona komórka Penninga jest w stanie sich działać.

#### b) Hall (HET)
- Zasada: bariera magnetyczna + przyspieszenie jonów w polu E wewnątrz plazmy quasineutralnej;
  brak siatek = brak ograniczenia Childa. Mazouffre 2016, s. 11-12, sec. 5.1.
- Parametry: I_sp <2000 s, T/P ~60 mN/kW, gęstość ciągu >30 N/m², dywergencja >30°, sprawność
  ~50% (Mazouffre 2016, s. 12). Pierwszy lot: Meteor 1972 (Mazouffre s. 11; Garrigues s. 4:
  *"The Soviet Meteor satellite with a pair of HETs for the first time on board flew on the
  1 March 1972"*). SMART-1: PPS®1350 (fot. w Garrigues fig. 4, s. 7).
- **Czemu nie dla nanosatelit:** niskie ciśnienie wymaga katody (BaO/LaB6) i pola magnetycznego;
  niska moc = problem. Mazouffre 2016, s. 12: *"Low-power HTs (≈100 W) are well suited for drag
  compensation of observation satellites..."* - czyli najniższa sensowna klasa to ~100 W, a
  nanosatelita ma kilka-kilkanaście W na napęd (masz w bulletach @hsu2023compendium).
  Mocniejszy argument fizyczny: Levchenko et al. 2018 (APR 5, 011104, s. 13-14): plazmowe silniki
  *"based on a stationary plasma"* cierpią *"from the increased surface-to-volume ratio as the
  geometric dimensions of the device are reduced"* - czyli miniaturyzacja Halla bije w straty
  na ściankach; GIT ma plazmę oddzieloną od przyspieszania, więc ekstrakcja skaluje się lepiej.

#### c) FEEP / elektrospray
- Zasada: Taylor cone - Levchenko et al. 2018 (APR), sec. 2, s. 13: *"an electrostatic voltage is
  applied between a liquid propellant, exiting from a small diameter capillary, and an extraction
  electrode. At the capillary's facet, the electric field deforms the surface of the liquid into a
  sharp tip, i.e., the Taylor cone."*; paliwo: ciecz jonowa (elektrospray) / metal ciekły (FEEP).
- Precyzja absolutna klasy µN: ST7-DRS na LISA Pathfinder - koloidowe CMNT (Busek+JPL):
  5-30 µN, rozdzielczość ≤0.1 µN, szum ≤0.1 µN/√Hz (AIAA 2008-4826; wyniki lotu: Phys. Rev. D 98,
  102005 (2018) - *"ST7-DRS provided the first demonstration of colloidal micropropulsion
  performance in space"*).
- Czemu nie "główny napęd" nanosatelity: ciąg za mały na manewry orbitalne (to silnik do
  mikro-Newotnowego utrzymywania pozycji), paliwo ciekłe (wetting, przechowywanie) - por.
  Tajmar 2017, s. 1: *"eliminating all propellant-related wetting and contamination issues that
  are common for FEEP or Colloid thruster"*.
- Elektrospray jest zresztą jawnie MEMS-owy (MIT iEPS/TILE - masz w bulletach @alnaqbi2024review) -
  czyli MEMS w EP nie jest egzotyką, tylko standardem w tej rodzinie. To wspiera tezę pracy.

### 1.4. Elektryczne - elektromagnetyczne (PPT, MPD, VAT/µCAT)
- Zasada: siła Laplace'a j×B na plazmę. Garrigues 2011, s. 8: *"Electromagnetic thrusters use
  (j × B) Laplace force to accelerate the propellant plasma."*
- Do nanosatelit wchodzi PPT/µCAT (impulsowe, paliwo stałe Teflon/metal): Keidar 2015 (abstrakt):
  µCAT *"demonstrated range to date of 1-50 Hz producing thrust ranging from 1 µN to 0.05 mN"*.
  Wystarczy 1-2 zdania + odesłanie do bulletów (PPT/VAT @nasaSoa2026, @shumeiko2026trends).

### 1.5. (opcjonalnie) napędy bezpaliwowe
Żagle/drag sails/plasma brake - masz w bulletach @nasaSoa2026. Jedno zdanie na domknięcie "innych
opcji" wystarczy.

---

## 2. Łańcuch argumentów "czemu jonowy = idealny do niszy nanosatelit" (szkielet dedukcji)

1. **Budżet mocy → sufit ciągu.** Nanosatelita 1-10 kg ma ~kilka-kilkanaście W na napęd
   (@hsu2023compendium, masz w bulletach). EP daje T/P <75 mN/kW (@nasaSoa2026), a w praktyce
   GIT ~30-40 mN/kW, Hall ~60 mN/kW (Mazouffre 2016, s. 10 i 12). → realny ciąg to µN-sub-mN
   niezależnie od technologii; więc nie ma sensu wybierać technologii o wysokim ciągu - wybiera się
   po I_sp i precyzji.
2. **Przy małym ciągu liczy się I_sp** (ile paliwa na manewr): równanie Ciołkowskiego + przykład
   405 kg vs 78 kg (Conde 2019, s. 3). Chemia nie gra roli bo 1) sufit v_ex <5.5 km/s, 2) na
   nanosatelitę i tak za ciężka (zbiorniki, inhibity - masz @cdsRev14, @nasaSoa2026 w bulletach).
3. **W klasie µN-sub-mN GIT wygrywa parametrami**: sprawność >70%, dywergencja ~10° (mniejsze
   ryzyko impingementu - por. przypadek UWE-4 @kramer2020uwe4), I_sp ~3000 s, życie >30 kh,
   fizyka przewidywalna (Mazouffre 2016, sec. 4.2: *"The underlying physics is well understood and
   numerical simulations can perfectly predict performances and lifetime."*).
4. **GIT jedyny skaluje się w dół "darmo"**: ciąg ∝ powierzchnia siatek, niezależnie od paliwa
   (Mazouffre, wz. (16)); separacja jonizacji/przyspieszania daje precyzyjną regulację ciągu
   (Mazouffre s. 9); Hall rozpada się przy zmniejszaniu (surface-to-volume, Levchenko 2018).
   Dowód na to, że to nie teoria: µN-RIT (50-500 µN, <15 W) i MEMS-chip Tajmara (1 cm², >1000 s,
   jedno napięcie DC).
5. **Precyzja µN = nowe typy misji** (formacje, drag-free, high-res imaging): Keidar 2015, s. 2:
   *"These platforms require very small levels of thrust for very fine attitude control, for high
   resolution Earth imaging and astronomy, and very fine positioning requirements, for spacecraft
   formation flying and interferometry missions."* + LISA Pathfinder (koloidy) jako dowód, że
   rynek µN istnieje.
6. **Wytwarzanie MEMS to dodatkowy, osobny argument**: partia = wszystkie sztuki naraz, zero
   ruchomych części, integracja paliwa, paralelizacja - Levchenko 2018 (APR 5, 011104, s. 14-15):
   *"Miniaturization via MEMS technologies... brings with it the paradigm of massive parallelization
   of microthrusters. No longer will individual thrusters have to be tailored to the impulse bit
   and thrust ranges demanded by a specific mission. Instead, analog to the developments in display
   technology, thrusters of the desired thrust will be created by operating a large or very large
   number of identical single microthrusters, like the individual pixels comprising displays of
   very different sizes."*
7. **Luka, którą adresuje praca**: FEEP/elektrospray-MEMS i NanoFEEP już latają (bullety), RF-GIT
   miniaturyzowany istnieje (µN-RIT), ale **GIT w wykonaniu MEMS z jonizacją w wyładowaniu
   (Penning) na krzemie - to jest nisza, o której nie ma lotnych rozwiązań**; stąd potrzeba
   charakterystyki prototypu (puenta do spisania własnymi słowami; por. ostatni bullet w worku:
   "silniki jonowe w technologii MEMS z siatkami dopiero wchodzą").
8. **Kontrargumenty do uczciwego adresowania** (recenzent zapyta):
   - Mazouffre 2016, s. 10: *"Ion thrusters are heavy and bulky EP devices with a complicated power
     processing unit able to deliver high voltages"* - odpowiedź: właśnie dlatego MEMS-owy GIT to
     temat badawczy; PPU to problem elektroniki, nie fizyki.
   - Erozja siatek determinuje życie (Mazouffre s. 10; Garrigues s. 6) - w skali pracy: pomiary
     charakterystyk, nie test życia; napisać to wprost.
   - Neutralizator / ładunek przestrzenny przy małej aparaturze - do wątku o wyzwaniach.

---

## 3. Wpisy do `bibliography.bib` (DOIs zweryfikowane - sprawdź build po dodaniu)

```bibtex
@article{garrigues2011comparisons,
  title={Electric propulsion: comparisons between different concepts},
  author={Garrigues, Laurent and Coche, Pascal},
  journal={Plasma Physics and Controlled Fusion},
  volume={53}, number={12}, pages={124011}, year={2011},
  doi={10.1088/0741-3335/53/12/124011}
}
@article{keidar2015smallsat,
  title={Electric propulsion for small satellites},
  author={Keidar, Michael and Zhuang, Taisen and Shashurin, Alexey and Teel, George and Chiu, Dereck and Lukas, Joseph and Haque, Samudra and Brieda, Lubos},
  journal={Plasma Physics and Controlled Fusion},
  volume={57}, number={1}, pages={014005}, year={2015},
  doi={10.1088/0741-3335/57/1/014005}
}
@article{conde2019plasma,
  title={Plasma propulsion for telecommunication satellites},
  author={Conde, Luis},
  journal={Journal of Physics: Conference Series},
  volume={1326}, pages={012001}, year={2019},
  doi={10.1088/1742-6596/1326/1/012001}
}
@article{holste2020ionthrusters,
  title={Ion thrusters for electric propulsion: Scientific issues developing a niche technology into a game changer},
  author={Holste, Kristof and Dietz, Patrick and Scharmann, Simon and Keil, Kristof and Henning, Torsten and Zsch{\"a}tzsch, Dorothea and Reitemeyer, Matthias and Nausch{\"u}tt, Bernhard and Kiefer, Frank and Kunze, Felix and Zorn, Johannes and Heiliger, Christoph and Joshi, Nishant and Probst, Uwe and Th{\"u}ringer, R and others and Klar, Peter J},
  journal={Review of Scientific Instruments},
  volume={91}, number={6}, pages={061101}, year={2020},
  doi={10.1063/5.0010134}
}
@article{lemmer2017cubesats,
  title={Propulsion for {CubeSats}},
  author={Lemmer, Kristina},
  journal={Acta Astronautica},
  volume={134}, pages={231--243}, year={2017},
  doi={10.1016/j.actaastro.2017.01.048}
}
@book{goebel2008fundamentals,
  title={Fundamentals of Electric Propulsion: Ion and Hall Thrusters},
  author={Goebel, Dan M. and Katz, Ira},
  year={2008},
  publisher={John Wiley \& Sons},
  doi={10.1002/9780470436448}
}
@article{tajmar2017chip,
  title={Chip based {MEMS} Ion Thruster to significantly enhance Cold Gas Thruster Lifetime for {LISA}},
  author={Tajmar, Martin and Laufer, Philipp and Bock, Daniel},
  journal={Journal of Physics: Conference Series},
  volume={840}, pages={012012}, year={2017},
  doi={10.1088/1742-6596/840/1/012012}
}
@article{green2013sputterionpump,
  title={Sub-Torr Chip-Scale Sputter-Ion Pump Based on a {Penning} Cell Array Architecture},
  author={Green, Scott R. and Malhotra, Rajan and Gianchandani, Yogesh B.},
  journal={Journal of Microelectromechanical Systems},
  volume={22}, number={2}, pages={309--317}, year={2013},
  doi={10.1109/JMEMS.2012.2221159}
}
@article{st7drslisapathfinder,
  title={Experimental results from the {ST7} mission on {LISA Pathfinder}},
  author={{ST7-DRS team}},
  journal={Physical Review D},
  volume={98}, pages={102005}, year={2018},
  doi={10.1103/PhysRevD.98.102005}
}
```

Uwagi do bib:
- **Goebel & Katz 2024 (2. wyd.) jest za darmo jako PDF od JPL DESCANSO:**
  https://descanso.jpl.nasa.gov/SciTechBook/series4/Electric_Propulsion_2nd_edition.pdf - jeśli
  wolisz cytować 2. wydanie (2024), jest nowocześniejsze i recenzent nie ma prawa marudzić o
  dostępność.
- `holste2020ionthrusters` = najlepszy pojedynczy przegląd do podrozdziału o GIT (grupa z Giessen,
  czyli ludzie od RIT). Listę autorów przepisałem z PubMed/Scilit - **sprawdź pełną listę w samym
  artykule** (u mnie widniał skrót "and others").
- Do historii RIT: IEPC-2003-031 "Forty years of Giessen EP-activities and the recent µN-RIT
  development" (electricrocket.org/IEPC/031.pdf) i µNRIT-2.5: IEPC-2011-013
  (electricrocket.org/IEPC/IEPC-2011-013.pdf). SERT-1: strona NASA GRC
  (grc.nasa.gov/WWW/ion/past/60s/sert1.htm) - do wpisania jako @online.
- W pracy już masz @mazouffre2016ep i @levchenko2018micropropulsion - to są dwie główne belki
  przeglądu, powyższe się z nimi uzupełnia (Mazouffre = duże satelity; Levchenko = micropropulsion;
  nie dubluj, tylko podziel role w tekście).

---

## 4. Propozycja szkieletu podrozdziału (gdzie co wstawić)

1. **Taksonomia napędów** (1 akapit + ew. rysunek-schemat): chemiczne vs elektryczne; 3 rodziny EP
   (Jahn via Garrigues 2011 s. 4; Keidar 2015 s. 1-2; Mazouffre 2016 s. 2). Tu wpleść liczby z
   tab. 3 Mazouffrego (może być tabela w pracy? tylko uważać na świeżość danych).
2. **Chemiczne - czemu nie tu**: sufit v_ex (Conde s. 3), toksyczność/inhibity (bullety: @cdsRev14,
   @nasaSoa2026), cold gas jako zjawisko przejściowe (bullety: MarCO).
3. **Elektryczne - przegląd rodzin po jednym akapicie**: elektrotermiczne (2-3 zdania, cytat "to
   nadal chemia" Keidar s. 2), elektromagnetyczne (PPT/µCAT, Keidar abstrakt), elektrostatyczne
   → przejście do szczegółów.
4. **Elektrostatyczne szczegółowo**: GIT (typy jonizacji: Kaufman/RF/ECR - Garrigues s. 6; prawo
   Childa + skalowanie - Mazouffre wz. 16; dziedzictwo: SERT-1/DS1/Hayabusa; miniaturyzacje:
   µN-RIT, chip Tajmara), Hall (hybrydowy, czemu nie skaluje się w dół - Levchenko s. 13-14),
   FEEP/elektrospray (Taylor cone - Levchenko sec. 2; LISA Pathfinder ST7).
5. **Puente do pracy**: MEMS jako droga (Levchenko "pixels" cytat) → co już lata (NanoFEEP,
   iEPS/TILE - bullety) → luka: MEMS-GIT z wyładowaniem → "dlatego charakteryzuję prototyp"
   (dr Szyszka; Penning; poniżej w pracy masz już opis konstrukcji).

Przy pisaniu: cytaty po ang. przetłumacz parafrazą (w pracy unikasz dosłownych quote'ów ang. bez
tłumaczenia - patrz styl reszty pracy). Numery stron podałem do wydania IOP z PDF-ów z `papers/` -
jeśli cytujesz "s. X", zweryfikuj w PDF (wyciągnąłem z nagłówków/stopek po pdftotext, powinno się
zgadzać, ale nie biorę za to rękiej gwarancji na 100%).

---

## 5. Ryzyka recenzenckie / sprzątanie

- **@newSpaceWiki, @cansatWiki, @penningWiki** - cytowanie Wikipedii w pracy inż. bywa kwestionowane.
  New Space da się podmienić na źródło prasowe/raport (albo zostawić - to Wstęp, mniej eksponowane).
  Penning: zamiast Wikipedii najlepiej książka (Goebel & Katz mają rozdz. o źródłach jonów) albo
  przegląd źródeł jonowych (np. AIP Rev. Sci. Instrum. 63, 2513 (1992) "Radio-frequency ion sources
  for space propulsion" - to o RF, ale z Giessen; do Penninga poszukaj np. "Penning ion source review").
- Nadmiarowe "AI slop" wpisy w bib (sekcja z komentarzem "Actually my citations" / "AI slop") -
  przy okazji przeglądu warto przejrzeć, które faktycznie weszły do tekstu, żeby bibliografia nie
  puchła pustymi pozycjami (Typst `full: false` i tak pokaże tylko cytowane, więc niskie ryzyko).
- Przy tabelce porównawczej technologii: dane z tab. 3 Mazouffrego (2016) dotyczą satelit dużej
  klasy; dla smallsatów lepiej posiłkować się @nasaSoa2026 / @hsu2023compendium (bullety już to mają).
