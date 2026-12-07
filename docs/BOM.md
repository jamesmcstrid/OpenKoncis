# Inköpslista

Allt som behövs för att bygga en OpenKoncis. Delarna är valda för att vara billiga och gå att få tag på var som helst.

Räkna med **ungefär 800–1 200 kr** om du har en 3D-skrivare och köper allt nytt. Mycket säljs i förpackningar som räcker till flera byggen.

**Om priserna:** kolumnen "Pris" visar vad delen kostade i december 2026. "Butik" betyder att priset är hämtat från butikens webbsida. "Uppskattat" betyder att vi inte har kunnat kontrollera priset och att det kan skilja en del.

## Odlingsdel

| Del | Vad du ska leta efter | Antal | Pris | Källa |
|---|---|---|---|---|
| **IKEA KONCIS ugnsform** | Rostfritt stål, 26 × 20 cm, 5,5 cm hög. Artikelnummer 500.558.63. Blir vattentank: ljustät och livsmedelsgodkänd. | 1 | 79 kr | Butik (IKEA) |
| **Gardinskena i aluminium, IKEA** | Vit skena med ett spår, minst 110 cm lång. Tvärsnittet ska vara cirka 22 × 15 mm. Kapas till två stolpar på 40 cm och en lampskena på 26 cm. Vi tror att det är VIDGA gardinskena med ett spår, 140 cm (artikelnummer 204.929.16), men det är inte bekräftat. | 1 | cirka 150 kr | Uppskattat. Skenan kostar 155 NOK i Norge och 12,99 euro i Tyskland. Det svenska priset är inte kontrollerat. |
| **Veksnöre** | Flätat snöre i **polyester eller nylon**, 3–6 mm. Inte bomull (möglar) och inte polypropen (suger inte vatten). | 2 m | 40 kr för 20 m | Butik (Biltema, flätat polyestersnöre Ø 3 mm). Sugförmågan hos just det snöret är inte provad. |
| **Odlingssubstrat** | Kokosfiber, gärna blandad med perlit. Lecakulor går också. | 1–2 liter | 30–60 kr | Uppskattat |
| **Näring** | Flytande näring för hydrokultur. Vanlig krukväxtnäring saknar ofta ämnen som jorden annars bidrar med. | 1 flaska | 50–90 kr | Uppskattat |
| Fiberduk, tunn | En liten bit. Kläs i insatserna så att substratet inte rinner ut genom slitsarna. Färdiga odlingspluggar är ett alternativ. | En bit | 20–40 kr | Uppskattat |

## Elektronik

