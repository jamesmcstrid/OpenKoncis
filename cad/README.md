# OpenKoncis – utskrivna delar

**Status: v0.1. Delarna är ritade efter en riktig IKEA KONCIS, mätt den 7 december 2026. Provbitarna är utskrivna och provade mot formen och skenan, men de stora delarna är inte utskrivna än.** Locket, insatserna och stolpkragarna är omritade efter provet och är inte provade alls. Lampan med lampskena, glidfästen och skal är ritad sist och är inte heller provad. Höjden och kantens tjocklek är mätta med skjutmått. Övriga mått på formen är avlästa från foton med tumstock och bekräftade av formens ägare. Stolparna är en gardinskena i aluminium från IKEA, mätt med skjutmått samma dag. Skriv ut provbiten innan du skriver ut de stora delarna.

![Sammanställning](img/assembly.png)

Formen är IKEA KONCIS ugnsform 26 x 20 cm (artikel 500.558.63). Så här ser den ut i verkligheten:

- **Kanten** är en platt fläns, cirka 7 mm bred, med en ombockad ytterkant som är 2,5 mm tjock.
- **Handtagen** på kortsidorna är trådbyglar. Varje bygel sitter i en gångjärnshylsa som är fäst på väggen, cirka 10 mm under kanten. Nedfällt hänger handtaget rakt ner innanför kantens ytterkant.

Delarna är ritade för det:

- Locket vilar på flänsen och styrs av en kant som går ner i öppningen.
- Locket har en sarg som hänger ner runt formen och stolpfötterna och döljer dem. Sargen slutar 2 mm över bänkskivan, och lockets kant är rundad upptill. I varje kortsida finns ett urtag där stolpen står, 5 mm innanför lockets kant.
- Varje lockhalva har en stor öppning. Där ställer du antingen två smala tråg eller en rund kruka på en platta. Insatserna har en krage som sticker upp 20 mm över locket, och de går att byta fritt mellan öppningarna.
- En stolpkrage på varje stolpe täcker det av stolpfoten som sticker upp över locket.
- Stolpfötterna står mitt på kortsidorna, tätt utanför kanten. Greppet stöder mot kantens utsida, och en läpp går in under ombockningen, ovanför gångjärnshylsan.
- Stolparna är två bitar av en gardinskena i aluminium. Skenan står i ett rektangulärt hål i stolpfoten, med de släta sidorna framåt och bakåt. Lampkabeln ligger i skenans kanal.
- Lampan är en tredje bit av samma skena, lampskenan. Den ligger tvärs mellan stolparna med en slät sida nedåt, och LED-remsorna klistras direkt på undersidan. Aluminiumet leder bort värmen från remsorna.
- Lampskenan bärs av två glidfästen som glider i stolparnas kanaler och låses med var sin skruv. Över skenan ligger ett skal i två halvor. Skalets kanter skymmer lysdioderna från sidan.

![Lampan med ena skalhalvan lyft](img/lamp_detail.png)

På bilden är höger skalhalva lyft och höger stolpe kapad strax över glidfästet. Glidfästet är orange. Dess tunga sitter i stolpens kanal, och lampskenan hänger på två tappar som sticker in i skenans ände.

![Genomskärning](img/assembly_section.png)

Genomskärningen visar formen med 30 mm vatten, en rund kruka till vänster, två tråg till höger, stolpkragarna och de nedfällda handtagen innanför stolpfötterna. Snittet går mitt genom stolparna, där sargen har sina urtag. Insatsernas botten står i vattnet. Sargens bortre långsida syns som en grå yta bakom handtagen.

## Delar

Alla delar skrivs ut i PETG utan stöd. Vikt och tid är grova uppskattningar för 0,4 mm munstycke och 0,2 mm lager.

