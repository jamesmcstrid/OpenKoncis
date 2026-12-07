# OpenKoncis – utskrivna delar

**Status: v0.1. Delarna är ritade efter en riktig IKEA KONCIS, mätt den 7 december 2026. Provbitarna är utskrivna och provade mot formen och skenan, men de stora delarna är inte utskrivna än.** Höjden och kantens tjocklek är mätta med skjutmått. Övriga mått på formen är avlästa från foton med tumstock och bekräftade av formens ägare. Stolparna är en gardinskena i aluminium från IKEA, mätt med skjutmått samma dag. Skriv ut provbiten innan du skriver ut de stora delarna.

![Sammanställning](img/assembly.png)

Formen är IKEA KONCIS ugnsform 26 x 20 cm (artikel 500.558.63). Så här ser den ut i verkligheten:

- **Kanten** är en platt fläns, cirka 7 mm bred, med en ombockad ytterkant som är 2,5 mm tjock.
- **Handtagen** på kortsidorna är trådbyglar. Varje bygel sitter i en gångjärnshylsa som är fäst på väggen, cirka 10 mm under kanten. Nedfällt hänger handtaget rakt ner innanför kantens ytterkant.

Delarna är ritade för det:

- Locket vilar på flänsen och styrs av en kant som går ner i öppningen.
- Locket har en sarg som hänger ner runt formen och döljer den. Sargen går utanför stolpfötterna och slutar 2 mm över bänkskivan. Stolpfotens rör sticker ut genom ett urtag i varje kortsida.
- Krukorna har en kant som sticker upp 20 mm över locket.
- Stolpfötterna står mitt på kortsidorna, tätt utanför kanten. Greppet stöder mot kantens utsida, och en läpp går in under ombockningen, ovanför gångjärnshylsan.
- Stolparna är två bitar av en gardinskena i aluminium. Skenan står i ett rektangulärt hål i stolpfoten, med de släta sidorna framåt och bakåt. Lampkabeln ligger i skenans kanal.

![Genomskärning](img/assembly_section.png)

Genomskärningen visar formen med 30 mm vatten, krukorna, flottörbrytaren och de nedfällda handtagen innanför stolpfötterna. Snittet går mitt genom stolparna, där sargen har sina urtag. Sargens bortre långsida syns som en grå yta bakom handtagen.

## Delar

Alla delar skrivs ut i PETG utan stöd. Vikt och tid är grova uppskattningar för 0,4 mm munstycke och 0,2 mm lager.

| Fil | Del | Antal | Läge vid utskrift | STL | Ungefär |
|---|---|---|---|---|---|
| `fit_test.scad` | Provbit (fyra små bitar) | 1 | som i filen, platt | `fit_test.stl` | 9 g, 35 min |
| `fit_test.scad` | Bara stolpringen ur provbiten | 1 | platt | `fit_post_ring.stl` | 1 g, 5 min |
| `fit_test.scad` | Bara kantmallen ur provbiten | 1 | platt, med brätte | `fit_rim_gauge.stl` | 3 g, 15 min |
| `post_mount.scad` | Stolpfot | 2 | tungan mot skrivbordet | `post_mount.stl` | 75 g, 5 h styck |
| `lamp_bracket.scad` | Lampfäste med bländskydd | 2 | bländskyddets översida mot skrivbordet | `lamp_bracket.stl` | 38 g, 2,5 h styck |
| `lid.scad` | Lock med sarg, vänster halva | 1 | översidan mot skrivbordet | `lid_left.stl` | 145 g, 9 h |
| `lid.scad` | Lock med sarg, höger halva | 1 | översidan mot skrivbordet | `lid_right.stl` | 143 g, 9 h |
| `lid.scad` | Påfyllningspropp | 1 | botten mot skrivbordet | `fill_plug.stl` | 4 g, 20 min |
| `lid.scad` | Flottörhållare | 1 | den breda kragen mot skrivbordet | `float_cup.stl` | 4 g, 20 min |
| `net_pot.scad` | Nätkruka med kant | 6 | botten mot skrivbordet | `net_pot.stl` | 19 g, 1,5 h styck |
| `electronics_box.scad` | Elektronikbox, låda | 1 | botten mot skrivbordet | `electronics_box.stl` | 34 g, 2 h |
| `electronics_box.scad` | Elektronikbox, lock | 1 | utsidan mot skrivbordet | `electronics_box_lid.stl` | 12 g, 45 min |
| `cable_clip.scad` | Kabelklämma (valfri) | 3–4 | liggande | `cable_clip.stl` | 1 g, 5 min styck |
| `assembly.scad` | Sammanställning | – | skrivs inte ut | – | – |
| `config.scad` | Alla mått | – | skrivs inte ut | – | – |

