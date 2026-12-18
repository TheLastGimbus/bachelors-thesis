# Notatki: wykres ciąg-moc (rozdział "Wnioski") - pełny zbiór danych

Wersja w pracy została **celowo zredukowana do 5 wspólnych źródeł** (12 punktów), żeby
wykres wyglądał jak reprezentacja skali, a nie jak produkt LLM-a. Ten plik zachowuje
CAŁY zebrany i **zweryfikowany** materiał, żeby nie poszedł na marne - do rozszerzenia
wykresu, odpowiedzi recenzenta albo innego tekstu.

Stan w pracy (`Praca Inżynierska - ... .typ`, sekcja `Wnioski ogólne i podsumowanie`):
GIT DC (13-cm XIPS 421 W/17,2 mN; 25-cm XIPS 4,3 kW/166 mN), Hall (SPT-50/70/100/140
350→5000 W, 20→300 mN), RF (RIT-10 459 W/15 mN; NPT30-I2 55 W/0,8 mN),
elektrospray/FEEP (AIS ILIS <0,1 W/3 µN wg przeglądu O'Reilly'ego 2021; NanoFEEP 1 W/8 µN;
S-iEPS 1,5 W/74 µN) + silnik z pracy
(0,851 W / 1,286 µN). Wszystkie 5 źródeł: Goebel & Katz 2008, Rafalskyi 2021 (Nature),
Bock 2017 (IEPC-2017-391), Krejci 2015 (IEPC-2015-149), O'Reilly 2021 (Aerospace,
przegląd - tylko AIS ILIS; `oreilly2021review` w bib). Oś x wykresu zaczyna się od
0,05 W, żeby punkt ILIS nie siedział na osi.

Oryginalny "wzorcowy" wykres ze screenshota (elipsy: Gridded/Hall/Electrospray/RF)
pochodził z innego czatu - jego "dane" nie mają źródła; poniższy zbiór odtwarza
wykres z publikacji pierwotnych.

---

## 1. Pełna tabela punktów (P [W] × T [mN])

Kody definicji mocy: **TI** = moc wejściowa silnika (thruster input); **D** = moc
wyładowania/anody; **PPU** = wejście przetwornicy; **TS** = moc całego układu
(z PPU/neutralizatorem/grzałką, wg opisu).

Kolumna "Weryf." = czytane osobiście w PDF/HTML źródła (✅) albo tylko za
subagentem (⚠️ - sprawdzić przed użyciem).

### GIT (DC/Kaufman/ECR)

| Silnik | P [W] | T [mN] | Moc | Źródło | Cytat | Weryf. |
|---|---:|---:|---|---|---|---|
| 13-cm XIPS (L-3/Hughes) | 421 | 17,2 | TI | Goebel & Katz 2008, tab. 9-1 (doi:10.1002/9780470436448) | "Thruster input power (W) 421 … Thrust (mN) 17.2" | ✅ |
| 25-cm XIPS (low-power SK) | 2000 | 80 | TI | Goebel & Katz 2008, tab. 9-3 | "Thruster input power (kW) 2 … Thrust (mN) 80" | ✅ |
| 25-cm XIPS (high-power OR) | 4300 | 166 | TI | Goebel & Katz 2008, tab. 9-3 | "4.3 … 166" | ✅ |
| T5 (QinetiQ, GOCE/Artemis EITA) | 476 | 18 | TI | Goebel & Katz 2008, tab. 9-4 | "Thruster input power (W) 476 … Thrust (mN) 18" | ✅ |
| 12-cm Kaufman (UK-10 kopia) | 541–611 | 20,9–23,2 | TI | Goebel & Katz 2008, tab. 9-7 | "Thruster input power (W) 541–611 … Thrust (mN) 20.9–23.2" | ✅ |
| NSTAR (NASA, Deep Space 1) | 2300 | 92 | TI | Sovey/Rawlin/Patterson 1999, NASA/TM-1999-209439 | "operates over a 0.5 kW to 2.3 kW input power range providing thrust from 19 mN to 92 mN" | ✅ |
| T6 (QinetiQ, BepiColombo) | 4500 | 143–145 | TI | Snyder et al., AIAA 2010-7114 / JPP 2012 (doi:10.2514/1.B34173) | "nominal throttling capability from 2.5 to over 4.5 kW and produces a thrust level of 75 to 145 mN"; JPP: "At full power the T6 produced 143 mN" | ✅ (AIAA); ⚠️ (143 z JPP) |
| NEXT-C (NASA) | 6900 | 236 | TI (max) | Shastry et al. 2012, NTRS 20130000079 | "6.9 kW vs. 2.3 kW maximum power to the thruster – 236 mN vs. 91 mN maximum thrust" | ✅ |
| µ10 (JAXA, ECR mikrofalowy, Hayabusa) | 350 | 8 | elektryczna | Kuninaka et al., IEPC-2007-9 | "A single μ10 is rated at 8 mN thrust, 3,000 sec Isp, and 350 W electrical power consumption" | ✅ |