| Fil | Del | Antal | Läge vid utskrift | STL | Ungefär |
|---|---|---|---|---|---|
| `fit_test.scad` | Provbit (tre små bitar) | 1 | som i filen, platt | `fit_test.stl` | 7 g, 30 min |
| `fit_test.scad` | Bara stolpringen ur provbiten | 1 | platt | `fit_post_ring.stl` | 1 g, 5 min |
| `fit_test.scad` | Bara kantmallen ur provbiten | 1 | platt, med brätte | `fit_rim_gauge.stl` | 3 g, 15 min |
| `post_mount.scad` | Stolpfot | 2 | tungan mot skrivbordet | `post_mount.stl` | 75 g, 5 h styck |
| `lamp_slider.scad` | Glidfäste för lampskenan | 2 | stående, som i filen | `lamp_slider.stl` | 6 g, 30 min styck |
| `lamp_shell.scad` | Skal över lampskenan, en halva | 2 | översidan mot skrivbordet | `lamp_shell.stl` | 43 g, 3 h styck |
| `lid.scad` | Lock med sarg, vänster halva | 1 | översidan mot skrivbordet | `lid_left.stl` | 146 g, 9 h |
| `lid.scad` | Lock med sarg, höger halva | 1 | översidan mot skrivbordet | `lid_right.stl` | 142 g, 9 h |
| `lid.scad` | Påfyllningspropp | 1 | botten mot skrivbordet | `fill_plug.stl` | 4 g, 20 min |
| `lid.scad` | Flottörhållare | 1 | den breda kragen mot skrivbordet | `float_cup.stl` | 4 g, 20 min |
| `insert.scad` | Tråg | 2 per öppning | botten mot skrivbordet | `insert_trough.stl` | 50 g, 3 h styck |
| `insert.scad` | Rund kruka på platta | 1 per öppning | botten mot skrivbordet | `insert_round.stl` | 85 g, 5,5 h |
| `post_collar.scad` | Stolpkrage | 2 | den breda foten mot skrivbordet | `post_collar.stl` | 11 g, 45 min styck |
| `electronics_box.scad` | Elektronikbox, låda | 1 | botten mot skrivbordet | `electronics_box.stl` | 34 g, 2 h |
| `electronics_box.scad` | Elektronikbox, lock | 1 | utsidan mot skrivbordet | `electronics_box_lid.stl` | 12 g, 45 min |
| `cable_clip.scad` | Kabelklämma (valfri) | 3–4 | liggande | `cable_clip.stl` | 1 g, 5 min styck |
| `lamp_bracket.scad` | Lampfäste med bländskydd, bara för rundstav | 2 | bländskyddets översida mot skrivbordet | exportera själv | 38 g, 2,5 h styck |
| `assembly.scad` | Sammanställning | – | skrivs inte ut | – | – |
| `config.scad` | Alla mått | – | skrivs inte ut | – | – |

Locket har två öppningar. Till varje öppning skriver du ut antingen två tråg eller en rund kruka. Med fyra tråg går det åt ungefär 820 g PETG totalt, med två runda krukor ungefär 790 g. Vill du ha båda sorterna till båda öppningarna blir det ungefär 1 kg.

Största delen är vänster lockhalva med sarg, 174 x 208 mm och 58 mm hög. Den får plats på ett skrivbord på 220 x 220 mm med 6 mm marginal på bredden. Har du en mindre skrivare: sätt `lid_skirt = false` i `config.scad`. Då blir lockhalvorna platta skivor på 133 x 193 mm, och formen syns.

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
| Korta yttermåttet | Skjutmåttets yttre käftar över de två släta sidorna | `rail_short` | 14,9 | Skjutmått |
| Innermått mellan de släta sidorna | Inre käftarna i en kanal | `rail_inner_w` | 12,5 | Skjutmått, 12,45–12,6 |
| Djupa kanalen: djup och öppning | Djupmåttet från läppens insida till livet, inre käftarna mellan läpparna | `rail_cavity_deep`, `rail_slot_deep` | 11,0 och 7,6 | Skjutmått |
| Grunda kanalen: djup och öppning | Samma sak på andra sidan | –, `rail_slot_shallow` | 7,0 och 9,0 | Skjutmått |
| Godstjocklek i läppar och liv | Räknas ut: (22,2 − 11,0 − 7,0) / 3 | `rail_wall` | 1,4 | Beräknat |

De två yttermåtten styr hålen i stolpfoten, stolpkragen och kabelklämman, och skalets gaffel runt stolpen. Kanalernas mått styr glidfästet: tungan ska gå in bakom läpparna i stolpens kanal, och tapparna ska gå in i lampskenans ändar. De släta sidornas godstjocklek räknas ut ur det korta yttermåttet och innermåttet och blir 1,2 mm. **Mät din skena, eller skriv ut stolpringen och prova, innan du skriver ut stolpfötterna.**

Vilken skena det är har vi inte bekräftat. Måtten stämmer med vad IKEA säljer som VIDGA gardinskena med ett spår, 140 cm. Andra skenor och fyrkantsrör fungerar också: fyll i yttermåtten i `rail_long` och `rail_short`.