Totalt går det åt ungefär 700 g PETG. Största delen är en lockhalva med sarg, 159 x 206 mm och 58 mm hög. Den får plats på ett skrivbord på 220 x 220 mm med 7 mm marginal på bredden. Har du en mindre skrivare: sätt `lid_skirt = false` i `config.scad`. Då blir lockhalvorna platta skivor på 133 x 193 mm, och formen syns.

STL-filerna i `stl/` är exporterade med standardvärdena, alltså med måtten i tabellen nedan. Ändrar du ett mått: exportera nya filer.

## Mät din form

Tabellen visar måtten som delarna är ritade efter. Kolumnen "Källa" säger hur säkert måttet är. Bygger du själv: kontrollera gärna måtten mot din form och fyll i kolumnen "Ditt mått". Alla mått i millimeter.

| Nr | Vad | Hur du mäter | Parameter | Värde | Källa | Ditt mått |
|---|---|---|---|---|---|---|
| 1 | Längd över kanten | Ytterkant till ytterkant, mitt på kortsidorna. Handtagen räknas inte | `pan_body_l` | 260 | Tumstock, bekräftat | |
| 2 | Bredd över kanten | Samma sak på andra hållet | `pan_body_w` | 199 | Tumstock, bekräftat | |
| 3 | Höjd | Ställ formen på bordet, mät från bordet till kantens översida. Formen står på bottnens ytterkant | `pan_height` | 53,7 | Skjutmått | |
| 4 | Öppningens längd | Innermått upptill, där väggen börjar gå ner | `pan_opening_l` | 246 | Tumstock, bekräftat | |
| 5 | Öppningens bredd | Innermått upptill, där väggen börjar gå ner | `pan_opening_w` | 185 | Tumstock, bekräftat | |
| 6 | Öppningens hörnradie | Prova med lockhörnet i provbiten | `pan_opening_r` | 25 | Uppskattat, provat med lockhörnet | |
| 7 | Kantens tjocklek | Skjutmått över den ombockade ytterkanten, uppifrån och ner | `rim_bead_d` | 2,5 | Skjutmått | |
| 8 | Väggens lutning | Mät bottnens längd utvändigt. Lutningen är (öppningens längd − bottnens längd) / 2 | `pan_wall_inset` | 10 | Uppskattat | |
| 9 | Fri bredd mellan handtagets ben | Innermått mellan bygelns två ben | `handle_loop_w` | 83 | Foto | |
| 10 | Handtagstrådens diameter | Skjutmått på tråden | `handle_wire_d` | 4,5 | Foto | |
| 11 | Gångjärnets höjd | Från kantens översida ner till mitten av gångjärnshylsan. Det ska vara 7 mm luft mellan kantens undersida och hylsan | `handle_bracket_drop` | 13,25 | Tumstock, bekräftat | |
| 12 | Gångjärnshylsans diameter | Skjutmått över hylsan | `handle_sleeve_d` | 7,5 | Foto | |
| 13 | Gångjärnshylsans läge | Titta rakt uppifrån på den upp och nervända formen. Hur långt innanför kantens ytterkant ligger hylsans utsida? | `handle_sleeve_inset` | 3,5 | Foto, minst | |
| 14 | Handtagsbygelns höjd | Från gångjärnets mitt till greppets mitt | `handle_loop_h` | 31 | Foto | |
| 15 | Plåtens tjocklek | Skjutmått på väggen | `pan_sheet_t` | 0,7 | Uppskattat | |
| 16 | Den präglade rutan i botten | Lägg en linjal över bottnens insida och mät hur mycket rutan i mitten är upphöjd | `pan_bottom_emboss` | 1,5 | Uppskattat | |

Mått 6, 8, 15 och 16 är fortfarande uppskattningar. Mått 9, 10 och 14 används bara i sammanställningen. Övriga mått styr delarnas form.

## Mät din stolpe

Stolparna är ritade för en gardinskena i aluminium från IKEA. Skenan är en H-profil: två släta sidor, ett liv emellan och en öppen kanal på var sida om livet. Den ena kanalen är djupare än den andra. Alla mått i millimeter.

