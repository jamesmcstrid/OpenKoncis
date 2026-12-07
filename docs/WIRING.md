# Kopplingsschema

Här står hur elektroniken kopplas ihop. Allt går på 5 volt från en vanlig USB-laddare. Du behöver aldrig röra nätspänning.

Grundbygget har fyra delar: ESP32-kortet, en MOSFET-modul som dimrar lampan, LED-lampan och flottörbrytaren i locket.

> **Läs det här först**
>
> 1. **Mata aldrig ESP32-kortet från två håll samtidigt.** Dra ur USB-laddaren innan du ansluter kortet till datorn med USB-C.
> 2. **Lampans ström ska inte gå genom ESP32-kortet.** Lampan drar 1–2 A. Den får sin ström direkt från laddaren, via MOSFET-modulen.
> 3. **En GPIO-pinne tål bara 3,3 V.** Koppla aldrig 5 V eller 12 V till en GPIO-pinne.
> 4. **Har du en 12 V-lampa?** Läs avsnittet [5 V eller 12 V](#5-v-eller-12-v) innan du kopplar något.

## Översikt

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

    LED["LED-växtlampa<br/>5 V"]
    FLOAT["Flottörbrytare<br/>i locket"]

    PSU -- "+5 V" --> WP
    PSU -- "GND" --> WG
    WP -- "till 5V-pinnen" --> ESP
    WG -- "till GND" --> ESP
    WP -- "till VIN+" --> FET
    WG -- "till VIN-" --> FET
    ESP -- "GPIO25 till TRIG/PWM" --> FET
    FET -- "OUT+ till lampans plus" --> LED
    FET -- "OUT- till lampans minus" --> LED
    ESP -- "GPIO26" --> FLOAT
    FLOAT -- "GND" --> ESP
```

Strömmen delar sig i de två Wago-klämmorna: en gren till ESP32-kortet och en till lampan. MOSFET-modulen bryter lampans minusledare tusen gånger per sekund. Ju längre den är sluten varje gång, desto starkare lyser lampan.

## Pinnar på ESP32-kortet

| Funktion | Pinne | Märkning på kortet | Kopplas till |
|---|---|---|---|
| Dimmersignal till lampan | GPIO25 | `D25`, `G25` eller `IO25` | `TRIG/PWM` på MOSFET-modulen |
| Flottörbrytare | GPIO26 | `D26`, `G26` eller `IO26` | Flottörens ena ledare |
| Jord till flottören | GND | `GND` | Flottörens andra ledare |
| Matning in | 5 V | `5V`, `VIN` eller `V5` | Wago +5 V |
| Jord | GND | `GND` | Wago GND |
| Inbyggd lysdiod | GPIO2 | (sitter på kortet) | Används som statuslampa |
| Reserverad: I2C SDA | GPIO21 | `D21` | Framtida sensor |
| Reserverad: I2C SCL | GPIO22 | `D22` | Framtida sensor |
| Reserverad: tryckknapp | GPIO27 | `D27` | Valfri knapp mot GND |

Pinnarna är valda för att inte störa uppstarten. Vill du byta: ändra under `substitutions` överst i [`esphome/openkoncis.yaml`](../esphome/openkoncis.yaml). Undvik GPIO0, 2, 5, 12 och 15 (styr uppstarten), GPIO6–11 (flashminnet) och GPIO34–39 (bara ingångar, utan pull-up).

Flottören har ingen polaritet. Det spelar ingen roll vilken ledare som går till GPIO26 och vilken som går till GND. Pull-up-motståndet finns inbyggt i ESP32 och slås på av konfigurationen.

## Anslutningar på MOSFET-modulen (D4184)

| Anslutning | Typ | Kopplas till |
|---|---|---|
| `VIN+` | Skruvplint | Wago +5 V |
| `VIN-` | Skruvplint | Wago GND |
| `OUT+` | Skruvplint | Lampans plusledare |
| `OUT-` | Skruvplint | Lampans minusledare |
| `TRIG/PWM` | Lödhål | GPIO25 på ESP32 |
| `GND` (bredvid `TRIG/PWM`) | Lödhål | Behövs inte, se nedan |

`GND` vid signalingången sitter ihop med `VIN-` på kortet. Eftersom både ESP32 och `VIN-` redan går till samma Wago-klämma finns den gemensamma jorden på plats. Du behöver alltså bara löda **en** ledare: den till `TRIG/PWM`. Löd gärna dit ett stift i stället, så kan du använda en vanlig Dupont-kabel.

Märkningen skiljer sig mellan tillverkare. Titta på ditt kort: signalingången kan heta `PWM`, `TRIG` eller `IN`, och vissa kort har skruvplintar överallt.

D4184-modulen har normalt ett motstånd som håller lampan släckt medan ESP32 startar. Blinkar lampan ändå till vid uppstart: löd ett motstånd på 10 kΩ mellan `TRIG/PWM` och `GND` på modulen.

## Koppla steg för steg

Du behöver: avbitare eller skaltång, en liten skruvmejsel, lödkolv för en lödpunkt och helst en multimeter.

Korten ska till slut ligga i elektronikboxen. Lägg dem där innan du kopplar, se [steg 1 i monteringsguiden](ASSEMBLY.md#1-koppla-elektroniken-i-boxen).

**1. Flasha ESP32 först.** Det är enklast medan kortet ligger löst på bordet, med bara USB-C-kabeln i. Se [README](../README.md#3-flasha-esp32).

**2. Klipp bort dosan på lampans sladd.** Klipp på båda sidor om timer- och dimmerdosan, tätt intill den, så blir sladdarna så långa som möjligt. Du får två delar:

- USB-kontakten med sladd. Den blir matningskabeln.
- LED-listen med sladd.

Skala 8–10 mm av ledarna i båda ändar.

**3. Ta reda på plus och minus på matningskabeln.** Sätt USB-kontakten i laddaren och mät mellan ledarna. Visar multimetern ungefär +5 V sitter den röda mätsladden på plus. Dra ur laddaren igen. Utan multimeter: rött brukar vara plus och svart minus, men lita inte blint på det.

**4. Ta reda på plus och minus på LED-listen.** Håll listens ledare mot matningskabelns ledare och sätt i laddaren en kort stund. Lyser den är plus mot plus. Lyser den inte: byt plats på ledarna. Enkla LED-lister på 5 V brukar tåla att vara felvända en kort stund, men håll testet till någon sekund. Dra ur laddaren.

Har listen **tre eller fler ledare** har den flera kanaler (till exempel vitt och rött var för sig). Då räcker inte en MOSFET-modul. Se [Felsökning](#felsökning).

**5. Koppla matningen till Wago-klämmorna.** Dra fortfarande ur laddaren.

- Wago +5 V (3 poler): matningskabelns plus, en ledare till `VIN+`, en Dupont-kabel till ESP32:ans `5V`.
- Wago GND (3 poler): matningskabelns minus, en ledare till `VIN-`, en Dupont-kabel till ESP32:ans `GND`.

Använd kopplingstråd på minst 0,5 mm² mellan Wago-klämmorna och MOSFET-modulen. Där går lampans ström, och Dupont-kablar är för klena för den.

Till ESP32 räcker Dupont-kablar. De är tunna: skala 15 mm och vik den skalade änden dubbel innan du sätter den i Wago-klämman, så sitter den säkert.

**6. Koppla lampan till MOSFET-modulen.** Plus till `OUT+`, minus till `OUT-`.

**7. Koppla dimmersignalen.** GPIO25 på ESP32 till `TRIG/PWM` på MOSFET-modulen.

**8. Koppla flottören.** Den ena ledaren till GPIO26, den andra till en ledig `GND` på ESP32. Flottörens ledare har sällan kontakter. Skarva dem mot var sin Dupont-kabel med två små Wago-klämmor (2 poler).

**9. Kontrollera innan du stänger boxen.**

- Inga blanka ledare får kunna nudda varandra.
- Dra lätt i varje ledare. Den ska sitta.
- Sätt i laddaren. ESP32:ans lysdiod ska blinka en stund och sedan slockna när kortet har anslutit till WiFi.
- Tänd lampan från Home Assistant och dra i dimmern.
- Lyft flottören med fingret. Sensorn "Låg vattennivå" ska byta läge efter fem sekunder.

## 5 V eller 12 V

Grundbygget använder en lampa för **5 V**. Då kan allt dela på en USB-laddare, och ingenting i bygget kan skada ESP32-kortet.

Många längre växtlampor och LED-lister går på **12 V**. Det fungerar också, men kräver tre saker.

**1. 12 V får aldrig nå ESP32-kortet.** Varken `5V`-pinnen eller någon GPIO-pinne. Kortets spänningsregulator blir för varm och kortet går sönder. Sätt en liten spänningsomvandlare (buck-omvandlare, 12 V till 5 V, till exempel Mini360 eller MP1584) mellan nätaggregatet och ESP32:ans `5V`-pinne. Ställ in omvandlaren på 5,0 V och mät **innan** du ansluter den till ESP32.

**2. Jorden måste vara gemensam.** Nätaggregatets minus, omvandlarens minus, MOSFET-modulens `VIN-` och ESP32:ans `GND` ska alla sitta ihop. Utan gemensam jord har dimmersignalen inget att jämföra med, och lampan flimrar eller lyser inte alls.

**3. MOSFET-modulen bryter lampans minus, aldrig plus.** Lampans plus går direkt till 12 V via `OUT+`.

```mermaid
flowchart LR
    PSU["Nätaggregat<br/>12 V"]

    subgraph BOX["Elektronikbox"]
        direction TB
        BUCK["Spänningsomvandlare<br/>12 V till 5 V"]
        ESP["ESP32 NodeMCU<br/>WROOM-32"]
        FET["MOSFET-modul"]
    end

    LED["LED-växtlampa<br/>12 V"]

    PSU -- "+12 V" --> FET
    PSU -- "+12 V" --> BUCK
    PSU -- "GND (gemensam)" --> FET
    PSU -- "GND (gemensam)" --> BUCK
    BUCK -- "+5 V till 5V-pinnen" --> ESP
    BUCK -- "GND" --> ESP
    ESP -- "GPIO25 till TRIG/PWM" --> FET
    FET -- "OUT+ och OUT-" --> LED
```

Sätt gärna en säkring på 3 A på plusledaren från ett 12 V-aggregat. En USB-laddare begränsar strömmen själv, men det gör inte alla nätaggregat.

### Vilken MOSFET-modul?

| Modul | 5 V-lampa | 12 V-lampa | Kommentar |
|---|---|---|---|
| **D4184** (två transistorer, ingen optokopplare) | Ja | Ja | Rekommenderas. Fungerar direkt mot 3,3 V från ESP32. |
| **LR7843 med optokopplare** | **Nej** | Ja | Behöver minst 6 V på lastsidan, helst 9 V eller mer. Vid 5 V öppnar transistorn inte ordentligt. Håll PWM-frekvensen vid 1000 Hz. |

LR7843-modulen står ofta som alternativ i byggbeskrivningar, men den passar inte grundbygget på 5 V.

## Säkerhet

- **Bara klenspänning.** Bygget använder 5 V (eller 12 V) likström. Öppna aldrig laddaren och bygg inte om något på nätsidan.
- **Använd en CE-märkt laddare** på minst 2 A från en butik du litar på. Billiga omärkta laddare är den största risken i hela bygget.
- **Håll elektroniken torr.** Sätt boxen på stolpen, ovanför tanken. Låt varje sladd hänga i en liten båge nedanför boxen innan den går in, så att vatten droppar av i stället för att följa sladden in.
- **Tanken är av metall och leder ström.** Inga blanka ledare får ligga mot den. Flottören är helt inkapslad och har bara 3,3 V över sig.
- **Laddaren ska sitta i ett uttag där det inte kan stänka vatten.**
- **Känn på MOSFET-modulen** efter en timme på full ljusstyrka. Den ska vara ljummen på sin höjd. Är den het är något fel kopplat.

## Felsökning

| Det här händer | Trolig orsak | Gör så här |
|---|---|---|
| Lampan lyser inte alls | Plus och minus förväxlade på lampan | Byt plats på ledarna i `OUT+` och `OUT-`. |
| | Dimmersignalen saknas | Kontrollera ledaren mellan GPIO25 och `TRIG/PWM`. |
| Lampan lyser för fullt och går inte att dimra | Lampan är kopplad direkt till matningen | Lampans minus ska gå till `OUT-`, inte till Wago GND. |
| Lampan flimrar eller lyser svagt | Ingen gemensam jord | ESP32:ans `GND` och modulens `VIN-` ska sitta i samma Wago-klämma. |
| | LR7843-modul vid 5 V | Byt till D4184. |
| ESP32 startar om när lampan tänds | Laddaren orkar inte | Byt till en laddare på minst 2 A. Prova även en kortare eller grövre matningskabel. |
| Ränder i bilden när du filmar lampan | PWM-frekvensen krockar med kameran | Höj `pwm_frequency` till `4880Hz` eller `19531Hz` i konfigurationen. |
| "Låg vattennivå" visar tvärtom | Flottören sluter åt andra hållet | Sätt `float_inverted: "true"` i konfigurationen, eller ta av låsringen och vänd flottören på stammen. |
| "Låg vattennivå" ändras aldrig | Ledare har lossnat | Mät mellan flottörens ledare och lyft flottören. Kretsen ska växla mellan sluten och bruten. |
| LED-listen har tre eller fler ledare | Flera kanaler, till exempel vitt och rött var för sig | Vanligast är en gemensam plusledare och en minusledare per kanal. Då kan du koppla ihop minusledarna till `OUT-`, så dimras allt tillsammans. Mät dig fram innan du kopplar. För separat styrning behövs en MOSFET-modul och en GPIO-pinne per kanal. Enklast är att köpa en lampa med två ledare. |
| Datorn hittar inte kortet | Laddkabel utan dataledare, eller drivrutin saknas | Byt USB-C-kabel. Installera CH340-drivrutinen om datorn inte har den. |