| Del | Vad du ska leta efter | Antal | Pris | Källa |
|---|---|---|---|---|
| **ESP32 NodeMCU WROOM-32** | Utvecklingskort med USB-C, CH340-chip och **fastlödda stift**. 30 eller 38 stift spelar ingen roll. Heter ofta "ESP32 DevKit V1" eller "NodeMCU-32S". | 1 | 50–120 kr | Uppskattat |
| **MOSFET-modul D4184** | Liten modul (34 × 17 mm) med två transistorer och texten "D4184". Säljs som "15A 400W MOS FET trigger switch". LR7843 med optokopplare fungerar vid 12 och 24 V, men inte vid 5 V. | 1 | 10–25 kr | Uppskattat. Cirka 1,20 USD hos ProtoSupplies. |
| **LED-remsa för odling, 12 eller 24 V** | Se [Välja LED-remsa](#välja-led-remsa) nedan. Kapas till två bitar på 25 cm. | Minst 50 cm | 100–250 kr | Uppskattat |
| **Flottörbrytare, vertikal** | I plast (PP), M10-gänga, högst 52 mm lång under gängan. Typ ZP4510 eller liknande. | 1 | 55 kr | Butik (Electrokit) |
| **Nätaggregat** | Likström med **samma spänning som LED-remsan**: 12 V och minst 2 A, eller 24 V och minst 1 A. CE-märkt, med rund DC-kontakt 5,5 × 2,1 mm. Kallas också nätadapter. | 1 | 100–200 kr | Uppskattat |
| **Spänningsomvandlare till 5 V** | Liten modul som gör om lampans spänning till 5 V åt ESP32-kortet, minst 1 A ut. Kallas "step-down" eller "buck converter". Välj en som tål minst 28 V in, till exempel MP1584 (22 × 17 mm). Då fungerar den med både 12 och 24 V. Mini360 tål högst 23 V och fungerar bara med 12 V. | 1 | 15–40 kr | Uppskattat |
| **DC-kontakt med skruvplint** | Hona, 5,5 × 2,1 mm. Då behöver du inte klippa i nätaggregatets sladd. | 1 | 10–25 kr | Uppskattat |
| **Lampkabel** | Tunn tvåledare, 2 × 0,5 mm², till exempel högtalarkabel. Går från LED-remsorna ner till boxen. | 1 m | 20–40 kr | Uppskattat |
| **Wago 221-413** | Skarvklämma med spak, 3 poler. Delar upp matningen till lampan och spänningsomvandlaren. | 2 | 9,50 kr/st | Butik (Electrokit) |
| **Wago 221-412** | Skarvklämma med spak, 2 poler. För flottörens ledare. | 2 | cirka 8 kr/st | Uppskattat |
| **Dupont-kablar, hona–hona** | 10–20 cm. Sätts direkt på ESP32-kortets stift. | 5 | 30 kr för 40 st | Uppskattat |
| **Kopplingstråd** | Minst 0,5 mm², röd och svart. Går mellan DC-kontakten, Wago-klämmorna, MOSFET-modulen och spänningsomvandlaren. | 2 × 50 cm | 20–40 kr | Uppskattat |
| USB-C-kabel med dataledare | För att flasha ESP32 första gången. Många har en hemma. | 1 | – | – |

## Mekanik och utskrift

| Del | Vad du ska leta efter | Antal | Pris | Källa |
|---|---|---|---|---|
| **PETG-filament** | 1,75 mm, mörk eller ogenomskinlig färg till lock och insatser. PETG tål fukt och värme bättre än PLA. Lampans delar ska vara i PETG, eftersom lampskenan blir varm. | Cirka 820 g, eller 1 kg om du skriver ut både tråg och runda krukor | 240–390 kr/kg | Butik (Clas Ohlson m.fl.) |
| **Skruv M4 × 20** | Cylinderhuvud med insex, gärna rostfri. Låsskruvar till lampans glidfästen. | 2 | 25 kr för 25 st | Butik (Biltema) |
| **Mutter M4** | Vanlig sexkantsmutter. Ligger i glidfästena. | 2 | cirka 20 kr/påse | Uppskattat |
| **Buntband** | 2,5–3,6 mm breda, **cirka 200 mm långa**. Kortare räcker inte runt stolpen. | cirka 6 | 30–50 kr för 100 st | Uppskattat |
| Dubbelhäftande tejp | Skumtejp. Håller fast korten i boxen. | En bit | – | – |
| Eltejp | Läggs över lödningarna på LED-remsorna, så att de inte nuddar lampskenan. | En bit | – | – |
| Halkskydd, självhäftande | Tunna. Sätts under stolpfötternas tungor. Inget krav. | 8 | cirka 20 kr | Uppskattat |

Antalen gäller för delarna som de är ritade, se [`cad/README.md`](../cad/README.md). Där står också vikt och utskriftstid för varje del.

## Verktyg

- 3D-skrivare med en byggyta på minst 220 × 220 mm
- Skjutmått, eller en bra linjal, för att mäta formen
- Lödkolv och lödtenn (ett tiotal lödpunkter på LED-remsorna, spänningsomvandlaren och MOSFET-modulen, se [kopplingsschemat](WIRING.md))
- Avbitare eller skaltång
- Liten spårmejsel och insexnyckel på 3 mm (för M4-skruvarna)
- Bågfil (järnsåg) och en fil för gardinskenan
- Multimeter. Den behövs för att kontrollera spänningsomvandlaren innan ESP32-kortet kopplas in.

## Välja LED-remsa

Lampan är två bitar LED-remsa som klistras på lampskenans undersida. Aluminiumskenan kyler remsorna, och det utskrivna skalet döljer dem. Remsor skiljer mycket mellan säljare. Köp en som uppfyller det här:

| Krav | Varför |
|---|---|
| **12 eller 24 V likström** | Båda går lika bra. Nätaggregatet ska ha samma spänning som remsan. Remsor på 12 V går att klippa i kortare steg. Se [kopplingsschemat](WIRING.md#12-v-24-v-eller-5-v). |
| **En kanal: två kopparplattor i varje klippställe** | En MOSFET-modul dimrar en kanal. Remsor där rött, blått och vitt styrs var för sig har tre eller fler plattor. |
| **Högst 10 mm bred** | Två remsor ska ligga bredvid varandra på skenans undersida, som är 22 mm bred. |
| **Går att klippa i bitar på 20–25 cm** | Lampskenan är 26 cm lång. Klippställena är märkta på remsan. |
| **Utan silikonhölje (IP20), med självhäftande baksida** | Remsan ska ligga direkt mot aluminiumet för att kylas. Ett tjockt silikonhölje håller kvar värmen. |
| **Fullspektrum eller vitt ljus på 3500–4000 K** | Vitt ljus är behagligt i köket och fungerar bra för örter. Undvik rosa/lila remsor om den ska stå framme. |
| **Högst 12 W sammanlagt** | Det motsvarar högst 24 W per meter när du använder två bitar på 25 cm. Mer än så blir lampskenan för varm under skalet. Gränsen är beräknad, inte uppmätt. |

**Det här kan du söka på.** Remsor som är gjorda för odling och ändå ger vitt ljus säljs oftast som "full spectrum" med högt färgåtergivningsindex (CRI eller Ra):

- `full spectrum LED strip CRI 95 4000K 24V 10mm`
- `SunLike LED strip 24V` (SunLike är en typ av lysdiod med ljus som liknar solens)
- `high CRI LED strip 2835 120 LED/m 12V`
- På svenska: `LED-list CRI 95 4000K` eller `LED-strip fullspektrum`

Söker du på "grow LED strip" eller "växtbelysning LED-list" får du mest remsor med rött och blått ljus. De fungerar, men ljuset blir rosa. Färdiga växtlister med stickpropp eller timer passar sällan. Kontrollera spänningen: det finns sådana som går på 230 V.

Säljs remsan med en dimmer eller ett nätaggregat som du inte behöver: dimmern används inte. Nätaggregatet går att använda om det ger rätt spänning och tillräckligt med ström.

När du har remsan: mät bredden och fyll i `strip_w` i CAD-filerna om den inte är 10 mm, se [`cad/README.md`](../cad/README.md).

## Bra att veta innan du beställer

- **ESP32 utan fastlödda stift** är billigare men kräver att du löder 30 stift. Köp med stift.
- **Flottörbrytare finns i många längder.** Tanken är bara drygt 5 cm djup. Flottörhållaren är ritad för en brytare som är 52 mm lång under gängan. Är din längre får du höja hållaren i CAD-filerna.
- **Stolparna är ritade för en gardinskena från IKEA** med tvärsnittet 22,2 × 14,9 mm. Mät din skena innan du skriver ut stolpfötterna, se [`cad/README.md`](../cad/README.md#mät-din-stolpe). Skenans beslag, ändstopp och skarvbitar används inte.
- **Rundstav i trä går också.** Furu, Ø 21 eller 15 mm, kostar 25–40 kr per meter i byggvaruhus. Sätt `post_type = "dowel"` i CAD-filerna. Då behöver du såg och sandpapper i stället för bågfil.
- **Gardinskenan räcker till allt.** Två stolpar på 40 cm och en lampskena på 26 cm blir 106 cm. En skena på 140 cm ger en bit över att öva sågningen på.
- **Remsor på 24 V** går lika bra, men då ska nätaggregatet ge 24 V och spänningsomvandlaren tåla 24 V in. Mini360 gör inte det. Se [kopplingsschemat](WIRING.md#24-v).
- **Remsor på 5 V** är det enklaste och svagaste alternativet. Då räcker en USB-laddare på minst 2 A, och spänningsomvandlaren, nätaggregatet och DC-kontakten utgår. Se [kopplingsschemat](WIRING.md#5-v).
- **Snöre till vekar:** tvätta nytt snöre med diskmedel och skölj väl innan du använder det. Tillverkningen lämnar ofta en hinna som stöter bort vatten.