| Vad | Hur du mäter | Parameter | Värde | Källa |
|---|---|---|---|---|
| Långa yttermåttet | Skjutmåttets yttre käftar över de två öppna sidorna, från läpp till läpp | `rail_long` | 22,2 | Skjutmått |
| **Korta yttermåttet** | **Skjutmåttets yttre käftar över de två släta sidorna** | `rail_short` | 15,3 | **Inte mätt med skjutmått.** Beräknat: innermåttet 12,5 plus två gånger godset 1,4. Ett foto av skenans ändyta ger också 15,3 |
| Innermått mellan de släta sidorna | Inre käftarna i en kanal | – | 12,45–12,6 | Skjutmått |
| Djupa kanalen: djup och öppning | Djupmåttet från läppens insida till livet, inre käftarna mellan läpparna | `rail_cavity_deep`, `rail_slot_deep` | 11,0 och 7,6 | Skjutmått |
| Grunda kanalen: djup och öppning | Samma sak på andra sidan | –, `rail_slot_shallow` | 7,0 och 9,0 | Skjutmått |
| Godstjocklek | Räknas ut: (22,2 − 11,0 − 7,0) / 3 | `rail_wall` | 1,4 | Beräknat |

Bara de två yttermåtten styr delarnas form. De andra används för att rita skenan i sammanställningen. Det korta yttermåttet är det enda som inte är mätt direkt, och hålen i stolpfoten, lampfästet och kabelklämman beror på det. **Mät det, eller skriv ut stolpringen och prova, innan du skriver ut stolpfötterna.**

Vilken skena det är har vi inte bekräftat. Måtten stämmer med vad IKEA säljer som VIDGA gardinskena med ett spår, 140 cm. Andra skenor och fyrkantsrör fungerar också: fyll i yttermåtten i `rail_long` och `rail_short`.

Vill du hellre ha en rundstav i trä: sätt `post_type = "dowel"` och fyll i stavens diameter i `dowel_d` (21 eller 15 mm finns i svenska byggvaruhus).

## Mät det du köper

| Vad | Parameter | Standard |
|---|---|---|
| LED-listens längd, bredd och tjocklek | `lamp_length`, `lamp_width`, `lamp_thickness` | 220, 22, 8 |
| Flottörbrytarens längd nedanför monteringsytan | `float_len_below` | 52 |
| Flottörens största diameter | `float_body_d` | 24 |
| Köpta nätkrukors diameter strax under kragen | `pot_hole_d` | 52 |

## Provpassning

Skriv ut `fit_test.stl` först. Hela plattan tar ungefär 35 minuter. Vill du bara prova det mest osäkra, skriv ut `fit_rim_gauge.stl`. Den tar ungefär 15 minuter. Kantmallen är smal och släpper lätt från skrivbordet, så använd ett brätte (brim) på 5 mm. Kantmallen, lockhörnet och krukringen är likadana för gardinskena och rundstav. Har du redan skrivit ut provbiten för rundstav behöver du bara skriva ut `fit_post_ring.stl`.

![Provbit](img/fit_test.png)

1. **Kantmall** (den L-formade skivan). Det är stolpfotens profil. Fäll ner handtaget, lyft formens kortände några millimeter och skjut in mallen mitt på kortsidan, med den långa tungan under formen. Mallen står rätt när tungan ligger på bänken och pelaren sticker upp 8 mm över formens kant. Kontrollera:
   - Läppen ska gå in under kantens ombockning och mallens framsida ska ligga mot kantens utsida, med formen stående på tungan och mallen stående på bordet. Glappar det i höjdled eller går läppen inte in: ändra `pan_height` eller `rim_bead_d`.
   - Läppen ska gå fri ovanför handtagets gångjärnshylsa, med ett par millimeter luft. Tar den i: öka `handle_bracket_drop` till det verkliga måttet, eller minska `hook_lip_t`.
   - Det nedfällda handtaget ska hänga fritt innanför mallens pelare. Tar det i pelaren: öka `handle_clearance`.
   - Läppen får inte ta i formens vägg. Gör den det: minska `hook_reach`.