Vill du hellre ha en rundstav i trä: sätt `post_type = "dowel"` och fyll i stavens diameter i `dowel_d` (21 eller 15 mm finns i svenska byggvaruhus). Lampskenan, glidfästena och skalet passar bara gardinskenan. Med rundstav används i stället `lamp_bracket.scad`: två lampfästen med klämring och bländskydd, som håller en färdig LED-list.

## Mät det du köper

| Vad | Parameter | Standard |
|---|---|---|
| LED-remsans bredd. Två remsor ska få plats bredvid varandra på lampskenans 22 mm breda sida | `strip_w` | 10 |
| Flottörbrytarens längd nedanför monteringsytan | `float_len_below` | 52 |
| Flottörens största diameter | `float_body_d` | 24 |

## Provpassning

Skriv ut `fit_test.stl` först. Hela plattan tar ungefär 30 minuter. Vill du bara prova det mest osäkra, skriv ut `fit_rim_gauge.stl`. Den tar ungefär 15 minuter. Kantmallen är smal och släpper lätt från skrivbordet, så använd ett brätte (brim) på 5 mm. Kantmallen och lockhörnet är likadana för gardinskena och rundstav. Har du redan skrivit ut provbiten för rundstav behöver du bara skriva ut `fit_post_ring.stl`.

![Provbit](img/fit_test.png)

1. **Kantmall** (den L-formade skivan). Det är stolpfotens profil. Fäll ner handtaget, lyft formens kortände några millimeter och skjut in mallen mitt på kortsidan, med den långa tungan under formen. Mallen står rätt när tungan ligger på bänken och pelaren sticker upp 8 mm över formens kant. Kontrollera:
   - Läppen ska gå in under kantens ombockning och mallens framsida ska ligga mot kantens utsida, med formen stående på tungan och mallen stående på bordet. Glappar det i höjdled eller går läppen inte in: ändra `pan_height` eller `rim_bead_d`.
   - Läppen ska gå fri ovanför handtagets gångjärnshylsa, med ett par millimeter luft. Tar den i: öka `handle_bracket_drop` till det verkliga måttet, eller minska `hook_lip_t`.
   - Det nedfällda handtaget ska hänga fritt innanför mallens pelare. Tar det i pelaren: öka `handle_clearance`.
   - Läppen får inte ta i formens vägg. Gör den det: minska `hook_reach`.
2. **Stolpring** (den lilla rektangulära ringen). Trä den på skenan. Den ska gå på för hand och bara glappa ett par tiondelar. Går den inte på, eller glappar den tydligt: mät skenans två yttermått och fyll i dem i `rail_long` och `rail_short`. Stämmer måtten men ringen är ändå för trång eller för lös: ändra `rail_clearance`. Ritat värde är 0,3 mm, med 0,5 mm satt ringen för löst. Sitter skenan lite löst vid monteringen räcker ett varv tejp runt den. Ringen finns också som egen fil, `fit_post_ring.stl`. Den tar fem minuter.
3. **Lockhörn** (den böjda biten). Lägg den i ett av formens hörn med kanten nedåt. Skivan ska vila på flänsen och styrkanten ska gå ner i öppningen med ungefär 3 mm luft mot väggen hela vägen runt hörnet. Fel radie: ändra `pan_opening_r`. Mät också öppningen (mått 4 och 5), hörnbiten visar inte om längd och bredd stämmer.

Insatsernas säte i locket finns inte med i provbiten. Skriv ut en lockhalva och ett tråg och prova dem ihop innan du skriver ut resten av insatserna.

Glidfästet är sin egen provbit. Det tar en halvtimme. Skriv ut ett och prova det innan du skriver ut det andra:

- Tungan ska gå att trä ner i stolpens kanal från skenans ände och glida lätt. Går den trögt: öka `slider_clearance`.
- De två tapparna ska gå in i lampskenans ände, en i varje kanal, med lite glapp. Går de inte in: öka `slider_pin_clearance`.

Ändra värdena i `config.scad`, skriv ut provbiten igen om du ändrat mycket, och exportera sedan de stora delarna.

## Utskriftsinställningar