### Silniki Halla

| Silnik | P [W] | T [mN] | Moc | Źródło | Cytat | Weryf. |
|---|---:|---:|---|---|---|---|
| SPT-50 (Fakel) | 350 | 20 | TI | Goebel & Katz 2008, tab. 9-8 | "Thruster input power (W) 350 … Thrust (mN) 20" | ✅ |
| SPT-70 | 700 | 40 | TI | Goebel & Katz 2008, tab. 9-8 | "700 … 40" | ✅ |
| SPT-100 | 1350 | 80 | TI | Goebel & Katz 2008, tab. 9-8 | "1350 … 80" | ✅ |
| SPT-140 | 5000 | 300 | TI | Goebel & Katz 2008, tab. 9-8 | "5000 … 300" (Qualified) | ✅ |
| SPT-100B (Fakel) | 1350 | 83 | D | Mitrofanova et al., IEPC-2011-041 | tab. 1: "SPT-100В 83 1600"; nominal przy "discharge power of 1350 W" | ⚠️ (subagent) |
| SPT-50M (Fakel) | 220 | 14,8 | D | Saevets & Semenenko, IEPC-2017-38 | tab. 3: "Discharge Power, W 220 … Thrust, mN 14.0/14.8" (dwie konfiguracje) | ✅ |
| HT100 (SITAEL) | 175 | 9 | D (anoda) | Misuri et al., IEPC-2019-655 | tab. 8: "Power Level (at the anode) 125 W / 175 W … Thrust 6 mN / 9 mN" | ✅ |
| BHT-200 (Busek, TacSat-2) | 200 | 13 | D | Busek datasheet BHT_200_v10 | "Discharge Power: 200 W … Thrust: 13 mN" | ✅ |
| BHT-600 (Busek) | 600 | 39 | D (nominal) | busek.com/bht600 | "600W … 39 mN (Xe)" | ✅ |
| PPS-1350-G (SNECMA, SMART-1) | 1500 | 88 (nominal) / 90 (po 3500 h) | TI | Goebel & Katz 2008, tab. 9-9 / Marchandise IEPC-2005-209 | "Thruster input power (W) 1500 … Thrust (mN) 88"; IEPC-2005-209: "stabilized value of 90 mN after 3500 hours" | ✅ (88); ⚠️ (90) |
| ST-100 (SETS) | 1500 | 107 | wejście | sets.space artykuł (2024) | "For its power of 1.5 kW, the thruster shows excellent performance with a thrust of up to 107 mN" | ✅; UWAGA: aktualna karta produktu podaje 50–95 mN @ 800–1500 W - 107 to marketing |
| SPT-140 (Psyche, JPL pomiar) | 4570 | 279,3 | TS silnika | Snyder et al. 2018, NTRS 20180005324 | tab. 2: "Total Thruster Power, kW 4.57 … Thrust, mN 279.3" (najniższe ciśnienie tła) | ✅ |

### Elektrospray / FEEP

