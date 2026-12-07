# OpenKoncis

**En smart inomhusträdgård för köksbänken, byggd kring en ugnsform från IKEA, en ESP32 och delar du skriver ut själv.**

OpenKoncis odlar örter året runt. En växtlampa tänds och släcks efter ett schema med mjuk soluppgång och solnedgång, örterna vattnar sig själva ur en tank under locket, och mobilen säger till när vattnet håller på att ta slut. Allt styrs från Home Assistant.

Projektet är öppet: koden, kopplingsschemat och CAD-filerna får du använda, ändra och bygga vidare på. Delarna kostar ungefär 700–1 000 kr.

![Översikt över OpenKoncis](cad/img/assembly.png)

> **Status: version 0.1.** Firmware och Home Assistant-delarna är färdiga och testade i programvara. Hårdvaran är ännu inte byggd. De utskrivna delarna är ritade efter en uppmätt form. Provbitarna är utskrivna och provade mot formen och stolpen, de stora delarna är inte utskrivna än. Lampan med lampskena, glidfästen och skal är ny och inte provad. Se [Vad som är testat](#vad-som-är-testat).

## Vad den gör

- **Växtlampa med dimmer.** LED-remsor för odling på 12 V dimras steglöst och flimmerfritt.
- **Ljusschema.** Tänds och släcks vid tider du väljer, med soluppgång och solnedgång på till exempel 15 minuter.
- **Tre odlingslägen.** *Normal* för full tillväxt, *Slow Mode* med svagare ljus och kortare dag när örterna växer för fort eller du reser bort, och *Av*.
- **Självbevattning.** Insatserna hänger i locket ned i vattentanken, och vekar suger upp vatten till dem.
- **Utbytbara insatser.** Varje lockhalva har en öppning för två smala tråg eller en rund kruka. Insatserna lyfts rakt upp och går att byta fritt.
- **Formen syns inte.** Locket har en sarg med rundad kant som hänger ner runt ugnsformen och stolpfötterna.
- **Stolpar och lampa av en gardinskena.** Två bitar av en gardinskena i aluminium från IKEA blir stolpar. En tredje bit bär LED-remsorna och kyler dem. Ett utskrivet skal döljer lampan, och sladden ligger gömd i stolpens kanal.
- **Ställbar lamphöjd.** Lampan glider på stolparna och låses med två skruvar, från ungefär 16 till 33 cm över locket.
- **Vattenlarm.** En flottör känner av nivån. Mobilen får en notis när det är dags att fylla på, med daglig påminnelse och tysta timmar på natten.
- **Tål avbrott.** Är Home Assistant eller WiFi nere behåller lampan sitt läge, och schemat rättar till den när kontakten är tillbaka. Efter ett strömavbrott återgår lampan till det den gjorde.
- **Lätt att bygga.** Vanliga delar, ett tiotal lödpunkter och utskrifter utan stödmaterial på en skrivare med 220 × 220 mm byggyta.

## Så hänger det ihop

```mermaid
flowchart LR
    subgraph GARDEN["OpenKoncis på köksbänken"]
        direction TB
        LAMP["LED-växtlampa"]
        ESP["ESP32 med ESPHome"]
        FLOAT["Flottör i vattentanken"]
    end

    subgraph HA["Home Assistant"]
        direction TB
        SCHED["Ljusschema<br/>(blueprint)"]
        ALERT["Vattenlarm<br/>(blueprint)"]
        DASH["Dashboard-kort"]
    end

    PHONE["Din mobil"]

    ESP -- "dimrar" --> LAMP
    FLOAT -- "vattennivå" --> ESP
    SCHED -- "tänd, släck, ljusstyrka" --> ESP
    ESP -- "låg nivå" --> ALERT
    ESP -- "status" --> DASH
    ALERT -- "pushnotis" --> PHONE
```

ESP32-kortet sköter lampan, flottören och odlingsläget. Home Assistant sköter klockan: när lampan ska tändas och släckas, och när du ska få en notis.

## Odlingslägen

| Läge | Ljusstyrka | Ljusdag | När |
|---|---|---|---|
| **Normal** | 100 % | 07:00–21:00 (14 timmar) | Vanlig odling |
| **Slow Mode** | 60 % | 08:00–18:00 (10 timmar) | Örterna växer för fort, eller du är bortrest |
| **Av** | Släckt | – | Tanken är tom eller ska rengöras |

Tiderna och ljusstyrkorna är startvärden. Du ändrar dem från dashboarden.

## Kom igång

Räkna med en helg: utskrifterna tar längst tid, resten går på ett par timmar.

### 1. Skaffa delarna

Allt står i [inköpslistan](docs/BOM.md), med vad du ska leta efter och ungefärliga priser. Läs avsnittet om att välja LED-remsa innan du beställer.

### 2. Skriv ut delarna

Filerna och utskriftsinställningarna finns i [`cad/README.md`](cad/README.md). **Börja med provbiten.** Den tar ungefär en halvtimme och visar om måtten stämmer mot din form innan du skriver ut de stora delarna.

### 3. Flasha ESP32

Gör det här innan du kopplar något, med bara USB-C-kabeln i kortet.

1. Installera ESPHome. Antingen tillägget **ESPHome Device Builder** i Home Assistant, eller på datorn med `pip install esphome`.
2. Kopiera [`esphome/secrets.yaml.example`](esphome/secrets.yaml.example) till `secrets.yaml` i samma mapp. Fyll i ditt WiFi och skapa en egen krypteringsnyckel. Filen förklarar hur.
3. Gå igenom avsnittet `substitutions` överst i [`esphome/openkoncis.yaml`](esphome/openkoncis.yaml). Standardvärdena fungerar om du följer [kopplingsschemat](docs/WIRING.md).
4. Anslut kortet till datorn och kör:

   ```bash
   esphome run esphome/openkoncis.yaml
   ```

   I tillägget: skapa en ny enhet, klistra in innehållet i `openkoncis.yaml`, lägg dina hemligheter under **Secrets** och välj **Install**.
5. Home Assistant hittar enheten själv. Gå till **Inställningar → Enheter och tjänster**, välj **OpenKoncis** och klistra in krypteringsnyckeln.

Efter första gången uppdaterar du trådlöst med samma kommando.

### 4. Koppla ihop elektroniken

Följ [kopplingsschemat](docs/WIRING.md). Det har en bild över kopplingen, en tabell med alla anslutningar och en steg-för-steg-lista. Koppla med korten liggande i elektronikboxen, se [steg 1 i monteringsguiden](docs/ASSEMBLY.md#1-koppla-elektroniken-i-boxen).

### 5. Sätt upp Home Assistant

**Paketet** skapar hjälparna för tänd- och släcktider.

1. Lägg [`openkoncis_package.yaml`](homeassistant/packages/openkoncis_package.yaml) i mappen `/config/packages/`.
2. Se till att det här står i `configuration.yaml`:

   ```yaml
   homeassistant:
     packages: !include_dir_named packages
   ```

3. Starta om Home Assistant.

**Blueprinterna** är de två automationerna. Importera dem med knapparna (fungerar när repot ligger på GitHub), eller kopiera filerna till `/config/blueprints/automation/openkoncis/`.

| Blueprint | Importera |
|---|---|
| [Ljusschema](homeassistant/blueprints/grow_light_schedule.yaml) | [![Importera ljusschemat](https://my.home-assistant.io/badges/blueprint_import.svg)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fgithub.com%2Fjamesmcstrid%2FOpenKoncis%2Fblob%2Fmain%2Fhomeassistant%2Fblueprints%2Fgrow_light_schedule.yaml) |
| [Vattenlarm](homeassistant/blueprints/low_water_alert.yaml) | [![Importera vattenlarmet](https://my.home-assistant.io/badges/blueprint_import.svg)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fgithub.com%2Fjamesmcstrid%2FOpenKoncis%2Fblob%2Fmain%2Fhomeassistant%2Fblueprints%2Flow_water_alert.yaml) |

Skapa sedan en automation av varje blueprint under **Inställningar → Automationer → Blueprints**.

- **Ljusschemat:** alla fält är redan ifyllda om du har installerat paketet och inte döpt om enheten. Spara bara.
- **Vattenlarmet:** välj vilken mobil som ska få notisen. Tryck sedan på **Kör** på automationen för att skicka en testnotis.

**Dashboard-kortet** finns i [`openkoncis_card.yaml`](homeassistant/dashboard/openkoncis_card.yaml). Filen förklarar hur du klistrar in det.

### 6. Montera och plantera

[Monteringsguiden](docs/ASSEMBLY.md) går igenom hur delarna sätts ihop, hur vekarna dras och hur du kommer igång med odlingen.

## Det här dyker upp i Home Assistant

| Entitet | Vad den är |
|---|---|
| `light.openkoncis_vaxtlampa` | Lampan, av/på och dimmer |
| `select.openkoncis_odlingslage` | Odlingsläge: Normal, Slow Mode eller Av |
| `binary_sensor.openkoncis_lag_vattenniva` | Visar *Problem* när vattnet håller på att ta slut |
| `number.openkoncis_ljusstyrka_normal` | Ljusstyrka i läget Normal |
| `number.openkoncis_ljusstyrka_slow_mode` | Ljusstyrka i läget Slow Mode |
| `sensor.openkoncis_wifi_signal`, `sensor.openkoncis_wifi_styrka` | Signalstyrka i dBm och procent |
| `sensor.openkoncis_drifttid` | Tid sedan senaste start |
| `button.openkoncis_starta_om` | Startar om enheten |

Paketet lägger till hjälparna för tiderna (`input_datetime.openkoncis_…`), `sensor.openkoncis_senast_pafyllt` och `sensor.openkoncis_ljustimmar_per_dygn`.

## Anpassa

- **Andra pinnar eller ett annat kort:** ändra under `substitutions` i `openkoncis.yaml`.
- **Styra utan Home Assistant:** slå på `web_server` i `openkoncis.yaml`. Då får enheten en egen webbsida där du styr lampan och byter läge. Schemat kräver fortfarande Home Assistant.
- **Fler sensorer:** GPIO21 och GPIO22 är reserverade för I2C. Färdiga exempel för temperatur, luftfuktighet och ljus ligger bortkommenterade i `openkoncis.yaml`.
- **Tryckknapp på boxen:** ett bortkommenterat exempel finns i `openkoncis.yaml`. Kort tryck tänder och släcker, långt tryck byter läge.
- **Annat språk:** alla texter ligger i blocket "Språk" i `openkoncis.yaml`. Byter du namn på lägena fyller du i de nya namnen under **Avancerat** i ljusschemat.

## Vad som är testat

| Del | Läge |
|---|---|
| ESPHome-konfigurationen | Bygger utan fel eller varningar med ESPHome 2026.11 för `esp32dev`. Inte körd på ett riktigt kort än. |
| Ljusschemat och vattenlarmet | Logiken är testad i Home Assistant 2026.12 med 55 kontroller: tänd- och släcktider, lägesbyten, omstart mitt i en soluppgång, tider över midnatt, tysta timmar och påminnelser. Se [`tests/`](tests/test_blueprints.py). |
| Pushnotisen | Inte testad. Den kräver en riktig mobil med Home Assistant-appen. |
| Dashboard-kortet | Inte provat i ett riktigt gränssnitt. Det använder bara standardkort. |
| Kopplingen | Framtagen från datablad och säljarnas uppgifter. Inte byggd än. |
| CAD-filerna | Ritade efter en riktig form, mätt med skjutmått och tumstock. Alla delar renderar utan fel. Provbitarna är utskrivna och provade: stolpfotens grepp och lockets hörn passar mot formen, och hålet för stolpen har gjorts trängre efter provet. Locket, insatserna och stolpkragarna är omritade efter provet. Lampans glidfästen och skal är nya och inte utskrivna. De stora delarna är inte utskrivna än. Se [`cad/README.md`](cad/README.md). |

Hittar du något som inte stämmer när du bygger: skriv ett ärende på GitHub, så rättar vi.

## Så är repot ordnat

```text
OpenKoncis/
├── README.md                  Den här filen
├── LICENSE                    MIT för kod, CC BY-SA 4.0 för hårdvara och dokument
├── docs/
│   ├── BOM.md                 Inköpslista
│   ├── WIRING.md              Kopplingsschema
│   └── ASSEMBLY.md            Montering, vekar och odling
├── esphome/
│   ├── openkoncis.yaml        Konfigurationen för ESP32
│   └── secrets.yaml.example   Mall för WiFi och nycklar
├── homeassistant/
│   ├── blueprints/            Ljusschema och vattenlarm
│   ├── packages/              Hjälpare för tider
│   └── dashboard/             Färdigt kort
├── cad/
│   ├── README.md              Utskriftsinställningar och mått
│   ├── export.sh              Skapar alla STL-filer och bilder på nytt
│   ├── openscad/              Parametriska modeller
│   ├── stl/                   Färdiga filer för utskrift
│   └── img/                   Bilder på delarna
├── tests/                     Test av blueprinterna
└── .github/workflows/         Automatisk kontroll av firmware och blueprints
```

## Idéer framåt

- Schemat direkt på enheten, så att lampan följer tiderna även när Home Assistant är nere
- Engelsk översättning av dokumentation och entitetsnamn
- Temperatur, luftfuktighet och ljussensor via I2C
- Lampan dämpas när solen lyser in
- Täcklock för en öppning som inte används
- Nivåmärken eller mätsticka för tanken
- Ett stativ där formen går att lyfta ur utan att plocka isär något
- STEP-filer för den som vill ändra delarna i ett vanligt CAD-program

## Bidra

Förbättringar är välkomna: rättade mått, bilder från ditt bygge, fler språk eller nya delar. Öppna ett ärende eller en pull request på GitHub. Ändrar du en blueprint: kör `tests/test_blueprints.py` först.

## Licens

Kod och konfiguration har MIT-licens. Hårdvara, CAD-filer och dokumentation har CC BY-SA 4.0. Se [LICENSE](LICENSE).

IKEA och KONCIS är varumärken som tillhör Inter IKEA Systems B.V. OpenKoncis är ett fristående hobbyprojekt utan koppling till IKEA. Du bygger och använder det på egen risk.