- Material: PETG. Locket och insatserna är nära vatten, och skalet och glidfästena sitter mot lampskenan som blir varm. PLA mjuknar redan vid 55–60 grader och ska inte användas till lampans delar.
- Munstycke 0,4 mm, lagerhöjd 0,2 mm.
- 3 perimetrar, 4 topp- och 4 bottenlager, 20 % fyllnad. Stolpfötterna gärna 4 perimetrar.
- Inget stödmaterial på någon del. Alla överhäng är högst 45 grader och broarna är korta.
- Skrivbord: minst 220 x 220 mm. Lockhalvorna med sarg är 174 x 208 mm. Utan sarg (`lid_skirt = false`) räcker 200 x 200 mm.
- Lockhalvorna är stora och platta mot skrivbordet. Använd gärna brätte (brim) om hörnen lyfter.
- Lockets översida ligger mot skrivbordet. Skrivbordets yta blir alltså lockets synliga yta: en slät platta ger en blank yta och en strukturerad platta en matt. Den rundade kanten börjar i 45 grader närmast skrivbordet.
- Insatserna skrivs ut stående på sin botten. Plattan bärs av en sned yta på undersidan, så den behöver inget stöd.
- Skalhalvorna skrivs ut upp och ner, med översidan mot skrivbordet, precis som locket. De är 162 mm långa. Snäppfingrarna på insidan är tunna, så låt delen svalna innan du tar loss den.
- Glidfästena skrivs ut stående. Skruvhålet är droppformat och mutterfickan har snedtak, så inget stöd behövs.
- Mörk eller ogenomskinlig PETG till locket, proppen, flottörhållaren och insatserna. Ljus i vattnet ger alger.
- Använd gärna 0,1 till 0,2 mm kompensation för "elefantfot" i slicern.

Passningar:

| Om | Ändra |
|---|---|
| Delar som ska gå i varandra är för trånga (propp, flottörhållare, lockhalvornas skarv) | öka `fit_clearance` från 0,3 till 0,4 |
| De är för lösa | minska `fit_clearance` till 0,2 |
| Skenan går inte i foten | mät skenan och rätta `rail_long` och `rail_short`, eller öka `rail_clearance` |
| Skenan glappar i foten | minska `rail_clearance`, eller linda ett varv tejp runt skenan |
| Elektronikboxens lock sitter löst | öka `box_lid_grip`, eller sätt en tejpbit på klämlisten |
| En insats sitter högt eller går trögt i öppningen | öka `insert_gap` från 0,35 till 0,5 och skriv ut insatsen igen |
| Två tråg klämmer mot varandra | öka `insert_twin_gap` från 0,4 till 0,8 |
| Stolpkragen tar i stolpfoten | öka `boot_clearance` från 0,6 till 1 |
| Glidfästet går trögt i stolpens kanal | öka `slider_clearance` från 0,35 till 0,5 |
| Glidfästets tappar går inte in i lampskenans ände | öka `slider_pin_clearance` från 0,5 till 0,8 |
| Skalet sitter för löst på lampskenan | öka `shell_snap` från 0,5 till 0,7 |
| Skalet går inte att trycka på, eller sitter för hårt | minska `shell_snap` till 0,3. Med 0 ligger skalet löst på skenan |

## Öppna och anpassa

1. Installera OpenSCAD från https://openscad.org. Inga bibliotek behövs.
2. Öppna `openscad/config.scad`. Där står alla mått, grupperade och förklarade på svenska. Ändra värdet i texten och spara.
3. Öppna delfilen, till exempel `post_mount.scad`. Den läser måtten från `config.scad` och ritar delen i utskriftsläge. Tryck F5 för förhandsvisning.

Bra att veta om Customizer (panelen "Anpassare"): OpenSCAD visar bara parametrar från den fil som är öppen. Öppnar du `config.scad` ser du alla mått med beskrivningar i panelen, men ändringar där sparas inte i filen och når inte de andra filerna. Ändra därför värdena i texten i `config.scad`. I delfilerna visar panelen bara delvalet, till exempel vänster eller höger lockhalva i `lid.scad`.

Vanliga anpassningar:

- Annan skena eller ett fyrkantsrör: fyll i yttermåtten i `rail_long` och `rail_short`.
- Rundstav i trä i stället för skena: `post_type = "dowel"` och `dowel_d = 21` eller `15`. Då blir hålen runda och elektronikboxen får ett spår på baksidan. Lampan byggs då med `lamp_bracket.scad` i stället för lampskenan, och `export.sh` exporterar den delen.
- Bredare eller smalare LED-remsor: `strip_w` och `strip_count`. Remsorna måste tillsammans rymmas på 22 mm.
- Kortare eller längre kanter på skalet: `shell_skirt`. Standardvärdet 12 mm skymmer lysdioderna när du ser lampan från sidan.
- Skal utan ventilationsslitsar: `shell_vent_w = 0`. Gör det bara om lampan är svag, slitsarna släpper ut värmen.
- Lock utan sarg: `lid_skirt = false`.
- Högre eller lägre krage på insatserna: `insert_collar_h`. Standardvärdet är 20 mm.
- Djupare eller grundare insatser: `insert_depth`. Standardvärdet 36 mm ger 18,5 mm mellan insatsens botten och formens botten.
- Vilka insatser som visas i sammanställningen: `left_insert` och `right_insert` i `assembly.scad`.
- Sargen står på bänken, eller hänger för högt: ändra `skirt_floor_gap`.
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
| Gardinskena i aluminium från IKEA, kapad i två bitar på 40 cm och en på 26 cm | 3 bitar | stolpar och lampskena |
| Skruv M4 x 20 med cylinderhuvud | 2 | glidfästenas låsskruvar |
| Mutter M4 | 2 | glidfästenas låsskruvar |
| Buntband, 2,5 till 3,6 mm breda, cirka 200 mm | cirka 6 | 2 till elektronikboxen, 1–2 dragavlastning, 2 för att låsa stolpfötterna mot handtagen |
| Dubbelhäftande skumtejp | lite | ESP32-kort och MOSFET-modul i boxen |
| Wago 221 | 2 | i boxen |
| Tunna halkskydd, självhäftande (valfritt) | 8 | under stolpfötternas tungor |

## Så sitter delarna

Hela monteringen står steg för steg i [monteringsguiden](../docs/ASSEMBLY.md). Här är en kort översikt.

- **Stolpfot.** Tungan (120 mm bred, 3 mm tjock) ligger under formen och formens vikt håller den. Röret står 2 mm utanför formens kant. Greppet upptill stöder mot kantens utsida, och läppen går in under ombockningen, ovanför handtagets gångjärnshylsa. Fäll ner handtaget, lyft formens ände och skjut in foten vågrätt. Handtaget ska vara nedfällt så länge foten sitter på plats. Hålen i stödvingarna är till för ett buntband runt handtagets bygel, det hindrar foten från att glida ut. Buntbandet hamnar innanför sargen.
- **Lock med sarg.** Lägg på locket innan stolparna sätts i fötterna. Sänk ner vänster halva först (den med påfyllningshålet), sedan höger. Stolpfotens rör och grepp hamnar i urtaget i kortsidan. Skivan vilar på formens kant och sargen hänger fritt, 2 mm över bänken. Vänster halva har en kil som går in under höger halva, så skarven blir ljustät. Proppen och flottörhållaren ställs i de två mindre hålen. Hålen är lika, så du kan byta plats på dem.
- **Stolpkrage.** Ställ kragen över stolpfotens rör, med den plana sidan utåt, och tryck ner stolpen genom kragens hål. Kragen ligger lös på locket.
- **Insatser.** Två tråg eller en rund kruka per öppning. Insatsen vilar på öppningens sneda kant och lyfts rakt upp. Kragen sticker upp 20 mm över locket och botten hamnar cirka 19 mm över formens botten. Båda trågen är samma del, det ena vänds ett halvt varv. Två små klackar i öppningens kant håller ett ensamt tråg på plats.
- **Ta av en lockhalva med stolparna på plats.** Börja med höger halva, den ligger överst i skarven. Lyft ur insatserna. Lyft halvan rakt upp 4,5 cm, stolpkragen följer med upp längs stolpen. Luta upp kanten i skarven, dra halvan drygt 3 cm in mot mitten så att stolpen går ur urtaget, och lyft undan den. Ska du ändå ta isär allt är det enklare att lyfta stolparna ur fötterna först. Då går lockhalvorna att lyfta rakt upp.
- **Flottörbrytare.** Skruvas fast i flottörhållarens tak med muttern på ovansidan. Hållaren är upphöjd 4 mm över locket, eftersom formen bara är cirka 51 mm djup i mitten. Den lyfts ur hålet när du vill prova brytaren.
- **Stolpe.** Skenan står 7 cm ner i stolpfotens rektangulära hål, med det långa måttet mot formen och den djupa kanalen in mot formen.
- **Lampskena.** En bit av gardinskenan, 260 mm lång. Den ligger tvärs mellan stolparna med en slät sida nedåt och kanalerna framåt och bakåt. LED-remsorna klistras på undersidan, två i bredd och upp till 25 cm långa. Skenan är lös i längsled, med en millimeters spel i varje ände.
- **Glidfäste.** Tungan träs ner i stolpens kanal från stolpens topp, på sidan mot formen. De två tapparna sticker in i lampskenans ände, en i varje kanal, och skenan hänger på dem. Låsskruven (M4 x 20) sitter under lampskenan och pekar in mot stolpen. Muttern ligger i en ficka i tungan och skjuts in underifrån innan fästet träs på. När skruven dras åt trycker den mot kanalens botten, och tungan kläms mot kanalens läppar. Lossa skruven ett halvt varv för att flytta lampan.
- **Skal.** Två likadana halvor som trycks på lampskenan uppifrån och möts på mitten. Ribborna på insidan vilar på skenans översida och håller 3 mm luft runt den. Två par snäppfingrar per halva griper in i skenans spår, och gaffeln i ytteränden går runt stolpen. Kanterna slutar 12 mm nedanför lysdioderna. Skalet lyfts av rakt uppåt.
- **Kabelklämma.** En bygel som trycks på skenan från formens håll. Den hela sidan täcker kanalen och håller kabeln kvar.
- **Elektronikbox.** Bind fast lådan mot stolpens utsida med två buntband genom hålen i botten, med kabeländen nedåt. Baksidan är plan och buntbanden går tätt intill skenans släta sidor. Sätt lådan med 5 cm luft mellan stolpkragens överkant och lådans underkant. Det behövs för att höger lockhalva ska gå att lyfta av med kragen ovanpå. Lampan kan inte passera lådan. Lägg kablarna i urtagen, fäst dem med ett buntband genom de yttre hålen och tryck på locket.