| Silnik | P [W] | T [mN] | Moc | Źródło | Cytat | Weryf. |
|---|---:|---:|---|---|---|---|
| AIS ILIS (Applied Ion Systems) | <0,1 | 0,003 | ? | O'Reilly et al. 2021, Aerospace 8(1):22, tab. 1 (doi:10.3390/aerospace8010022) | "AIS ILIS 1 ILIS 4500 3 µ <0.1 Molten Salts Experimental" | ✅ (tekst O'Reilly'ego; sam O'Reilly = źródło wtórne, system laboratoryjny amatorski) |
| NanoFEEP (TU Dresden, UWE-4) | 1 | 0,008 | TS (z przetwornicą, grzałką, neutralizatorem) | Bock et al., IEPC-2017-391 | "assume … maximum power of 1 W … we are able to generate 8µN of thrust including all power conversion efficiencies, heating and neutralizer operation" | ✅ |
| S-iEPS (MIT, moduł 8 emiterów) | ≤1,5 | 0,074 | TS modułu (z PPU) | Krejci et al., IEPC-2015-149 | "8 thrusters … capable of delivering a thrust of 74μN … and a total power consumption of less than 1.5W"; "Maximum thrust measured was 74 ± 3.7μN at a total emission current of 1.175mA" | ✅ |
| TILE 2 (Accion Systems) | 4 (max) | 0,04 | TS (max) | Accion datasheet TILE 2 (XI 2020) | "Max Thrust (Axial) 0.04 mN … Max Power (at Max Thrust) 4 W" | ⚠️ (HTML nie ściągnął się do grepa) |
| ST7-DRS CMNT (Busek/JPL, LISA Pathfinder) | ~4,25 / głowicę | 0,03 (max) | TS / głowicę = 17 W ÷ 4 | Anderson et al. 2018, Phys. Rev. D 98, 102005 | "Thrust range from 5 to 30 μN per thruster"; "nominal power consumptions of each CMTA is ∼17 W" (klaster 4 głowic) | ⚠️ (subagent; per-głowica to estymata - elektronika wspólna) |
| pet-100-mk2 (UoSH) | ~14 | 0,22 | ? | O'Reilly et al. 2021, tab. 1 | "pet-100-mk2 Colloid >7500 220 µ ∼14 EMIM Experimental" | ✅ (tekst O'Reilly'ego; źródło wtórne) |
| TILE 3 (Accion Systems) | 20 (max) | 0,45 | TS (max) | Accion datasheet TILE 3 (satcatalog) | "Max Thrust (Axial) 0.45 mN … Max Power (at Max Thrust) 20 W" | ✅ (grep w HTML satcatalog) |
| IFM Nano (Enpulsion) | 40 (nominal, z neutralizatorem) | 0,35 | TS | Enpulsion datasheet ENP2018-001 F.1 | "NOMINAL THRUST 350 µN … POWER AT NOMINAL THRUST 40 W INCL. NEUTRALIZER … TOTAL SYSTEM POWER 8 – 40 W" | ✅ |

### GIT RF

| Silnik | P [W] | T [mN] | Moc | Źródło | Cytat | Weryf. |
|---|---:|---:|---|---|---|---|
| µNRIT-2.5 (Giessen/ESA/TASI) | <15 (RF) | 0,5 (nominal; zmierzone do 1 mN) | RF only | Di Cara et al., IEPC-2011-013 | "nominal thrusting range between 50 μN and 500 μN, an RF-power consumption of less than 15 W at maximum thrust level" | ✅ |
| NPT30-I2 (ThrustMe, jod) - nominal | 55 | 0,8 | TS | Rafalskyi et al. 2021, Nature 599:411 (doi:10.1038/s41586-021-04015-y) | "the NPT30-I2, with a nominal power and thrust of 55 W and 0.8 mN, respectively" | ✅ |
| NPT30-I2 - maksimum | <65 | ~1,3 | TS | j.w. | "the maximum thrust and specific impulse are about 1.3 mN and 2,500 s … for total powers … below 65 W" | ✅ |
| BIT-3 Gen-2 (Busek, jod) | 75 (max) | 1,1 | wejście PPU | Tsay et al., SSC22-X-04 (doi:10.26077/fcyd-r674) | "Each Gen-2 BIT-3 system is capable of 1.1 mN thrust, 2,150 sec specific impulse … at 75W maximum power input" | ✅ (abstrakt); ⚠️ (tab. 3: Level 1 = 55 W / 0,66 mN - nie zweryfikowałem tab.) |
| IRIT4 (CAS, jod, 4 cm) | 95,8 | 2,32 | TS silnika (RF+DC) | Yang et al. 2020, Plasma Sci. Technol. 22(9):094006 (doi:10.1088/2058-6272/ab891d) | "At the nominal RF load power of 35 W (corresponding total thruster power of 95.8 W), the thrust of 2.32 mN, the specific impulse Isp of 2361 s and the thrust-to-power ratio of 24.2 mN/kW" | ✅ (wiele zgodnych snippetów wydawcy) |
| RIT-10 (Astrium, Artemis) | 459 | 15 | TI | Goebel & Katz 2008, tab. 9-5 | "Thruster input power (W) 459 … Thrust (mN) 15" | ✅ |
| RIT-22 (EADS Astrium) | 4500 | 150 | wejście silnika (bez PSCU) | Meusemann, IEPC-2005-130 | "The standard RIT-22 is operated with a total input power of 4.5 kW and a thrust of 150mN, typically" | ✅ |

