"""Testar OpenKoncis-blueprinterna och paketet i en riktig Home Assistant-kärna.

Lampan och notistjänsten är utbytta mot låtsastjänster som spelar in anropen,
och klockan styrs av testet. Varje testfall ställer in ett läge, triggar
automationen och jämför anropen som gjordes med de förväntade.

Så kör du testet (tar ungefär två minuter):

    python -m venv .venv
    .venv/bin/pip install homeassistant==2026.12.0
    .venv/bin/python tests/test_blueprints.py

Testet använder Home Assistants interna uppstartsfunktioner. Därför är
versionen låst ovan. Byter du version kan testet behöva justeras.

Det som inte testas här: själva pushnotisen (mobile_app kräver en riktig
mobil) och att tidstriggrarna löser ut vid rätt klockslag. Det senare är
Home Assistants egen funktion.
"""

import asyncio
import datetime as dt
import shutil
import sys
import tempfile
from pathlib import Path
from unittest.mock import patch
from zoneinfo import ZoneInfo

import yaml

REPO = Path(__file__).resolve().parents[1]
CONFIG = Path(tempfile.mkdtemp(prefix="openkoncis-test-")) / "config"
TZ = ZoneInfo("Europe/Stockholm")

LIGHT = "light.openkoncis_vaxtlampa"
MODE = "select.openkoncis_odlingslage"
NUM_NORMAL = "number.openkoncis_ljusstyrka_normal"
NUM_SLOW = "number.openkoncis_ljusstyrka_slow_mode"
WATER = "binary_sensor.openkoncis_lag_vattenniva"
ON_N = "input_datetime.openkoncis_tandtid_normal"
OFF_N = "input_datetime.openkoncis_slacktid_normal"
ON_S = "input_datetime.openkoncis_tandtid_slow"
OFF_S = "input_datetime.openkoncis_slacktid_slow"
REFILL = "sensor.openkoncis_senast_pafyllt"


# --- Bygg testkonfigurationen -------------------------------------------------
class Input:
    def __init__(self, name):
        self.name = name


class Loader(yaml.SafeLoader):
    pass


class Dumper(yaml.SafeDumper):
    pass


Loader.add_constructor("!input", lambda loader, node: Input(loader.construct_scalar(node)))
Dumper.add_representer(Input, lambda dumper, data: dumper.represent_scalar("!input", data.name))


def swap_mobile_app(node):
    """Byt mobile_app-åtgärden mot tjänsten test.notify, som går att spela in."""
    if isinstance(node, dict):
        if node.get("domain") == "mobile_app":
            data = {"message": node["message"], "tag": node["data"]["tag"]}
            if "title" in node:
                data["title"] = node["title"]
            return {"action": "test.notify", "data": data}
        return {key: swap_mobile_app(value) for key, value in node.items()}
    if isinstance(node, list):
        return [swap_mobile_app(item) for item in node]
    return node


def build_config():
    blueprints = CONFIG / "blueprints" / "automation" / "openkoncis"
    blueprints.mkdir(parents=True)
    (CONFIG / "packages").mkdir()
    shutil.copy(REPO / "homeassistant/packages/openkoncis_package.yaml", CONFIG / "packages")
    shutil.copy(REPO / "homeassistant/blueprints/grow_light_schedule.yaml", blueprints)
    water = yaml.load((REPO / "homeassistant/blueprints/low_water_alert.yaml").read_text(), Loader)
    (blueprints / "low_water_alert.yaml").write_text(
        yaml.dump(swap_mobile_app(water), Dumper=Dumper, allow_unicode=True, sort_keys=False)
    )
    (CONFIG / "configuration.yaml").write_text(
        "homeassistant:\n"
        "  name: Test\n"
        "  time_zone: Europe/Stockholm\n"
        "  packages: !include_dir_named packages\n"
        "http:\n"
        "  server_host: 127.0.0.1\n"
        "  server_port: 18723\n"
        "automation ui: !include automations.yaml\n"
    )
    (CONFIG / "automations.yaml").write_text(
        """
- id: ljus
  alias: Ljus
  use_blueprint:
    path: openkoncis/grow_light_schedule.yaml
- id: vatten_a
  alias: Vatten A
  use_blueprint:
    path: openkoncis/low_water_alert.yaml
    input:
      notify_device: testmobil
- id: vatten_b
  alias: Vatten B
  use_blueprint:
    path: openkoncis/low_water_alert.yaml
    input:
      notify_device: testmobil
      water_sensor: binary_sensor.vatten_b
      low_minutes: 0
      reminder_enabled: false
      quiet_start: "01:00:00"
      quiet_end: "06:00:00"
- id: vatten_c
  alias: Vatten C
  use_blueprint:
    path: openkoncis/low_water_alert.yaml
    input:
      notify_device: testmobil
      water_sensor: binary_sensor.vatten_c
      quiet_enabled: false
      clear_when_refilled: false
"""
    )