2. **Stolpring** (den lilla rektangulära ringen). Trä den på skenan. Den ska gå på för hand och bara glappa ett par tiondelar. Går den inte på, eller glappar den tydligt: mät skenans två yttermått och fyll i dem i `rail_long` och `rail_short`. Stämmer måtten men ringen är ändå för trång eller för lös: ändra `rail_clearance`. Ritat värde är 0,3 mm, med 0,5 mm satt ringen för löst. Sitter skenan lite löst vid monteringen räcker ett varv tejp runt den. Ringen finns också som egen fil, `fit_post_ring.stl`. Den tar fem minuter.
3. **Lockhörn** (den böjda biten). Lägg den i ett av formens hörn med kanten nedåt. Skivan ska vila på flänsen och styrkanten ska gå ner i öppningen med ungefär 3 mm luft mot väggen hela vägen runt hörnet. Fel radie: ändra `pan_opening_r`. Mät också öppningen (mått 4 och 5), hörnbiten visar inte om längd och bredd stämmer.
4. **Krukring** (den stora ringen). Vänd den så att den fasade kanten kommer uppåt och prova en köpt nätkruka i den. Krukan ska hänga i sin krage. Passar den inte: ändra `pot_hole_d`.

Ändra värdena i `config.scad`, skriv ut provbiten igen om du ändrat mycket, och exportera sedan de stora delarna.

## Utskriftsinställningar

- Material: PETG. Locket och krukorna är nära vatten och lampvärme, PLA rekommenderas inte.
- Munstycke 0,4 mm, lagerhöjd 0,2 mm.
- 3 perimetrar, 4 topp- och 4 bottenlager, 20 % fyllnad. Stolpfötterna gärna 4 perimetrar.
- Inget stödmaterial på någon del. Alla överhäng är högst 45 grader och broarna är korta.
- Skrivbord: minst 220 x 220 mm. Lockhalvorna med sarg är 159 x 206 mm. Utan sarg (`lid_skirt = false`) räcker 200 x 200 mm.
- Lockhalvorna är stora och platta mot skrivbordet. Använd gärna brätte (brim) om hörnen lyfter.
- Mörk eller ogenomskinlig PETG till locket, proppen, flottörhållaren och krukorna. Ljus i vattnet ger alger.
- Använd gärna 0,1 till 0,2 mm kompensation för "elefantfot" i slicern.

Passningar:

| Om | Ändra |
|---|---|
| Delar som ska gå i varandra är för trånga (propp, flottörhållare, lockhalvornas skarv) | öka `fit_clearance` från 0,3 till 0,4 |
| De är för lösa | minska `fit_clearance` till 0,2 |
| Skenan går inte i foten eller klämringen | mät skenan och rätta `rail_long` och `rail_short`, eller öka `rail_clearance` |
| Skenan glappar i foten | minska `rail_clearance`, eller linda ett varv tejp runt skenan |
| Elektronikboxens lock sitter löst | öka `box_lid_grip`, eller sätt en tejpbit på klämlisten |
| Köpta nätkrukor passar inte | ändra `pot_hole_d` |

## Öppna och anpassa

1. Installera OpenSCAD från https://openscad.org. Inga bibliotek behövs.
2. Öppna `openscad/config.scad`. Där står alla mått, grupperade och förklarade på svenska. Ändra värdet i texten och spara.
3. Öppna delfilen, till exempel `post_mount.scad`. Den läser måtten från `config.scad` och ritar delen i utskriftsläge. Tryck F5 för förhandsvisning.

Bra att veta om Customizer (panelen "Anpassare"): OpenSCAD visar bara parametrar från den fil som är öppen. Öppnar du `config.scad` ser du alla mått med beskrivningar i panelen, men ändringar där sparas inte i filen och når inte de andra filerna. Ändra därför värdena i texten i `config.scad`. I delfilerna visar panelen bara delvalet, till exempel vänster eller höger lockhalva i `lid.scad`.

Vanliga anpassningar:

- Annan skena eller ett fyrkantsrör: fyll i yttermåtten i `rail_long` och `rail_short`.
- Rundstav i trä i stället för skena: `post_type = "dowel"` och `dowel_d = 21` eller `15`. Då blir hålen runda och elektronikboxen får ett spår på baksidan.
- Lock utan sarg: `lid_skirt = false`.
- Högre eller lägre kant på krukorna: `pot_collar_h`. Värdet 0 ger en låg krage som ligger mot locket.
- Sargen står på bänken, eller hänger för högt: ändra `skirt_floor_gap`.
- Färre och större krukor: `pot_columns = 2`, `pot_rows = 2`, `pot_hole_d = 60`. Filen stoppar med ett tydligt fel om hålen inte får plats.
- Annan flottörbrytare: `float_drop` höjer eller sänker brytaren. Standardvärdet −4 lyfter en 52 mm lång brytare så att den hamnar cirka 3,5 mm över botten. `lid.scad` skriver ut höjden och stoppar om brytaren skulle ta i botten.