### Referencje (poza rodzinami)

| Obiekt | P [W] | T [mN] | Źródło |
|---|---:|---:|---|
| Silnik z niniejszej pracy (MEMS GIT, azot) | 0,851 | 0,001286 | własny pomiar: T = 1,286 µN @ U_a = 1000 V, I_a = 851 µA (rozdz. "Ciąg") |

---

## 2. Rozbieżności między źródłami (na co uważać)

- **ST-100**: artykuł SETS podaje 107 mN @ 1,5 kW, ale aktualna karta produktu SETS
  50–95 mN @ 800–1500 W. 107 mN jest śledzialne do artykułu, ale optymistyczne.
  Kandydat na konservative: 95 mN @ 1500 W.
- **NSTAR**: NASA 1999 = 2,3 kW / 92 mN; DESCANSO tab. 9-2 ma 2325 W (engine input) /
  92,7 mN oraz 2567 W (PPU input). Przyjęte zaokrąglone 2,3 kW / 92 mN.
- **NEXT**: 6,9 kW to "maximum power to the thruster"; wejście PPU ~7,22 kW przy 236 mN.
- **T6**: AIAA 2010-7114 i JPP 2012 mówią 143 mN @ 4,5 kW; dokumenty kwalifikacyjne
  BepiColombo podają 145 mN (maks., wejście systemowe ~5 kW). Do wykresu lepiej
  "145 mN @ 4,5 kW" albo "143 mN @ 4,5 kW" - konsekwentnie z jednego papieru.
- **PPS-1350-G**: nominal 88 mN (DESCANSO tab. 9-9) vs 90 mN "stabilized after 3500 h"
  (IEPC-2005-209). Bezpiecznie: 88 mN @ 1500 W z DESCANSO.
- **SPT-100**: DESCANSO 80 mN @ 1350 W (TI); IEPC-2011-041 (SPT-100B) 83 mN @ 1350 W (D);
  SETS blog 83 mN @ 1,5 kW. SPT-100M ~90,2 mN. Rozrzut wynika z definicji mocy i wersji.
- **SPT-50M**: IEPC-2017-38 tab. 3 = 14,8 mN @ 220 W (D), a starsze źródła ~20 mN @ 350 W
  (SPT-50 w DESCANSO 20 mN @ 350 W TI). Nie mieszać SPT-50 z SPT-50M.
