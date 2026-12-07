# Montering och odling

Här står hur du sätter ihop din OpenKoncis, drar vekarna och kommer igång med odlingen.

> **Guiden är skriven från ritningarna.** Ingen har byggt en OpenKoncis än. Delarna är ritade efter en uppmätt form. Bara provbitarna är utskrivna och provade, de stora delarna är inte utskrivna än. Detaljer kan behöva justeras när du bygger. Hittar du något som inte stämmer: skriv ett ärende på GitHub.

![Sammanställning](../cad/img/assembly.png)

På bilden syns locket med en rund kruka till vänster och två smala tråg till höger, de två stolparna med lampan emellan, och elektronikboxen på den högra stolpen. Formen står under locket och döljs av lockets sarg. I den här guiden betyder vänster och höger som på bilden. Allt går att spegelvända om det passar din köksbänk bättre.

## Innan du börjar

Du ska ha gjort det här:

- [ ] Köpt delarna i [inköpslistan](BOM.md).
- [ ] Skrivit ut provbiten och provat den mot din form, se [`cad/README.md`](../cad/README.md#provpassning).
- [ ] Skrivit ut alla delar. Till varje öppning i locket behövs två tråg eller en rund kruka.
- [ ] Flashat ESP32-kortet, se [README](../README.md#3-flasha-esp32).

Verktyg: bågfil (järnsåg), fil, avbitare, insexnyckel eller mejsel för M4, sax och en linjal.

## 1. Koppla elektroniken i boxen

Gör kopplingen på bordet, med korten liggande i elektronikboxens låda. Då kan du prova allt innan det sitter på stolpen.

![Elektronikbox](../cad/img/electronics_box.png)

1. **Trä två buntband genom lådans botten.** Varje buntband går in genom ett hål vid lådans kortände, längs insidan av botten och ut genom hålet bredvid. Gör likadant i andra änden. Dra inte ihop dem än. De ska senare gå runt stolpen.
2. **Tejpa fast korten.** ESP32-kortet ligger längs den ena långsidan med **stiften uppåt** och USB-porten mot öppningen i lådans kortände. Sätt skumtejpen mot plåtkåpan på kortets ovansida. MOSFET-modulen ligger bredvid.
3. **Koppla enligt [kopplingsschemat](WIRING.md#koppla-steg-för-steg).** Wago-klämmorna får ligga löst i lådan.
4. **Prova.** Lampan ska gå att tända och dimra från Home Assistant, och sensorn "Låg vattennivå" ska byta läge när du lyfter flottören.
5. Låt locket vara av. Kablarna läggs i urtagen först när boxen sitter på stolpen.

Lådan är ritad för två Wago-klämmor, men kopplingen använder fyra (två stora och två små). Det ska gå in, men det är inte provat. Blir det för trångt: öka `box_end_margin` i `config.scad` och skriv ut lådan igen. Den tar två timmar.

## 2. Kapa gardinskenan

Stolparna är två bitar av en gardinskena i aluminium. Skenans beslag och ändstopp används inte.

1. Mät upp två bitar på **40 cm** och märk runt om med en penna.
2. Kapa med en bågfil. Lägg skenan mot en bordskant och såga med lätta tag, aluminium är mjukt.
3. Fila bort graderna i ändarna, både utanpå och i kanalerna. Kanterna är vassa efter sågningen.
4. Prova skenan i stolpringen från provbiten. Den ska gå i för hand och bara glappa ett par tiondelar.

Sitter skenan löst i stolpfoten senare: linda ett varv tejp runt den nedersta delen.

Använder du rundstav i trä i stället: kapa två bitar på 40 cm och slipa ändarna.

## 3. Sätt stolpfötterna på formen

![Stolpfot](../cad/img/post_mount.png)

Stolpfoten har en platt tunga som ligger under formen, ett rör för stolpen och upptill ett grepp med en liten läpp som går in under formens kant. Stolparna sätts i först i nästa steg, när locket ligger på.

1. Ställ den tomma formen på bänken och **fäll ner båda handtagen**.
2. Lyft formens ena kortände några millimeter.
3. Skjut in stolpfoten vågrätt, mitt på kortsidan. Tungan går in under formen. Läppen går in under formens kant, ovanför handtagets gångjärn.
4. Skjut tills greppets framsida ligger mot kantens utsida. Släpp ner formen på tungan.
5. Gör likadant på andra kortsidan.

Formen står nu på de två tungorna, 3 mm över bänken. Handtagen hänger kvar innanför kanten och ska vara nedfällda så länge fötterna sitter på plats.

**Valfritt men bra:**

- Dra ett buntband genom de två hålen i stolpfotens stödvingar och runt handtagets bygel. Då kan foten inte glida ut. Lägg buntbandets lås på insidan, mot formen. Buntbandet hamnar innanför lockets sarg och syns inte.
- Sätt självhäftande halkskydd under tungorna.

> **Lyft aldrig trädgården i stolparna.** Fötterna hålls på plats av formens tyngd. Ska du flytta den: töm den först, eller skjut den försiktigt på bänken.

## 4. Lägg på locket och sätt i stolparna

![Lock](../cad/img/lid.png)

Locket är i två halvor. Varje halva har en sarg som hänger ner runt formen och döljer den, en stor öppning för insatserna och ett mindre hål. I kortsidan finns ett urtag för stolpen. Vänster halva har en sned kant som sticker ut i skarven. Den går in under höger halva och gör skarven ljustät.

Lägg på locket nu, innan stolparna står i fötterna. Då går halvorna att sänka rakt ner.

1. Håll vänster halva över formen, med urtaget mot den vänstra stolpfoten. Sänk den rakt ner. Stolpfotens rör och grepp ska hamna i urtaget. Styrkanten på undersidan ska gå ner i formens öppning, och skivan ska vila på formens platta kant.
2. Sänk ner höger halva på samma sätt.
3. Titta under sargen. Den ska hänga fritt, ungefär 2 mm över bänken. Står sargen på bänken vilar locket inte på formen, se [felsökningen](#felsökning).
4. Ställ en stolpkrage över varje stolpfot, med **den plana sidan utåt**. Kragen täcker rörets topp och greppet och ligger lös på locket.
5. Tryck ner skenorna genom kragarnas hål och ner i rören. De ska gå 7 cm ner. Skenan har en djup och en grund kanal. Vänd den högra skenan så att **den djupa kanalen pekar in mot formen**. Där ska lampans sladd ligga.
6. Ställ påfyllningsproppen i det mindre hålet i vänster halva.

![Stolpkrage](../cad/img/post_collar.png)

**Behöver du ta av en lockhalva senare?** Oftast behövs det inte. Insatserna lyfts rakt upp, och genom öppningarna når du ner i tanken. När du byter vatten lyfter du stolparna ur fötterna först, se [Så byter du vatten](#så-byter-du-vatten). Vill du ändå ta av en halva med stolparna på plats gör du så här:

1. Börja med höger halva. Den ligger överst i skarven.
2. Lyft ur insatserna och flottörhållaren ur halvan.
3. Lyft halvan rakt upp 4,5 cm. Stolpkragen följer med upp längs stolpen.
4. Luta upp kanten i skarven, så att sargen går fri från den andra halvan.
5. Dra halvan drygt 3 cm in mot mitten, tills stolpen har gått ur urtaget. Lyft undan den.

Det här är bara kontrollerat i ritningen. Elektronikboxen måste sitta så högt som steg 6 säger, annars får kragen inte plats under den.

## 5. Sätt lampfästena på stolparna

![Lampfäste](../cad/img/lamp_bracket.png)

De två lampfästena är likadana. Varje fäste har en klämring för stolpen och en arm som samtidigt är bländskydd. Armarna möts mitt över formen.

1. Tryck in en M4-mutter i sexkantsfickan på varje klämring. Sätt i skruven från andra sidan, men dra inte åt.
2. Trä fästena på var sin stolpe. **Klämringens slits ska peka utåt**, bort från formen, och rännan ska öppna sig nedåt. Klämringen är rektangulär, så fästet pekar rakt in över formen av sig självt.
3. Dra åt skruvarna lätt, så högt upp att du kommer åt underifrån.

LED-listen sätts dit i steg 7.

## 6. Sätt boxen på stolpen

1. Håll lådans plana baksida mot den högra stolpens utsida. **Kortänden med urtagen och USB-öppningen ska peka nedåt.** Då kan vatten inte rinna in längs kablarna.
2. Sätt lådan med **5 cm luft mellan stolpkragens överkant och lådans underkant**. Då går höger lockhalva att lyfta av under lådan, med kragen ovanpå.
3. Dra de två buntbanden runt stolpen, tätt intill skenans släta sidor, och dra åt. Klipp av ändarna.

Lampfästet kan inte passera lådan, så lådans överkant bestämmer hur lågt lampan kan sitta. Vill du kunna sänka lampan 3 cm längre: sätt lådan med 2 cm luft över kragen. Då måste du lyfta stolparna ur fötterna innan höger lockhalva går att ta av.

## 7. Fäst LED-listen

1. Lägg LED-listen i rännan underifrån, med **lysdioderna nedåt**. Sladden ska komma ut vid den högra stolpen.
2. Bind fast listen med två buntband i varje fäste. Buntbandet går ner genom hålet på ena sidan om listen, under listen och upp genom hålet på andra sidan. Lägg det mellan två lysdioder om det går.
3. Sitter lampans sladd kvar i MOSFET-modulen efter provet i steg 1: skruva loss den. Märk plusledaren med en tejpbit.
4. Led sladden ut genom urtaget vid klämringen och ner i skenans kanal, på sidan mot formen. Lämna en liten båge vid lampfästet, så att du kan flytta lampan upp och ner.
5. Trä sladdens ände ner genom kanalen, under boxens två buntband. Ta ut den ur kanalen strax ovanför stolpkragen, led den runt stolpen och upp till boxens nederände. Skruva fast ledarna i `OUT+` och `OUT-` igen. Räcker sladden inte: skarva den med en bit av den avklippta sladden och två Wago-klämmor till.
6. Tryck på kabelklämmorna ovanför boxen, från formens håll. Den hela sidan ska täcka kanalen.

Buntbanden binder också ihop de två fästena, så att lampan blir en rak enhet.

## 8. Montera flottörbrytaren

![Flottörhållare](../cad/img/float_cup.png)

Flottörhållaren ser ut som en liten hatt. Den breda kragen vilar på locket och röret går ner i hålet. Taket lyfter brytaren 4 mm över locket, eftersom formen bara är cirka 51 mm djup i mitten.

1. Skruva av muttern från flottörbrytaren.
2. Stick brytarens gängade hals underifrån genom hålet i hållarens tak. Sladden kommer ut på ovansidan.
3. Skruva på muttern uppifrån. Dra åt för hand.
4. Kontrollera att flottören glider lätt upp och ner.

**Prova åt vilket håll brytaren slår.** Håll brytaren lodrätt och låt flottören hänga ner. Home Assistant ska visa *Problem* på "Låg vattennivå" efter fem sekunder. Lyft flottören: sensorn ska visa *OK*. Är det tvärtom finns två sätt att rätta det:

- Ta av låsringen längst ner, vänd flottören upp och ner och sätt tillbaka ringen.
- Eller sätt `float_inverted: "true"` under `substitutions` i `openkoncis.yaml` och flasha om.

**Mät var brytaren larmar.** Ställ brytaren lodrätt i ett glas, med änden mot botten. Fyll på vatten långsamt tills sensorn slår om till *OK*. Mät vattendjupet. Lägg till 3,5 mm, så får du ungefär vid vilket vattendjup i tanken som larmet går. Ritningen räknar med 29 mm, men det är en gissning.

**Sätt hållaren i locket.** Ställ flottörhållaren i det mindre hålet i höger halva, närmast boxen. Led flottörens sladd över locket till den högra stolpen och upp till boxen. Lämna så mycket slack att du kan lyfta ur flottörhållaren.

De två mindre hålen i locket är lika stora. Du kan byta plats på propp och flottör.

## 9. Stäng boxen

1. Lägg lampans sladd, flottörens sladd och matningskabeln i urtagen i lådans nederände.
2. Dra ett buntband genom de yttre hålen i botten och runt kablarna. Det avlastar kopplingarna om någon rycker i en sladd.
3. Tryck på locket.
4. Låt matningskabeln hänga i en båge under boxen innan den går till laddaren. Då droppar eventuellt vatten av i bågens lägsta punkt.

## 10. Prova med vatten

Gör ett prov med bara vatten innan du planterar.

1. Ta ur proppen och häll i vatten genom påfyllningshålet. **Fyll till 4 cm djup**, det är ungefär 1,6 liter i en tom tank.
2. Mät djupet med en mätsticka: ett grillspett eller en glasspinne med ett streck vid 4 cm. Stick ner den genom påfyllningshålet till botten.
3. Sensorn "Låg vattennivå" ska visa *OK*.
4. Lyft ur flottörhållaren. Efter fem sekunder ska sensorn visa *Problem*. Har du satt upp vattenlarmet kommer notisen efter den väntetid du valde.
5. Låt stå en timme och titta efter läckor och att fötterna står stadigt.

### Nivåer i tanken

Måtten är vattendjup mitt i tanken, där mätstickan når botten. Volymerna är uträknade från ritningen och är ungefärliga.

| Nivå | Djup | Vad som händer |
|---|---|---|
| Högsta nivå | 43 mm | Fyll aldrig högre. Lockets kant börjar vid cirka 46 mm. |
| **Full tank** | **40 mm** | Cirka 1,6 liter. Insatsernas nedre halva står i vattnet. |
| Larm | cirka 29 mm | Flottören larmar. Drygt en liter är kvar. |
| Insatsernas botten | 19 mm | Under den här nivån är det bara vekarna som når vattnet. |
| Tom | 0 mm | Vekarna ligger på botten och suger upp det sista. |

Mellan full tank och larm går det åt ungefär en halv liter. När larmet går finns alltså en reserv kvar. Larmet betyder "fyll på inom några dagar", inte "plantorna torkar nu".

## 11. Gör vekarna

Veken är ett flätat snöre i polyester eller nylon. Den suger upp vatten till insatsen när vattnet har sjunkit under insatsens botten.

Varje tråg har två hål i botten och den runda krukan har ett hål i mitten. Räkna med en veke per hål i trågen och två vekar genom hålet i den runda krukan. Fyra tråg behöver alltså åtta vekar och två runda krukor fyra.

1. **Tvätta snöret** i varmt vatten med diskmedel och skölj väl. Nytt snöre har ofta en hinna som stöter bort vatten.
2. Klipp **bitar på 15 cm**, en per veke.
3. **Prova en veke.** Häng den med ena änden i ett glas vatten. Efter en timme ska den vara blöt minst 5 cm ovanför vattenytan. Är den torr: tvätta igen, eller byt till ett annat snöre.
4. Trä veken genom hålet i insatsens botten. Slå en knut på insidan, så att ungefär 5 cm blir kvar i insatsen och 10 cm hänger ner. Hålet är 8 mm. Glider knuten igenom: slå en dubbel knut.
5. Lägg biten i insatsen utmed botten och en bit upp längs väggen.

Den nedhängande delen ska ligga några centimeter på tankens botten. Då når veken vattnet ända tills tanken är tom.

| | |
|---|---|
| ![Tråg](../cad/img/insert_trough.png) Tråg | ![Rund kruka](../cad/img/insert_round.png) Rund kruka på platta |

## 12. Plantera

**Substrat.** Använd kokosfiber, gärna blandad med en fjärdedel perlit. Blötlägg kokosfibern först. Vanlig blomjord fungerar sämre: den blir kompakt och sur när den står blött. Ett tråg rymmer ungefär 1,4 dl substrat och en rund kruka ungefär 2,6 dl.

**Håll kvar substratet.** Insatsernas slitsar är 2 mm breda, och löst substrat kan rinna ut i tanken. Klä insatsens insida med en bit tunn fiberduk, eller använd färdiga odlingspluggar som du ställer ovanpå veken. Det här är inte provat, så prova med en insats först.

1. Fyll insatsen med fuktigt substrat runt veken, upp till ungefär en centimeter under kanten. Veken ska ligga inne i substratet, inte utmed kanten.
2. Så enligt fröpåsen. I ett tråg får två eller tre plantor plats på rad. I den runda krukan får en stor planta plats, eller tre till fyra små. Lägg tre till fem frön på varje ställe. Basilika gror i ljus: tryck fast fröna mot ytan och täck dem inte.
3. Ställ insatserna i locket. De vilar på öppningens sneda kant, och kragen sticker upp 2 cm över locket. Två tråg ställs med de raka kanterna mot varandra. Trågen är likadana, vänd det ena ett halvt varv.
4. **Vattna varje insats en gång ovanifrån**, ungefär en halv deciliter i ett tråg och en deciliter i en rund kruka. Det ger kontakt mellan substratet och veken. Efter det sköter systemet sig självt.
5. Välj läget **Normal** och sänk lampan så långt det går.

Gallra när fröna har grott. Spara den kraftigaste plantan på varje ställe.

**Byta insatser.** Två tråg och en rund kruka passar i samma öppning. Lyft insatsen rakt upp och ställ ner den andra sorten. Vekarna följer med insatsen.

**Tomma öppningar** släpper in ljus i tanken, och ljus ger alger. Det ska alltid sitta insatser i båda öppningarna. Täck de insatser du inte använder med en bit tejp eller folie.

**Vad ska du odla?** Basilika, persilja, koriander, mynta, gräslök och plocksallat trivs i fuktigt substrat. Rosmarin, timjan och salvia vill ha det torrare och är svårare att lyckas med här.

## Vatten och näring

- **Vatten:** vanligt kranvatten, rumstempererat.
- **Näring:** kokosfiber innehåller ingen näring. Börja ge näring när plantorna har fått sina första riktiga blad, alltså det andra bladparet. Börja med halva dosen som flaskan anger för hydrokultur, och gå upp till hel dos efter ett par veckor.
- **Blanda näringen i kannan**, inte i tanken.
- **När larmet går:** fyll på till 4 cm igen. Det är ungefär en halv liter.
- **Byt allt vatten var fjärde vecka**, eller tidigare om det luktar eller är grumligt. Näringssalter samlas annars i tanken.

Hur ofta du behöver fylla på vet vi inte än. Små plantor dricker lite. Fullvuxna örter kan tillsammans dricka flera deciliter om dagen.

Blir substratet för blött, till exempel om det blir grönt på ytan: fyll bara till 3–3,5 cm.

### Så byter du vatten

Formen kan inte lyftas rakt upp. Stolpfötternas läppar ligger under formens kant, ovanför handtagens gångjärn. Gör så här:

1. Dra ur laddaren.
2. Lyft ur flottörhållaren och låt den hänga i sin sladd.
3. Lyft de två stolparna rakt upp ur fötterna, med lampan och boxen kvar på stolparna. Lägg ner dem. Stolpkragarna blir liggande på locket, ta bort dem.
4. Lyft lockhalvorna rakt upp, höger halva först, med insatserna kvar. Ställ dem på en bricka. Halvan står på sin sarg, så insatserna hänger fritt och vilar inte på sina vekar.
5. Har du låst fötterna med buntband: klipp av buntbanden. Dra ut fötterna åt sidorna.
6. Töm och skölj formen. Sätt ihop allt i omvänd ordning, se [steg 3](#3-sätt-stolpfötterna-på-formen) och [steg 4](#4-lägg-på-locket-och-sätt-i-stolparna).

Vill du slippa plocka isär: lyft ur insatserna och sug upp vattnet med en svamp genom öppningarna.

## Lampans höjd och odlingslägen

Lossa M4-skruvarna ett halvt varv, flytta lampan och dra åt igen. Dra åt tills fästet inte glider, inte hårdare. Plasten kan spricka.

- **När fröna gror:** så lågt det går. Med boxen 5 cm över stolpkragen blir det ungefär 16 cm över locket, alltså 14 cm över insatsernas kragar.
- **När plantorna växer:** håll 10–20 cm mellan lampan och plantornas toppar. Flytta upp lampan efter hand. Med 40 cm långa stolpar når den som högst cirka 33 cm över locket.

| Tecken | Betyder | Gör så här |
|---|---|---|
| Långa, bleka och rangliga plantor | För lite ljus | Sänk lampan, eller öka ljusstyrkan eller tiden |
| Bleka eller torra bladspetsar närmast lampan | För nära | Höj lampan |
| Örterna växer fortare än du hinner äta | – | Byt till Slow Mode |

Höjderna är tumregler för svaga LED-lister. Prova dig fram med din lampa.

**Lägena** byter du på dashboarden eller under enheten i Home Assistant:

- **Normal:** full ljusstyrka och lång dag. För sådd och tillväxt.
- **Slow Mode:** svagare ljus och kortare dag. Örterna växer långsammare och dricker mindre. Bra när du reser bort.
- **Av:** lampan är släckt och schemat pausat. Använd det när du rengör eller när tanken är tom.

## Skötsel

| Hur ofta | Vad |
|---|---|
| Varje vecka | Titta till plantorna och skörda. Nyp av toppen strax ovanför ett bladpar, så blir plantan buskigare. |
| När larmet går | Fyll på till 4 cm. |
| Var fjärde vecka | Byt vatten och skölj formen. Lyft flottören och känn att den rör sig fritt. Klipp bort rötter som har vuxit runt den. |
| Mellan odlingarna | Diska form, lock och insatser. Byt vekar, eller tvätta de gamla. |

**Rengöring:**

- Formen diskar du som vanligt. Kalkränder går bort med ättika eller citronsyra.
- **Använd inte klorin** i formen. Klor kan ge frätgropar i rostfritt stål.
- **Diska de utskrivna delarna för hand** i ljummet vatten. PETG mjuknar i diskmaskinen.

De utskrivna delarna är inte livsmedelsgodkända. De har kontakt med vatten och rötter, inte med det du äter. Skölj örterna som vanligt.

## Felsökning

| Problem | Trolig orsak | Gör så här |
|---|---|---|
| Substratet är torrt fast det finns vatten | Veken har ingen kontakt med substratet, eller suger dåligt | Vattna en gång ovanifrån. Hjälper inte det: byt veke, eller dra en veke till genom samma hål. |
| Substratet är dyblött eller grönt på ytan | För hög vattennivå | Fyll bara till 3–3,5 cm. |
| Alger i tanken | Ljus kommer in | Kontrollera lockets skarv, proppen och att det sitter insatser i båda öppningarna. Skriv ut locket och insatserna i mörk plast. |
| Larmet går fast det finns vatten | Flottören har fastnat i rötter eller kalk, eller en ledare har lossnat | Lyft ur flottörhållaren och känn på flottören. Kontrollera kopplingen i boxen. En avbruten ledare visas som låg nivå. |
| Larmet går aldrig | Brytaren slår åt fel håll | Se [steg 8](#8-montera-flottörbrytaren). |
| Larmet går för tidigt eller för sent | Brytaren sitter på en annan höjd än ritningen räknar med | Mät enligt steg 8. Höj eller sänk brytaren med `float_drop` i `config.scad` och skriv ut en ny flottörhållare. |
| Locket vickar, eller sargen står på bänken | Formen står lägre än ritningen räknar med, eller bänken är ojämn | Locket ska vila på formens kant. Sätt tunna halkskydd under stolpfötternas tungor, det lyfter formen. Eller öka `skirt_floor_gap` i `config.scad` och skriv ut locket igen. |
| Locket går inte ner över stolpfötterna | Stolpfötterna står inte mitt på kortsidorna | Skjut fötterna i sidled tills de står mitt för urtagen. |
| En insats vickar eller sitter högre än de andra | Skräp på öppningens sneda kant, eller för trång passning | Torka rent kanten. Hjälper inte det: öka `insert_gap` i `config.scad` och skriv ut insatsen igen. |
| Höger lockhalva går inte att lyfta av | Elektronikboxen sitter för lågt, så stolpkragen tar i den | Lyft stolparna ur fötterna först, se [Så byter du vatten](#så-byter-du-vatten). Eller flytta upp boxen. |
| Lampfästet glider ner | Klämringen är för stor för stolpen | Linda ett varv tejp runt stolpen där fästet ska sitta. |
| Stolparna vickar | Foten har glidit ut, eller stolpen sitter löst i röret | Skjut in foten och lås den med buntband runt handtaget. Linda tejp runt stolpens nederdel. |
| Skenan går inte ner i stolpfoten | Skenan är grövre än ritningen räknar med, eller det sitter en grad kvar efter sågningen | Fila bort graden. Hjälper inte det: mät skenan, rätta `rail_long` och `rail_short` i `config.scad` och skriv ut stolpfötterna igen. |
| Små flugor runt plantorna | Sorgmyggor, de trivs i blött substrat | Täck ytan med ett tunt lager perlit eller sand. Sätt upp gula klisterskivor. |
| Vit beläggning på substratet | Näringssalter | Byt vatten och ge halv dos en tid. |
| Lampan lyser inte eller flimrar | Kopplingen | Se [felsökningen i kopplingsschemat](WIRING.md#felsökning). |

## Säkerhet

- Allt går på 5 volt. Laddaren är den enda delen med nätspänning. Sätt den i ett uttag en bit från diskhon.
- Boxen ska sitta med kabelöppningen nedåt, och matningskabeln ska hänga i en båge under den.
- Dra ur laddaren innan du byter vatten eller öppnar boxen.