## Exportera

I programmet: öppna delfilen, välj del i Customizer om filen har flera, tryck F6 (rendera) och sedan F7 (exportera STL).

Med skript, alla STL-filer och bilder på en gång:

```sh
cd cad
./export.sh
# eller, om openscad inte finns i PATH (exempel för macOS):
OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ./export.sh
```

`./export.sh stl` skapar bara STL-filerna och `./export.sh png` bara bilderna. Skriptet avbryts om OpenSCAD ger en varning.

## Övrigt du behöver till de utskrivna delarna

| Vad | Antal | Till |
|---|---|---|
| Gardinskena i aluminium från IKEA, kapad i bitar på 40 cm | 2 bitar | stolpar |
| Skruv M4 x 20 med cylinderhuvud | 2 | lampfästenas klämringar |
| Mutter M4 | 2 | lampfästenas klämringar |
| Buntband, 2,5 till 3,6 mm breda, cirka 200 mm | cirka 10 | 4 till LED-listen, 2 till elektronikboxen, 1–2 dragavlastning, 2 för att låsa stolpfötterna mot handtagen |
| Dubbelhäftande skumtejp | lite | ESP32-kort och MOSFET-modul i boxen |
| Wago 221 | 2 | i boxen |
| Tunna halkskydd, självhäftande (valfritt) | 8 | under stolpfötternas tungor |

## Så sitter delarna

Hela monteringen står steg för steg i [monteringsguiden](../docs/ASSEMBLY.md). Här är en kort översikt.

- **Stolpfot.** Tungan (120 mm bred, 3 mm tjock) ligger under formen och formens vikt håller den. Röret står 2 mm utanför formens kant. Greppet upptill stöder mot kantens utsida, och läppen går in under ombockningen, ovanför handtagets gångjärnshylsa. Fäll ner handtaget, lyft formens ände och skjut in foten vågrätt. Handtaget ska vara nedfällt så länge foten sitter på plats. Hålen i stödvingarna är till för ett buntband runt handtagets bygel, det hindrar foten från att glida ut. Buntbandet hamnar innanför sargen.
- **Lock med sarg.** Sänk ner vänster halva först (den med påfyllningshålet), sedan höger. Stolpen och stolpfotens grepp hamnar i urtaget i kortsidan. Skivan vilar på formens kant och sargen hänger fritt, 2 mm över bänken. Vänster halva har en kil som går in under höger halva, så skarven blir ljustät. Proppen och flottörhållaren ställs i de två mindre hålen. Hålen är lika, så du kan byta plats på dem.
- **Ta av en lockhalva.** Ta först ur de två krukorna som står på skarven. Lyft halvan rakt upp cirka 6 cm, för den ett par centimeter in mot mitten så att stolpen går ur urtaget, och lyft undan den. Halvan kan ställas på sin sarg, då hänger krukorna fritt.
- **Flottörbrytare.** Skruvas fast i flottörhållarens tak med muttern på ovansidan. Hållaren är upphöjd 4 mm över locket, eftersom formen bara är cirka 51 mm djup i mitten. Den lyfts ur hålet när du vill prova brytaren.
- **Nätkrukor.** Hänger i hålen med den sneda kragen mot lockets fasade kant. Ovanför kragen fortsätter krukan i en rak kant som sticker upp 20 mm över locket. Botten hamnar cirka 19 mm över formens botten.
- **Stolpe.** Skenan står 7 cm ner i stolpfotens rektangulära hål, med det långa måttet mot formen och den djupa kanalen in mot formen.
- **Lampfäste.** Träs på skenan med klämringens slits utåt och dras åt med M4-skruven. Klämringen är rektangulär och klämmer mot skenans släta sidor, så fästet kan inte vrida sig. Halvorna möts mitt över formen. LED-listen ligger i rännan med lysdioderna nedåt och binds fast med två buntband per halva. Kabeln går ut genom urtaget vid klämringen och ner i skenans kanal.
- **Kabelklämma.** En bygel som trycks på skenan från formens håll. Den hela sidan täcker kanalen och håller kabeln kvar.
- **Elektronikbox.** Bind fast lådan mot stolpens utsida med två buntband genom hålen i botten, med kabeländen nedåt. Baksidan är plan och buntbanden går tätt intill skenans släta sidor. Sätt lådan lågt, cirka 3 cm ovanför stolpfotens rör. Lampfästet kan inte passera lådan. Lägg kablarna i urtagen, fäst dem med ett buntband genom de yttre hålen och tryck på locket.