## Kända svagheter i v0.1

- Bara provbitarna är provade, på en skrivare. Kantmallen och lockhörnet passade mot formen. Stolpringen satt för löst med 0,5 mm spel och passade med 0,3 mm. En stolpfot är utskriven och satt bra. De övriga stora delarna är inte utskrivna än.
- Locket med rundad kant, insatserna och stolpkragarna är ritade efter provet och är inte utskrivna. Det som är mest osäkert är hur insatserna sitter i öppningens sneda kant, spalten på 0,4 mm mellan två tråg och hur lätt stolpkragen glider på stolpen.
- Skenans korta yttermått var först beräknat till 15,3 mm. Med skjutmått är det 14,9 mm, och hålen för stolpen är därför ändrade från 15,6 till 15,2 mm på det korta hållet. Stolpringen och stolpfoten som provades hade det bredare hålet och glappade alltså 0,7 mm på det hållet. Ringen med det nya hålet är inte provad, så skriv ut den först. En stolpfot från den tidigare versionen går att använda: den är likadan på utsidan. Linda ett varv tejp runt skenan om den vickar.
- Skenan hålls bara av hålets passning i stolpfoten, det finns ingen låsskruv. Med 0,3 mm spel kan stolpens topp röra sig knappt två millimeter. Lampskenan håller ihop stolparna upptill, men den har en millimeters spel i varje ände.
- Lampans delar är inte utskrivna. Mest osäkert är hur lätt glidfästets tunga går i stolpens kanal, om tapparna passar i lampskenans ändar och hur hårt skalets snäppfingrar griper. Fingrarna är 1,2 mm tjocka och klackarna 0,5 mm höga.
- Glidfästet låses av en skruv som trycker mot kanalens botten. Hur hårt den behöver dras för att lampan inte ska glida är inte provat. Dra inte hårdare än att fästet sitter still, plasten runt muttern är 1,8 mm tjock.
- Hur varm lampskenan blir är inte mätt. En grov beräkning ger 45 grader med 10 W LED-remsor och omkring 60 grader med 15 W, med skalet på. Lägg inte mer än cirka 12 W på skenan och känn på den efter en timme på full ljusstyrka.
- Lampkabeln går från remsornas ände ner under glidfästet och in i stolpens kanal. Det finns inget särskilt urtag för den. En kabel som är tjockare än 3,5 mm sticker fram någon millimeter under skalets kant.
- Låsskruven sitter under lampskenan och nås med insexnyckelns långa ände, inifrån mellan stolparna. Med skalet på går nyckeln bara att vrida en tredjedels varv i taget.
- Kabelklämman för skenan är inte provad. Den ska knäppa fast över skenans kanter. Sitter den för löst eller för hårt: ändra måtten `ix` och `iy` i `cable_clip.scad`.
- Sargen är inte provad. Den är ritad med 1,5 mm luft mot formens kant på långsidorna och beror på mått 2 och 3 i tabellen. På kortsidorna går sargen runt stolpfötterna, 3 mm utanför stolpfotens rör.
- En lockhalva går inte att lyfta rakt av när stolpen står i urtaget. Den måste lyftas 4,5 cm, lutas och dras drygt 3 cm in mot mitten. Det är bara kontrollerat i ritningen. Enklare är att lyfta stolparna ur fötterna först.
- När höger lockhalva lyfts av hamnar stolpkragen 5 mm under elektronikboxen. Sitter boxen lägre än 5 cm över kragen går halvan inte att ta av med stolpen på plats.
- Stolpfotens rör syns i sargens urtag på varje kortsida, 31 mm brett. Skriv ut stolpfötterna och stolpkragarna i samma färg som locket om du vill att det ska se ut som en enhet.
- Den runda krukan har bara ett hål för veken, mitt i botten. Om en veke räcker till en så stor kruka är inte provat. Det går att dra två vekar genom hålet.
- Formen står på bottnens ytterkant. Rutan mitt i botten är upphöjd invändigt, men hur mycket är inte mätt. Ritningen räknar med 1,5 mm. Det påverkar hur nära botten flottören kommer.
- Flottörbrytaren (52 mm) hamnar med standardvärdena cirka 3,5 mm över formens botten. Mät brytaren och justera `float_drop` om marginalen blir för liten.
- Rötter kan med tiden växa runt flottören. Det finns inget rotskydd runt den.
- Formen går inte att lyfta rakt upp ur stativet, eftersom stolpfötternas läppar ligger mellan kanten och handtagens gångjärn. För att tömma formen lyfter man stolparna ur fötterna och drar ut fötterna åt sidorna. Med `hook_reach = 0` försvinner läppen och formen går att lyfta ur, men då hålls fötterna bara av formens tyngd.
- Lampan kan inte passera elektronikboxen, skalets gaffel tar i lådans överkant. Med boxen 5 cm över stolpkragen går lampan att sänka till cirka 16 cm över locket, alltså 14 cm över insatsernas kragar. Med 40 cm långa stolpar når den som högst cirka 33 cm. Sätter du boxen 3 cm lägre kan lampan sänkas lika mycket, men då måste stolparna lyftas ur fötterna innan höger lockhalva går att ta av.
- Elektronikboxen är ritad för två Wago-klämmor. Kopplingsschemat använder fyra (två med tre poler, två med två poler). Det ska rymmas, men det är inte provat. Öka `box_end_margin` om det blir för trångt.
- Insatsernas slitsar är 2 mm breda. Löst substrat kan rinna ut i tanken om insatsen inte kläs med fiberduk.
- Elektronikboxen är inte ritad för spänningsomvandlaren som behövs med LED-remsor på 12 eller 24 V. Den är liten och ska gå att tejpa fast ovanpå MOSFET-modulen, men det är inte provat.

## Bilder

| | |
|---|---|
| ![Stolpfot](img/post_mount.png) Stolpfot | ![Glidfäste](img/lamp_slider.png) Glidfäste för lampskenan |
| ![Skal](img/lamp_shell.png) Skalhalva i utskriftsläge, sedd från insidan | ![Lampan](img/lamp_detail.png) Lampan med ena skalhalvan lyft |
| ![Lock](img/lid.png) Lock, båda halvorna | ![Vänster lockhalva](img/lid_left.png) Vänster lockhalva i utskriftsläge |
| ![Höger lockhalva](img/lid_right.png) Höger lockhalva i utskriftsläge | ![Stolpkrage](img/post_collar.png) Stolpkrage |
| ![Tråg](img/insert_trough.png) Tråg | ![Rund kruka](img/insert_round.png) Rund kruka på platta |
| ![Påfyllningspropp](img/fill_plug.png) Påfyllningspropp | ![Flottörhållare](img/float_cup.png) Flottörhållare |
| ![Elektronikbox](img/electronics_box.png) Elektronikbox med lock | ![Kabelklämma](img/cable_clip.png) Kabelklämma |
