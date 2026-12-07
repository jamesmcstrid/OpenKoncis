# Kopplingsschema

Här står hur elektroniken kopplas ihop. Lampan är LED-remsor på 12 volt som får sin ström från ett nätaggregat. ESP32-kortet går på 5 volt och får dem genom en liten spänningsomvandlare. Du behöver aldrig röra nätspänning.

Har du remsor på 24 volt kopplar du på samma sätt, se [12 V, 24 V eller 5 V](#12-v-24-v-eller-5-v).

Bygget har fem delar: ESP32-kortet, en MOSFET-modul som dimrar lampan, spänningsomvandlaren, LED-remsorna och flottörbrytaren i locket.

> **Läs det här först**
>
> 1. **12 V får aldrig nå ESP32-kortet.** Varken `5V`-pinnen eller någon GPIO-pinne. Kortet går sönder direkt. Det är bara spänningsomvandlarens utgång som ska gå till ESP32.
> 2. **Mät omvandlarens utgång innan du kopplar in ESP32.** Den ska visa 5,0 V. Det gäller också omvandlare med fast utgång.
> 3. **Mata aldrig ESP32-kortet från två håll samtidigt.** Dra ur nätaggregatet innan du ansluter kortet till datorn med USB-C.
> 4. **Lampans ström ska inte gå genom ESP32-kortet.** Lampan drar ungefär 1 A. Den får sin ström direkt från nätaggregatet, via MOSFET-modulen.
> 5. **En GPIO-pinne tål bara 3,3 V.** Koppla aldrig 5 V eller 12 V till en GPIO-pinne.

## Översikt

```mermaid
flowchart LR
    PSU["Nätaggregat<br/>12 V, minst 2 A"]

    subgraph BOX["Elektronikbox"]
        direction TB
        WP(["Wago: +12 V"])
        WG(["Wago: GND"])
        BUCK["Spänningsomvandlare<br/>12 V till 5 V"]
        ESP["ESP32 NodeMCU<br/>WROOM-32"]
        FET["MOSFET-modul<br/>D4184"]
    end

    LED["LED-remsor<br/>12 V, på lampskenan"]
    FLOAT["Flottörbrytare<br/>i locket"]

    PSU -- "+12 V" --> WP
    PSU -- "GND" --> WG
    WP -- "till IN+" --> BUCK
    WG -- "till IN-" --> BUCK
    BUCK -- "OUT+ till 5V-pinnen" --> ESP
    BUCK -- "OUT- till GND" --> ESP
    WP -- "till VIN+" --> FET
    WG -- "till VIN-" --> FET
    ESP -- "GPIO25 till TRIG/PWM" --> FET
    FET -- "OUT+ till remsornas plus" --> LED
    FET -- "OUT- till remsornas minus" --> LED
    ESP -- "GPIO26" --> FLOAT
    FLOAT -- "GND" --> ESP
```

Strömmen delar sig i de två Wago-klämmorna: en gren till spänningsomvandlaren och en till lampan. Omvandlaren gör om 12 V till 5 V åt ESP32-kortet. MOSFET-modulen bryter lampans minusledare tusen gånger per sekund. Ju längre den är sluten varje gång, desto starkare lyser lampan.

Jorden är gemensam: nätaggregatets minus, omvandlarens minus, MOSFET-modulens `VIN-` och ESP32:ans `GND` sitter alla ihop. Utan gemensam jord har dimmersignalen inget att jämföra med, och lampan flimrar eller lyser inte alls.

## Pinnar på ESP32-kortet

| Funktion | Pinne | Märkning på kortet | Kopplas till |
|---|---|---|---|
| Dimmersignal till lampan | GPIO25 | `D25`, `G25` eller `IO25` | `TRIG/PWM` på MOSFET-modulen |
| Flottörbrytare | GPIO26 | `D26`, `G26` eller `IO26` | Flottörens ena ledare |
| Jord till flottören | GND | `GND` | Flottörens andra ledare |
| Matning in | 5 V | `5V`, `VIN` eller `V5` | Spänningsomvandlarens `OUT+` |
| Jord | GND | `GND` | Spänningsomvandlarens `OUT-` |
| Inbyggd lysdiod | GPIO2 | (sitter på kortet) | Används som statuslampa |
| Reserverad: I2C SDA | GPIO21 | `D21` | Framtida sensor |
| Reserverad: I2C SCL | GPIO22 | `D22` | Framtida sensor |
| Reserverad: tryckknapp | GPIO27 | `D27` | Valfri knapp mot GND |

Pinnarna är valda för att inte störa uppstarten. Vill du byta: ändra under `substitutions` överst i [`esphome/openkoncis.yaml`](../esphome/openkoncis.yaml). Undvik GPIO0, 2, 5, 12 och 15 (styr uppstarten), GPIO6–11 (flashminnet) och GPIO34–39 (bara ingångar, utan pull-up).

Flottören har ingen polaritet. Det spelar ingen roll vilken ledare som går till GPIO26 och vilken som går till GND. Pull-up-motståndet finns inbyggt i ESP32 och slås på av konfigurationen.

## Anslutningar på MOSFET-modulen (D4184)

| Anslutning | Typ | Kopplas till |
|---|---|---|
| `VIN+` | Skruvplint | Wago +12 V |
| `VIN-` | Skruvplint | Wago GND |
| `OUT+` | Skruvplint | Lampkabelns plusledare |
| `OUT-` | Skruvplint | Lampkabelns minusledare |
| `TRIG/PWM` | Lödhål | GPIO25 på ESP32 |
| `GND` (bredvid `TRIG/PWM`) | Lödhål | Behövs inte, se nedan |

`GND` vid signalingången sitter ihop med `VIN-` på kortet. ESP32:ans jord går genom spänningsomvandlaren till samma Wago-klämma som `VIN-`, så den gemensamma jorden finns redan på plats. Du behöver alltså bara löda **en** ledare: den till `TRIG/PWM`. Löd gärna dit ett stift i stället, så kan du använda en vanlig Dupont-kabel.

Märkningen skiljer sig mellan tillverkare. Titta på ditt kort: signalingången kan heta `PWM`, `TRIG` eller `IN`, och vissa kort har skruvplintar överallt.

D4184-modulen har normalt ett motstånd som håller lampan släckt medan ESP32 startar. Blinkar lampan ändå till vid uppstart: löd ett motstånd på 10 kΩ mellan `TRIG/PWM` och `GND` på modulen.

## Koppla steg för steg

Du behöver: avbitare eller skaltång, en liten skruvmejsel, lödkolv och en multimeter.

Korten ska till slut ligga i elektronikboxen. Lägg dem där innan du kopplar, se [steg 1 i monteringsguiden](ASSEMBLY.md#1-koppla-elektroniken-i-boxen).

**1. Flasha ESP32 först.** Det är enklast medan kortet ligger löst på bordet, med bara USB-C-kabeln i. Se [README](../README.md#3-flasha-esp32).

**2. Klipp LED-remsorna.** Klipp två bitar på högst 25 cm. Klipp bara i de märkta klippställena, mitt i kopparplattorna. På remsor för 12 V sitter de oftast var 2,5:e eller var 5:e centimeter.

**3. Löd lampkabeln på remsorna.** Lampkabeln är en tvåledare på ungefär 70 cm. Den ska räcka från lampan ner till boxen.

- Lägg de två remsorna bredvid varandra med plattorna åt samma håll. Plattorna är märkta `+` (eller `12V`) och `-` (eller `GND`).
- Löd en kort trådbit från plus på den ena remsan till plus på den andra, och likadant mellan minus. Remsorna blir då parallellkopplade.
- Löd lampkabelns ena ledare på plus och den andra på minus, på en av remsorna. Märk plusledarens andra ände med en tejpbit.

Vill du inte löda finns skarvklämmor för 10 mm breda remsor med två ledare. De fungerar bara på remsor utan silikonhölje.

**4. Ta reda på plus och minus på matningskabeln.** Enklast är en DC-kontakt med skruvplint som passar nätaggregatets kontakt (oftast 5,5 × 2,1 mm). Den är märkt `+` och `-`. Skruva fast två ledare på ungefär 15 cm i den, röd i plus och svart i minus. Sätt i nätaggregatet och mät mellan ledarna. Visar multimetern ungefär +12 V sitter den röda mätsladden på plus. Dra ur nätaggregatet igen.

Utan sådan kontakt: klipp av nätaggregatets kontakt, skala ledarna och mät på samma sätt.

**5. Prova spänningsomvandlaren för sig.** Koppla nätaggregatets plus till omvandlarens `IN+` och minus till `IN-`. Sätt i nätaggregatet och mät mellan `OUT+` och `OUT-`. Är omvandlaren ställbar: vrid på den lilla skruven tills multimetern visar 5,0 V. Har den fast utgång ska den visa mellan 4,9 och 5,2 V. Dra ur nätaggregatet. **Koppla aldrig in ESP32 innan du har mätt.**

**6. Koppla matningen till Wago-klämmorna.** Nätaggregatet ska vara urdraget.

- Wago +12 V (3 poler): matningskabelns plus, en ledare till MOSFET-modulens `VIN+`, en ledare till omvandlarens `IN+`.
- Wago GND (3 poler): matningskabelns minus, en ledare till `VIN-`, en ledare till omvandlarens `IN-`.

Använd kopplingstråd på minst 0,5 mm² mellan Wago-klämmorna och MOSFET-modulen. Där går lampans ström, och Dupont-kablar är för klena för den.

**7. Koppla omvandlaren till ESP32.** `OUT+` till ESP32:ans `5V`-pinne och `OUT-` till `GND`. Här räcker Dupont-kablar: klipp av ena kontakten, löd den änden på omvandlaren och sätt den andra kontakten på stiftet.

**8. Koppla lampan till MOSFET-modulen.** Lampkabelns plus till `OUT+`, minus till `OUT-`.

**9. Koppla dimmersignalen.** GPIO25 på ESP32 till `TRIG/PWM` på MOSFET-modulen.

**10. Koppla flottören.** Den ena ledaren till GPIO26, den andra till en ledig `GND` på ESP32. Flottörens ledare har sällan kontakter. Skarva dem mot var sin Dupont-kabel med två små Wago-klämmor (2 poler).

**11. Kontrollera innan du stänger boxen.**

- Inga blanka ledare får kunna nudda varandra. Omvandlaren och MOSFET-modulen har blanka lödpunkter på undersidan: sätt skumtejp under dem.
- Dra lätt i varje ledare. Den ska sitta.
- Sätt i nätaggregatet. ESP32:ans lysdiod ska blinka en stund och sedan slockna när kortet har anslutit till WiFi.
- Tänd lampan från Home Assistant och dra i dimmern. Lyser den inte: dra ur nätaggregatet och byt plats på ledarna i `OUT+` och `OUT-`.
- Lyft flottören med fingret. Sensorn "Låg vattennivå" ska byta läge efter fem sekunder.

Låt inte remsorna lysa på full styrka mer än någon minut innan de sitter på lampskenan.

## 12 V, 24 V eller 5 V

Kopplingen ovan gäller remsor på **12 V**. Remsor på 12 V går att klippa i korta steg, och alla små spänningsomvandlare klarar 12 V.

### 24 V

Remsor på 24 V kopplas på precis samma sätt. Tre saker skiljer:

- **Nätaggregatet** ska ge 24 V och minst 1 A.
- **Spänningsomvandlaren måste tåla 24 V in.** Mini360 gör det inte, den tål högst 23 V. MP1584 (högst 28 V) och LM2596 (högst 40 V) fungerar.
- **Klippställena sitter glesare**, oftast var 5:e eller var 10:e centimeter. Kontrollera att du kan få bitar på 20–25 cm.

### 5 V

Det finns LED-remsor på 5 V. Då behövs ingen spänningsomvandlare, och en USB-laddare på minst 2 A räcker till allt. Nackdelen är ljuset: en USB-laddare ger högst 10 W, och enkla 5 V-remsor är svagare än remsor gjorda för odling.

```mermaid
flowchart LR
    PSU["USB-laddare<br/>5 V, minst 2 A"]

    subgraph BOX["Elektronikbox"]
        direction TB
        WP(["Wago: +5 V"])
        WG(["Wago: GND"])
        ESP["ESP32 NodeMCU<br/>WROOM-32"]
        FET["MOSFET-modul<br/>D4184"]
    end

    LED["LED-remsor<br/>5 V"]

    PSU -- "+5 V" --> WP
    PSU -- "GND" --> WG
    WP -- "till 5V-pinnen" --> ESP
    WG -- "till GND" --> ESP
    WP -- "till VIN+" --> FET
    WG -- "till VIN-" --> FET
    ESP -- "GPIO25 till TRIG/PWM" --> FET
    FET -- "OUT+ och OUT-" --> LED
```

Som matningskabel fungerar en USB-kabel som du klipper av. Rött brukar vara plus och svart minus, men mät. Wago +5 V får tre ledare: matningskabelns plus, en ledare till `VIN+` och en Dupont-kabel till ESP32:ans `5V`. Wago GND kopplas på samma sätt. Dupont-kablar är tunna: skala 15 mm och vik den skalade änden dubbel innan du sätter den i Wago-klämman.

### Säkring

Sätt gärna en säkring på 3 A på plusledaren från nätaggregatet. En USB-laddare begränsar strömmen själv, men det gör inte alla nätaggregat.

### Vilken MOSFET-modul?

| Modul | 12 eller 24 V | 5 V | Kommentar |
|---|---|---|---|
| **D4184** (två transistorer, ingen optokopplare) | Ja | Ja | Rekommenderas. Fungerar direkt mot 3,3 V från ESP32. |
| **LR7843 med optokopplare** | Ja | **Nej** | Behöver minst 6 V på lastsidan, helst 9 V eller mer. Vid 5 V öppnar transistorn inte ordentligt. Håll PWM-frekvensen vid 1000 Hz. |

## Säkerhet

- **Bara klenspänning.** Bygget använder 12 V (eller 24 V) och 5 V likström. Öppna aldrig nätaggregatet och bygg inte om något på nätsidan.
- **Använd ett CE-märkt nätaggregat** från en butik du litar på. Billiga omärkta nätaggregat är den största risken i hela bygget.
- **Håll elektroniken torr.** Sätt boxen på stolpen, ovanför tanken. Låt varje sladd hänga i en liten båge nedanför boxen innan den går in, så att vatten droppar av i stället för att följa sladden in.
- **Tanken, stolparna och lampskenan är av metall och leder ström.** Inga blanka ledare får ligga mot dem. Sätt eltejp över lödningarna på LED-remsorna. Flottören är helt inkapslad och har bara 3,3 V över sig.
- **Nätaggregatet ska sitta i ett uttag där det inte kan stänka vatten.**
- **Känn på MOSFET-modulen** efter en timme på full ljusstyrka. Den ska vara ljummen på sin höjd. Är den het är något fel kopplat.

## Felsökning

| Det här händer | Trolig orsak | Gör så här |
|---|---|---|
| Lampan lyser inte alls | Plus och minus förväxlade på lampkabeln | Byt plats på ledarna i `OUT+` och `OUT-`. |
| | Dimmersignalen saknas | Kontrollera ledaren mellan GPIO25 och `TRIG/PWM`. |
| Bara den ena remsan lyser | En lödning mellan remsorna har släppt | Löd om trådbitarna mellan remsornas plus och minus. |
| Lampan lyser för fullt och går inte att dimra | Lampan är kopplad direkt till matningen | Lampans minus ska gå till `OUT-`, inte till Wago GND. |
| Lampan flimrar eller lyser svagt | Ingen gemensam jord | Omvandlarens `IN-` och modulens `VIN-` ska sitta i samma Wago-klämma, och omvandlarens `OUT-` ska gå till ESP32:ans `GND`. |
| | LR7843-modul vid 5 V | Byt till D4184. |
| ESP32 startar om när lampan tänds | Nätaggregatet orkar inte | Byt till ett nätaggregat på minst 2 A. Prova även en kortare eller grövre matningskabel. |
| ESP32 startar inte alls | Omvandlaren ger fel spänning, eller plus och minus är förväxlade på den | Dra ur nätaggregatet. Ta loss ESP32 och mät omvandlarens utgång, den ska visa 5,0 V. |
| Ränder i bilden när du filmar lampan | PWM-frekvensen krockar med kameran | Höj `pwm_frequency` till `4880Hz` eller `19531Hz` i konfigurationen. |
| "Låg vattennivå" visar tvärtom | Flottören sluter åt andra hållet | Sätt `float_inverted: "true"` i konfigurationen, eller ta av låsringen och vänd flottören på stammen. |
| "Låg vattennivå" ändras aldrig | Ledare har lossnat | Mät mellan flottörens ledare och lyft flottören. Kretsen ska växla mellan sluten och bruten. |
| LED-remsan har tre eller fler plattor i varje klippställe | Flera kanaler, till exempel vitt och rött var för sig | Vanligast är en gemensam plusledare och en minusledare per kanal. Då kan du koppla ihop minusledarna till `OUT-`, så dimras allt tillsammans. Mät dig fram innan du kopplar. För separat styrning behövs en MOSFET-modul och en GPIO-pinne per kanal. Enklast är att köpa en remsa med två ledare. |
| Datorn hittar inte kortet | Laddkabel utan dataledare, eller drivrutin saknas | Byt USB-C-kabel. Installera CH340-drivrutinen om datorn inte har den. |