## Kända svagheter i v0.1

- Bara provbitarna är provade, en gång och på en skrivare. Kantmallen och lockhörnet passade mot formen. Stolpringen med 0,5 mm spel satt för löst, så spelet är minskat till 0,3 mm. Den nya ringen och de stora delarna är inte utskrivna än.
- Skenans korta yttermått (15,3 mm) är inte mätt med skjutmått. Beräkningar ur fotona ger 15,0 till 15,4 mm. Hålen är 15,6 mm breda, så en skena som är grövre än cirka 15,5 mm går troligen inte i. Skriv ut stolpringen först.
- Skenan hålls bara av hålets passning i stolpfoten, det finns ingen låsskruv. Med 0,3 mm spel kan stolpens topp röra sig knappt två millimeter. Lampfästena binder ihop de två stolparna upptill.
- Kabelklämman för skenan är inte provad. Den ska knäppa fast över skenans kanter. Sitter den för löst eller för hårt: ändra måtten `ix` och `iy` i `cable_clip.scad`.
- Sargen är inte provad. Den är ritad med 1,5 mm luft mot formens kant på långsidorna och beror på mått 1, 2 och 3 i tabellen. Hörnen ligger 21 mm utanför formens hörn, så formens hörnradie spelar ingen roll för sargen.
- En lockhalva med sarg går inte att lyfta rakt av, eftersom stolpen står i urtaget. Den måste lyftas cirka 6 cm och föras in mot mitten. Två av krukorna står på skarven mellan halvorna och måste tas ur först.
- Stolpfotens tunga sticker ut cirka 8 mm under sargen på varje kortsida, och röret syns i urtaget. Skriv ut stolpfötterna i samma färg som locket om du vill att det ska se ut som en enhet.
- Höger lockhalva passerar knappt 5 mm från elektronikboxens baksida när den lyfts.
- Formen står på bottnens ytterkant. Rutan mitt i botten är upphöjd invändigt, men hur mycket är inte mätt. Ritningen räknar med 1,5 mm. Det påverkar hur nära botten flottören kommer.
- Flottörbrytaren (52 mm) hamnar med standardvärdena cirka 3,5 mm över formens botten. Mät brytaren och justera `float_drop` om marginalen blir för liten.
- Rötter kan med tiden växa runt flottören. Det finns inget rotskydd runt den.
- Formen går inte att lyfta rakt upp ur stativet, eftersom stolpfötternas läppar ligger mellan kanten och handtagens gångjärn. För att tömma formen lyfter man stolparna ur fötterna och drar ut fötterna åt sidorna. Med `hook_reach = 0` försvinner läppen och formen går att lyfta ur, men då hålls fötterna bara av formens tyngd.
- Lampfästet kan inte passera elektronikboxen. Med boxen lågt på stolpen går lampan att sänka till cirka 13 cm över locket. Med 40 cm långa stolpar når den som högst cirka 33 cm.
- Elektronikboxen är ritad för två Wago-klämmor. Kopplingsschemat använder fyra (två med tre poler, två med två poler). Det ska rymmas, men det är inte provat. Öka `box_end_margin` om det blir för trångt.
- Nätkrukans slitsar är 4 mm breda. Löst substrat kan rinna ut i tanken om krukan inte kläs med fiberduk.
- LED-listens tvärsnitt är okänt. Rännan är 26 mm bred invändigt och tar lister upp till 22 mm med buntband, eller bredare med tejp.

## Bilder

| | |
|---|---|
| ![Stolpfot](img/post_mount.png) Stolpfot | ![Lampfäste](img/lamp_bracket.png) Lampfäste med bländskydd |
| ![Lock](img/lid.png) Lock, båda halvorna | ![Vänster lockhalva](img/lid_left.png) Vänster lockhalva i utskriftsläge |
| ![Höger lockhalva](img/lid_right.png) Höger lockhalva i utskriftsläge | ![Nätkruka](img/net_pot.png) Nätkruka |
| ![Påfyllningspropp](img/fill_plug.png) Påfyllningspropp | ![Flottörhållare](img/float_cup.png) Flottörhållare |
| ![Elektronikbox](img/electronics_box.png) Elektronikbox med lock | ![Kabelklämma](img/cable_clip.png) Kabelklämma |