# --- Testkörning ---------------------------------------------------------------
calls = []
results = []


def at(hour, minute=0, second=0, day=10):
    return dt.datetime(2026, 12, day, hour, minute, second, tzinfo=TZ)


def fake_now_factory(moment):
    def fake_now(time_zone=None):
        return moment.astimezone(time_zone) if time_zone else moment

    return fake_now


def summarize():
    out = []
    for call in calls:
        data = dict(call.data)
        data.pop("entity_id", None)
        out.append((f"{call.domain}.{call.service}", data))
    return out


def check(name, expected):
    got = summarize()
    ok = got == expected
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} {name}")
    if not ok:
        print(f"       förväntat: {expected}")
        print(f"       fick:      {got}")


async def main():
    from homeassistant import bootstrap, config as conf_util, core, loader
    from homeassistant.components.automation.const import DATA_COMPONENT

    build_config()
    # Samma steg som Home Assistants egen uppstart, men utan frontend och
    # utan återställningsläge.
    hass = core.HomeAssistant(str(CONFIG))
    loader.async_setup(hass)
    hass.config.skip_pip = True
    config_dict = await conf_util.async_hass_config_yaml(hass)
    assert await bootstrap.async_from_config_dict(config_dict, hass) is not None

    async def record(call):
        calls.append(call)

    hass.services.async_register("light", "turn_on", record)
    hass.services.async_register("light", "turn_off", record)
    hass.services.async_register("test", "notify", record)

    hass.states.async_set(LIGHT, "off")
    hass.states.async_set(MODE, "Normal")
    hass.states.async_set(NUM_NORMAL, "100")
    hass.states.async_set(NUM_SLOW, "60")
    hass.states.async_set(WATER, "off")

    await hass.async_start()
    await hass.async_block_till_done()

    component = hass.data[DATA_COMPONENT]
    automations = {entity.entity_id: entity for entity in component.entities}
    print("Automationer:", sorted(automations))
    for entity_id in automations:
        state = hass.states.get(entity_id)
        assert state is not None and state.state == "on", (entity_id, state)

    light_auto = automations["automation.ljus"]
    water_a = automations["automation.vatten_a"]
    water_b = automations["automation.vatten_b"]
    water_c = automations["automation.vatten_c"]

    async def settle():
        await hass.async_block_till_done()

    async def fire(automation, trigger_id, moment, **extra):
        """Trigga automationen som om triggern trigger_id hade löst ut."""
        calls.clear()
        trigger = {"platform": "test", **extra}
        if trigger_id is not None:
            trigger["id"] = trigger_id
        with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(moment)):
            await automation.async_trigger({"trigger": trigger}, skip_condition=False)
            await settle()

    async def set_time(entity_id, value):
        await hass.services.async_call(
            "input_datetime", "set_datetime", {"entity_id": entity_id, "time": value}, blocking=True
        )
        await settle()

    async def set_state(entity_id, value, moment=None):
        timestamp = moment.timestamp() if moment else None
        hass.states.async_set(entity_id, value, timestamp=timestamp)
        await settle()

    # ---------------------------------------------------------------- Paketet
    print("\n== Paketet ==")
    calls.clear()
    times = {e: hass.states.get(e).state for e in (ON_N, OFF_N, ON_S, OFF_S)}
    expected_times = {ON_N: "07:00:00", OFF_N: "21:00:00", ON_S: "08:00:00", OFF_S: "18:00:00"}
    ok = times == expected_times
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} standardtider sätts vid första start: {times}")

    hours = hass.states.get("sensor.openkoncis_ljustimmar_per_dygn")
    ok = hours is not None and float(hours.state) == 14.0
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} ljustimmar i Normal = {hours.state if hours else None}")

    refill = hass.states.get(REFILL)
    ok = refill is not None and refill.state == "unknown"
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} senast påfyllt före första påfyllning = {refill.state if refill else None}")

    # --------------------------------------------------------------- Ljusschema
    print("\n== Ljusschema: läget Normal (07:00-21:00, 100 %) ==")
    on = ("light.turn_on", {"brightness_pct": 100, "transition": 900})

    await set_state(LIGHT, "off")
    await fire(light_auto, "schedule", at(7, 0, 0))
    check("tändtid: soluppgång 15 min till 100 %", [on])

    await set_state(LIGHT, "on")
    await fire(light_auto, "schedule", at(21, 0, 1))
    check("släcktid: solnedgång 15 min", [("light.turn_off", {"transition": 899})])

    await set_state(LIGHT, "on")
    await fire(light_auto, "schedule", at(8, 0, 0))
    check("tändtid för Slow Mode ignoreras i Normal", [])
    await fire(light_auto, "schedule", at(18, 0, 0))
    check("släcktid för Slow Mode ignoreras i Normal", [])

    await set_state(LIGHT, "off")
    await fire(light_auto, "start", at(7, 5, 0))
    check("omstart mitt i soluppgången: resten av tiden", [("light.turn_on", {"brightness_pct": 100, "transition": 600})])

    await fire(light_auto, "start", at(12, 0, 0))
    check("omstart mitt på dagen: tänds direkt", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])

    await set_state(LIGHT, "on")
    await fire(light_auto, "start", at(21, 5, 0))
    check("omstart mitt i solnedgången: resten av tiden", [("light.turn_off", {"transition": 600})])

    await fire(light_auto, "start", at(23, 0, 0))
    check("omstart på natten med tänd lampa: släcks", [("light.turn_off", {"transition": 3})])

    await set_state(LIGHT, "off")
    await fire(light_auto, "start", at(23, 0, 0))
    check("omstart på natten med släckt lampa: inget", [])
    await fire(light_auto, "start", at(21, 5, 0))
    check("solnedgång med redan släckt lampa: inget", [])

    await fire(light_auto, None, at(12, 0, 0))
    check("knappen Kör: synkar lampan", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])

    await set_state(LIGHT, "unavailable")
    await fire(light_auto, "schedule", at(7, 0, 0))
    check("lampan onåbar: inget", [])
    await set_state(LIGHT, "off")

    print("\n== Ljusschema: riktiga tillståndsändringar ==")
    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_state(LIGHT, "unavailable")
        await set_state(LIGHT, "off")
    check("lampan tillbaka efter avbrott mitt på dagen: tänds", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])

    await set_state(LIGHT, "on")
    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_state(MODE, "Slow Mode")
    check("byte till Slow Mode mitt på dagen: 60 %", [("light.turn_on", {"brightness_pct": 60, "transition": 3})])

    hours = hass.states.get("sensor.openkoncis_ljustimmar_per_dygn")
    ok = float(hours.state) == 10.0
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} ljustimmar i Slow Mode = {hours.state}")

    print("\n== Ljusschema: läget Slow Mode (08:00-18:00, 60 %) ==")
    await fire(light_auto, "schedule", at(18, 0, 0))
    check("släcktid i Slow Mode: solnedgång", [("light.turn_off", {"transition": 900})])
    await fire(light_auto, "schedule", at(21, 0, 0))
    check("släcktid för Normal ignoreras i Slow Mode", [])
    await set_state(LIGHT, "off")
    await fire(light_auto, "schedule", at(8, 0, 0))
    check("tändtid i Slow Mode: soluppgång till 60 %", [("light.turn_on", {"brightness_pct": 60, "transition": 900})])
    await set_state(LIGHT, "on")
    await fire(light_auto, "start", at(19, 0, 0))
    check("kväll i Slow Mode (lyser i Normal): släcks", [("light.turn_off", {"transition": 3})])

    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(19, 0, 0))):
        await set_state(MODE, "Normal")
    check("tillbaka till Normal kl 19: lyser till 21", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])

    print("\n== Ljusschema: ändrade tider ==")
    await set_state(LIGHT, "off")
    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(6, 30, 0))):
        await set_time(ON_N, "06:00:00")
    check("tändtiden flyttas bakåt förbi nu: tänds", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])
    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(6, 30, 0))):
        await set_time(ON_S, "09:00:00")
    check("tid för Slow Mode ändras i Normal: inget", [])
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(6, 30, 0))):
        await set_time(ON_N, "07:00:00")
        await set_time(ON_S, "08:00:00")

    print("\n== Ljusschema: läget Av ==")
    await set_state(LIGHT, "on")
    calls.clear()
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_state(MODE, "Av")
    check("byte till Av: släcks", [("light.turn_off", {"transition": 3})])
    hours = hass.states.get("sensor.openkoncis_ljustimmar_per_dygn")
    ok = float(hours.state) == 0
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} ljustimmar i Av = {hours.state}")
    await fire(light_auto, "schedule", at(7, 0, 0))
    check("tändtid i läget Av: inget", [])
    await fire(light_auto, "start", at(12, 0, 0))
    check("omstart i läget Av med handtänd lampa: får lysa", [])
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(23, 30, 0))):
        await set_state(MODE, "Normal")

    print("\n== Ljusschema: släcktid efter midnatt (18:00-02:00) ==")
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_state(LIGHT, "off")
        await set_time(ON_N, "18:00:00")
        await set_time(OFF_N, "02:00:00")
    await fire(light_auto, "start", at(1, 0, 0))
    check("kl 01: lyser", [("light.turn_on", {"brightness_pct": 100, "transition": 3})])
    await set_state(LIGHT, "on")
    await fire(light_auto, "schedule", at(2, 0, 0))
    check("kl 02: solnedgång", [("light.turn_off", {"transition": 900})])
    await fire(light_auto, "start", at(3, 0, 0))
    check("kl 03: släcks", [("light.turn_off", {"transition": 3})])
    await set_state(LIGHT, "off")
    await fire(light_auto, "start", at(12, 0, 0))
    check("kl 12 (före tändtid): inget", [])

    print("\n== Ljusschema: samma tänd- och släcktid ==")
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_time(OFF_N, "18:00:00")
        await set_state(LIGHT, "on")
    await fire(light_auto, "start", at(19, 0, 0))
    check("lampan ska aldrig lysa: släcks", [("light.turn_off", {"transition": 3})])
    with patch("homeassistant.util.dt.now", side_effect=fake_now_factory(at(12, 0, 0))):
        await set_time(ON_N, "07:00:00")
        await set_time(OFF_N, "21:00:00")

    # --------------------------------------------------------------- Vattenlarm
    title = "OpenKoncis behöver vatten"
    first = "Vattennivån är låg. Fyll på tanken så klarar sig örterna."
    reminder = "Vattennivån är fortfarande låg. Kom ihåg att fylla på tanken."
    tag_a = f"openkoncis_vatten_{WATER}"

    def note(message, tag=tag_a, with_title=True):
        data = {"message": message, "tag": tag}
        if with_title:
            data["title"] = title
        return ("test.notify", data)

    print("\n== Vattenlarm A: tyst 22:00-07:00, påminnelse 18:00, väntetid 10 min ==")
    await set_state(WATER, "off", at(14, 0))
    await set_state(WATER, "on", at(14, 50))
    await fire(water_a, "low", at(15, 0))
    check("låg nivå på dagen: första notisen", [note(first)])

    await set_state(WATER, "off", at(23, 0))
    await set_state(WATER, "on", at(23, 20))
    await fire(water_a, "low", at(23, 30))
    check("låg nivå under tysta timmar: inget", [])
    await fire(water_a, "quiet_end", at(7, 0, day=11))
    check("tysta timmar slut: notisen skickas i efterhand", [note(first)])

    await set_state(WATER, "off", at(14, 0))
    await set_state(WATER, "on", at(15, 0))
    await fire(water_a, "quiet_end", at(7, 0, day=11))
    check("tysta timmar slut, larmat redan i går: inget", [])
    await fire(water_a, "reminder", at(18, 0, day=11))
    check("påminnelse dagen efter", [note(reminder)])
    await fire(water_a, "reminder", at(18, 0))
    check("påminnelse samma dag, 3 h efter larmet", [note(reminder)])

    await set_state(WATER, "off", at(17, 0))
    await set_state(WATER, "on", at(17, 30))
    await fire(water_a, "reminder", at(18, 0))
    check("påminnelse 30 min efter att nivån blev låg: inget", [])

    await set_state(WATER, "off", at(17, 45))
    await fire(water_a, "reminder", at(18, 0))
    check("påminnelse när nivån är OK: inget", [])
    await fire(water_a, "quiet_end", at(7, 0, day=11))
    check("tysta timmar slut när nivån är OK: inget", [])
    await fire(water_a, "refilled", at(17, 46))
    check("påfyllt: notisen tas bort", [note("clear_notification", with_title=False)])
    await fire(water_a, None, at(12, 0))
    check(
        "knappen Kör: testnotis",
        [note("Testnotis. Så här ser det ut när vattnet behöver fyllas på.")],
    )

    print("\n== Vattenlarm B: tyst 01:00-06:00, ingen påminnelse, väntetid 0 ==")
    tag_b = "openkoncis_vatten_binary_sensor.vatten_b"
    await set_state("binary_sensor.vatten_b", "off", at(0, 0))
    await set_state("binary_sensor.vatten_b", "on", at(0, 30))
    await fire(water_b, "low", at(0, 30))
    check("kl 00:30 (före tyst): notis", [note(first, tag_b)])
    await set_state("binary_sensor.vatten_b", "off", at(2, 0))
    await set_state("binary_sensor.vatten_b", "on", at(3, 0))
    await fire(water_b, "low", at(3, 0))
    check("kl 03:00 (tyst): inget", [])
    await fire(water_b, "quiet_end", at(6, 0))
    check("kl 06:00: skickas i efterhand", [note(first, tag_b)])
    await fire(water_b, "reminder", at(18, 0))
    check("påminnelse avstängd: inget", [])
    await fire(water_b, "low", at(12, 0))
    check("kl 12:00: notis", [note(first, tag_b)])

    print("\n== Vattenlarm C: tysta timmar avstängda ==")
    tag_c = "openkoncis_vatten_binary_sensor.vatten_c"
    await set_state("binary_sensor.vatten_c", "off", at(2, 0))
    await set_state("binary_sensor.vatten_c", "on", at(2, 50))
    await fire(water_c, "low", at(3, 0))
    check("kl 03:00 utan tysta timmar: notis", [note(first, tag_c)])
    await fire(water_c, "quiet_end", at(7, 0))
    check("tyst-till-tiden utan tysta timmar: inget", [])
    await fire(water_c, "refilled", at(8, 0))
    check("påfyllt med borttagning avstängd: inget", [])

    # ----------------------------------------------- Riktig tidstrigger i paketet
    print("\n== Paketet: påfyllning noteras (väntar 65 s på riktig klocka) ==")
    before = hass.states.get(REFILL).state
    await set_state(WATER, "on")
    await set_state(WATER, "off")
    await asyncio.sleep(65)
    await settle()
    after = hass.states.get(REFILL).state
    stamp = dt.datetime.fromisoformat(after) if after not in ("unknown", "unavailable") else None
    age = (dt.datetime.now(TZ) - stamp).total_seconds() if stamp else None
    ok = before == "unknown" and age is not None and 0 <= age < 30
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} senast påfyllt: {before} -> {after}")
    device_class = hass.states.get(REFILL).attributes.get("device_class")
    ok = device_class == "timestamp"
    results.append(ok)
    print(f"{'OK  ' if ok else 'FEL '} senast påfyllt har device_class = {device_class}")

    await hass.async_stop()
    shutil.rmtree(CONFIG.parent, ignore_errors=True)
    failed = results.count(False)
    print(f"\n{len(results)} kontroller, {failed} fel")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