- **RIT-10**: DESCANSO tab. 9-5 = 459 W TI / 15 mN (najczystsze); poziom systemowy
  Artemis ~560 W (eoPortal) albo 578 W DC (Protto et al., IEPC-91-144: "The thrust level
  generated by RITA is 15 mN at a DC power of 578 W") - różnica to straty PPU/neutralizatora.
- **ST7-DRS**: brak mocy per-głowica w źródle; 4,25 W = 17 W klastra ÷ 4 (elektronika
  wspólna). Przy 24,6 W klastra wychodzi ~6,15 W/głowicę. Traktować jako rząd wielkości.
- **S-iEPS**: 74 µN @ ≤1,5 W to MODUŁ 8 emiterów z PPU, nie pojedynczy emiter. Wartość
  "12,5 µN @ 0,15 W" krążąca w literaturze wtórnej nie występuje w papierze pierwotnym
  (to była m.in. przyczyna pierwotnego błędu w tabeli O'Reilly'ego: 0,15 W / 0,1 mN).
- **NanoFEEP**: 50–150 mW z Bock & Tajmar 2018 (Acta Astronautica) to MOC GRZAŁKI, nie
  całego systemu. Do wykresu używać 1 W (systemowo, IEPC-2017-391) na 8 µN.
- **µNRIT-2.5**: 15 W to sama moc RF (bez zasilania siatek/katody), a nominalny zakres
  ciągu 50–500 µN; zmierzono do 1 mN. Punkt "0,5 mN @ 15 W" jest więc konserwatywny.
- **BIT-3**: abstrakt SSC22-X-04: 1,1 mN @ 75 W (maks.); tab. 3: 0,66 mN @ 55 W (Level 1);
  starszy IEPC-2017: 0,66–1,24 mN przy 56–80 W; najnowszy datasheet: do 1,1 mN przy 56–75 W.
- **IRIT4**: 95,8 W to moc silnika (RF+DC), nie pełne wejście PPU.
- **IFM Nano**: 350 µN @ 40 W to nominal; zakres dynamiczny 10–400 µN przy 8–40 W.
- **µ10**: 350 W to "electrical power consumption" (mikrofale + zasilanie); Isp 3000 s.
- **AIS ILIS / pet-100-mk2**: tylko z tabeli O'Reilly'ego (źródło wtórne; systemy
  eksperymentalne/amatorskie). Przed użyciem znaleźć papiery pierwotne (UoSH pet-100
  = Univ. of Southampton; AIS = Applied Ion Systems, open-source).

---

## 3. Wpisy BibTeX (usunięte z `bibliography.bib` - do wklejenia z powrotem)

```bibtex
@techreport{sovey1999ion,
  title={A synopsis of ion propulsion development projects in the United States: {SERT I} to {Deep Space 1}},
  author={Sovey, James S. and Rawlin, Vincent K. and Patterson, Michael J.},
  institution={NASA},
  number={NASA/TM-1999-209439},
  year={1999},
  url={https://ntrs.nasa.gov/citations/19990116725}
}
@inproceedings{shastry2012next,
  title={NASA's evolutionary xenon thruster ({NEXT}) long-duration test as of 736 kg of propellant throughput},
  author={Shastry, Rohit and Herman, Daniel A. and Soulas, George C. and Patterson, Michael J.},
  booktitle={48th AIAA/ASME/SAE/ASEE Joint Propulsion Conference \& Exhibit},
  year={2012},
  url={https://ntrs.nasa.gov/citations/20130000079}
}
@inproceedings{snyder2018spt140,
  title={The effects of background pressure on {SPT-140} thruster performance at multiple power levels},
  author={Snyder, John S. and Lenguito, Giovanni and Frieman, Jason D. and Haag, Thomas W. and Mackey, Jonathan A.},
  booktitle={54th AIAA/SAE/ASEE Joint Propulsion Conference},
  year={2018},
  url={https://ntrs.nasa.gov/citations/20180005324}
}
@inproceedings{misuri2019ht100,
  title={{SITAEL} {HT100} thruster unit, full ground qualification},
  author={Misuri, Tommaso and others},
  booktitle={36th International Electric Propulsion Conference},
  number={IEPC-2019-655},
  year={2019},
  url={https://electricrocket.org/2019/655.pdf}
}
@inproceedings{saevets2017spt50m,
  title={Development of a long-life low-power {Hall} thruster},
  author={Saevets, P. and Semenenko, D.},
  booktitle={35th International Electric Propulsion Conference},
  number={IEPC-2017-38},
  year={2017},
  url={https://electricrocket.org/IEPC/IEPC_2017_38.pdf}
}
@online{busekBht200,
  title={{BHT-200} Hall Effect Thruster (datasheet)},
  author={{Busek Co. Inc.}},
  url={https://www.busek.com/s/BHT_200_v10.pdf}
}
@online{busekBht600,
  title={{BHT-600} Hall Effect Thruster},
  author={{Busek Co. Inc.}},
  url={https://www.busek.com/bht600}
}
@inproceedings{tsay2022bit3,
  title={Twin ion engine demonstration for small spacecraft applications},
  author={Tsay, Michael and Terhaar, Riley and Emmi, Kyle and Barcroft, Carl},
  booktitle={36th Annual Small Satellite Conference},
  number={SSC22-X-04},
  year={2022},
  doi={10.26077/fcyd-r674}
}
@inproceedings{meusemann2005rit22,
  title={Electric propulsion in {Germany}: current program and prospectives},
  author={Meusemann, Hans},
  booktitle={29th International Electric Propulsion Conference},
  number={IEPC-2005-130},
  year={2005},
  url={https://electricrocket.org/IEPC/130.pdf}
}
@article{yang2020irit4,
  title={Performance of a 4 cm iodine-fueled radio frequency ion thruster},
  author={Yang, Jinghua and others},
  journal={Plasma Science and Technology},
  volume={22},
  number={9},
  pages={094006},
  year={2020},
  doi={10.1088/2058-6272/ab891d}
}
@online{accionTile2,
  title={{TILE} 2 electrospray thruster module (datasheet)},
  author={{Accion Systems Inc.}},
  url={https://catalog.orbitaltransports.com/content/brands/accion/Accion%20Systems%20TILE%202%20Datasheet_%20Nov%202020.pdf}
}
@online{accionTile3,
  title={{TILE} 3 electrospray thruster module (datasheet)},
  author={{Accion Systems Inc.}},
  url={https://www.satcatalog.com/component/tile-3/}
}
@online{enpulsionIfmNano,
  title={{IFM} Nano thruster (datasheet ENP2018-001)},
  author={{Enpulsion GmbH}},
  url={https://satcatalog.s3.amazonaws.com/components/954/SatCatalog_-_Enpulsion_-_IFM_Nano_Thruster_-_Datasheet.pdf}
}
@inproceedings{dicara2011munrit,
  title={Performance verification of the µ{NRIT}-2.5 thruster on the {Nanobalance} facility},
  author={Di Cara, D. and Massotti, L. and Cesare, S. and Musso, F. and Castorina, G. and Feili, D. and Lotz, B.},
  booktitle={32nd International Electric Propulsion Conference},
  number={IEPC-2011-013},
  year={2011},
  url={https://electricrocket.org/IEPC/IEPC-2011-013.pdf}
}
@inproceedings{kuninaka2007hayabusa,
  title={Re-ignition of microwave discharge ion engines on {Hayabusa} for homeward journey},
  author={Kuninaka, Hitoshi and Nishiyama, Kazutaka and Shimizu, Yukio and Yamada, Tetsuya and Funaki, Ikko and Hosoda, Satoshi and Koizumi, Hiroyuki},
  booktitle={30th International Electric Propulsion Conference},
  number={IEPC-2007-9},
  year={2007},
  url={http://electricrocket.org/IEPC/IEPC-2007-009.pdf}
}
@inproceedings{snyder2010t6,
  title={Performance evaluation of the {T6} ion engine},
  author={Snyder, J. Steven and Goebel, Dan M. and Hofer, Richard R. and Polk, James E. and Wallace, Neil C. and Simpson, Huw},
  booktitle={46th AIAA/ASME/SAE/ASEE Joint Propulsion Conference \& Exhibit},
  number={AIAA 2010-7114},
  year={2010},
  url={http://richard.hofer.com/pdf/aiaa-2010-7114.pdf}
}
@article{snyder2012t6jpp,
  title={Performance evaluation of the {T6} ion engine},
  author={Snyder, J. Steven and Goebel, Dan M. and Hofer, Richard R. and Polk, James E. and Wallace, Neil C. and Simpson, Huw},
  journal={Journal of Propulsion and Power},
  volume={28},
  number={2},
  pages={371--379},
  year={2012},
  doi={10.2514/1.B34173}
}
@article{st7drslisapathfinder,
  title={Experimental results from the {ST7} mission on {LISA Pathfinder}},
  author={{ST7-DRS team}},
  journal={Physical Review D},
  volume={98},
  pages={102005},
  year={2018},
  doi={10.1103/PhysRevD.98.102005}
}
@inproceedings{protto1991artemis,
  title={System and programmatic aspects of the ion propulsion package onboard the {Artemis} satellite},
  author={Protto, M. and Silvi, M. and Greco, S. and Kellermeier, H.},
  booktitle={International Electric Propulsion Conference},
  number={IEPC-91-144},
  year={1991},
  url={http://electricrocket.org/IEPC/IEPC1991-144.pdf}
}
@inproceedings{mitrofanova2011spt100b,
  title={New generation of {SPT-100}},
  author={Mitrofanova, Yu. and Gnizdor, R. and Murashko, V. and Koryakin, A. and Nesterenko, A.},
  booktitle={32nd International Electric Propulsion Conference},
  number={IEPC-2011-041},
  year={2011},
  url={https://electricrocket.org/IEPC/IEPC-2011-041.pdf}
}
@inproceedings{marchandise2005pps1350,
  title={The {PPS\textregistered1350} qualification demonstration: 7500 h on ground, about 5000 h in flight},
  author={Marchandise, A. and Cornu, F. and Saccoccia, G.},
  booktitle={29th International Electric Propulsion Conference},
  number={IEPC-2005-209},
  year={2005},
  url={https://electricrocket.org/IEPC/209.pdf}
}
```

Nadal w `bibliography.bib` (używane przez wykres): `goebel2008fundamentals`,
`rafalskyi2021iodine`, `bock2017nanofeep`, `krejci2015siceps` (używany też w tekście
przeglądu), `hallThrusterSt100` (o ile gdzieś nie cytowany - po redukcji niewykorzystany).

---

## 4. Dodatkowe papiery/dane napotkane w trakcie (bez par P×T, przydatne przy rozbudowie)

- **Goebel & Katz 2008, rozdz. 9** ("Flight Ion and Hall Thrusters", DESCANSO, darmowy
  PDF: descanso.jpl.nasa.gov/SciTechBook/series1/Goebel_09_Chap9_Flight.pdf) - najwięcej
  spójnych tabel TI×T w jednym miejscu: 13-cm XIPS, 25-cm XIPS, NSTAR, T5, 12-cm Kaufman,
  RIT-10, RIT-15, SPT-50/70/100/140, PPS-1350. 2. wyd. (2024) też darmowe:
  descanso.jpl.nasa.gov/SciTechBook/series4/Electric_Propulsion_2nd_edition.pdf
- **Baig, Smith & Crisp 2026**, "Electric Propulsion Database Development and Integrated
  Modelling Analysis", arXiv:2611.13121 - baza 390 silników (P, T, Isp, TRL); skalowania
  T = a·P^b: Hall b = 0,991 (n = 203, R² = 0,993), gridded-ion b = 1,199 (n = 63,
  R² = 0,945). Idealne źródło osi trendu (linii skalowania) dla wykresu.
- **Dannenmayer & Mazouffre 2009** - skalowanie 33 jednopoziomowych silników Halla
  10 W–50 kW (fundament dla pasma Halla).
- **Marianacci & Mazouffre 2024** - 54 SPT-y, 3323 punkty robocze, 50 W–70 kW.
- **IEPC-2003-031** ("Forty years of Giessen EP-activities") - historia RIT: RIT-10
  15 mN, RIT-15 50 mN, RIT-35 250 mN; µN-RIT 50–500 µN.
- **Holste et al. 2020** (Rev. Sci. Instrum. 91, 061101, `holste2020ion` w bib) -
  tab. I: misje z ciągami; tab. II: zakresy parametrów rodzin (nie pary P×T).
- **NASA SOA 2026, tab. 4-1** (`nasaSoa2026` w bib) - zakresy ciągów/Isp rodzin dla
  smallsatów; dobry "pas" do nakreślenia elipsami jak w oryginalnym screenshocie.
- **Goebel & Katz tab. 9-7**: 12-cm Kaufman (UK-10): 541–611 W, 20,9–23,2 mN - darmowy
  dodatkowy punkt GIT DC w środku pasma.

## 5. Jak rozbudować wykres, gdyby było trzeba

1. Dodać punkty z sekcji 1 (biblioteka bibtex w sekcji 3 gotowa).
2. Rozważyć linie skalowania T = a·P^b z arXiv:2611.13121 zamiast/aż obok punktów.
3. Ewentualnie elipsy (jak w screenshocie) zamiast punktów: zakresy z NASA SOA 2026
   tab. 4-1 + Goebel tab. 9-8 - ale wtedy w podpisie wprost, że to zakresy technologiczne,
   nie pomiary.
4. Uwaga na spójność definicji mocy: w obrębie jednej rodziny trzymać się jednego źródła
   (najlepiej DESCANSO - tam wszystko ma "Thruster input power").
