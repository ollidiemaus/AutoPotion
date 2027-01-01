#!/usr/bin/env python3
"""Check AutoPotion's item data against the game client data on wago.tools.

For every flavor in AutoPotion.toc it downloads the DB2 tables of the newest client
build of each listed interface version (cached between runs) and reports:

  ERROR    an item in a priority list does not exist in that flavor's client, or is
           called "UNUSED ITEM" there
  ERROR    an item's name matches no client at all (the ID points to some other item)
  ERROR    an item in a priority list is not a consumable
  ERROR    an R1/R2/R3 (or trailing 1/2) suffix does not match the item's crafting quality
  ORDER    an entry restores more than an entry listed above it in the same list section,
           or a lower crafting quality is listed above a higher one of the same item
           (Fleeting variants count as the same item)
  ORDER    Retail's older food (GLOSSARY.md): an item is in another expansion's block than the client
           files it under, a { } group holds items of different strength, or a group is listed
           below a weaker one of its expansion
  ERROR    a cooldown talent (ham.cooldownTalents in Core/Spells/<Flavor>.lua) is not in
           that flavor's talent tree, or doesn't take off the seconds the addon says
  RESTORE  a food or drink item doesn't record in its tags (see Core/Item.lua) what it restores in
           that flavor's client: the line shows the record it should have
  BUFF     a buff food item doesn't record in its buff tag the buff kinds (GLOSSARY.md) of the
           buff it leaves in that flavor's client: the stats its Well Fed auras raise (Retail:
           the stats its description names), Other when none
  BUFF     a food or drink item not marked as buff food leaves a buff that raises a stat there.
           NOT_FOOD_BUFFS keeps the deliberate exceptions. A buff that names no stat isn't found.
  NOTE     the item is only partly in wago's data for that flavor (encrypted or hotfix item);
           confirm it on Wowhead
  MISSING  with --missing only: an item in that flavor's client restores health or mana on use,
           but is on none of the flavor's lists and not in scripts/missing_skip.json

A list section is the run of entries below one comment block. Sections whose comment
says "order doesn't matter" are not order-checked. Amounts come from the item's spell
data. Flat amounts and percentages are compared separately; amounts that scale with the
player's level (all Retail potions and bandages, old food in Mists) can't be compared,
so those entries are skipped; Retail's older food compares by its scaling coefficients, within
one expansion. Cooldown talents are checked against the newest build
of each flavor that has them. Entries a list adds with table.insert (zone-locked items, for
instance) get every check but the order.

usage: wago_check.py [--flavor NAME ...] [--no-order] [--dump] [--missing] [--verbose] [--cache DIR]
  --flavor   only check these flavors (retail classic tbc wrath cata mists forever)
  --no-order skip the ordering check (needs only the small item tables, plus SpellEffect
             for flavors with cooldown talents)
  --dump     print the amount of every list entry, to place a new item correctly
  --missing  only report items the addon doesn't list, instead of checking the ones it does
  --verbose  also list names that differ only because the item was renamed in a client
  --cache    download directory (default: $AUTOPOTION_WAGO_CACHE, else the wow-data skill's
             cache $WOW_DATA_CACHE/db2 or ~/.cache/wow-data/db2, which has the same layout)

Exits 1 when it prints an ERROR, ORDER, RESTORE, BUFF or MISSING line.
"""
import argparse
import csv
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

csv.field_size_limit(sys.maxsize)

ROOT = Path(__file__).resolve().parents[1]
WAGO = "https://wago.tools"

# TOC line -> (flavor, file name used in Core/<Category>/<File>.lua)
TOC_FLAVORS = {
    "Interface": ("retail", "Retail"),
    "Interface-Classic": ("classic", "Classic"),
    "Interface-BCC": ("tbc", "TBC"),
    "Interface-WOTLKC": ("wrath", "Wrath"),
    "Interface-Cata": ("cata", "Cata"),
    "Interface-Mists": ("mists", "Mists"),
    "Interface-Forever": ("forever", "Forever"),
}
CATEGORIES = ["Potions", "ManaPotions", "Bandages", "Food", "Drink"]
MANA_CATEGORIES = {"ManaPotions", "Drink"}
# the items of these lists record what they restore, for Weakest Food/Drink First
RESTORE_CATEGORIES = {"Food", "Drink"}
# Items the client files outside the Consumable class that are still used like one
NOT_CONSUMABLE_CLASS_OK = {
    5514,  # Mana Agate, a mana gem filed under Armor/Miscellaneous in every client
    12662,  # Demonic Rune, filed under Trade Goods/Other on Forever
    20520,  # Dark Rune, filed under Trade Goods/Other on Forever
    # Worn mana items, which are gear
    14152,  # Robe of the Archmage
    19930,  # Mar'li's Eye
    20525,  # Earthen Sigil
    21748, 21777, 24127, 35703,  # Figurines: Jade, Emerald and Talasite Owl, Seaspray Albatross
    23027, 236320,  # Warmth of Forgiveness
    227967,  # Second Wind (Season of Discovery)
    # Food and drink Retail files under Miscellaneous
    17405,  # Green Garden Tea
    *range(128779, 128792),  # the starting zones' rations, Northshire to Deathknell
    155810,  # Tirasreli Gourmet Chocolate
    161053,  # Salty Dog Crackers
    172146,  # Glazed Bear Meat
}
ITEM_TABLES = ["ItemSparse", "Item", "ItemEffect", "ItemXItemEffect", "CraftingQuality"]
SPELL_TABLES = ["SpellEffect", "SpellMisc", "SpellDuration"]
UNORDERED = r"order (?:\w+ )*doesn't matter"  # also "order among them doesn't matter"
# Restoring auras (eating, drinking, bandages, potion HoTs) last this long at most; longer
# ones are buffs like "restores 6 health every 5 sec for 10 min", not the restore itself.
MAX_RESTORE_MS = 120000

# Buff kinds (GLOSSARY.md), in the order ham.BUFF_KINDS (Core/FoodBuff.lua) lists them. Buff food
# records them in its tags as buff = { sta = true, spi = true }; a flavor whose buff differs has
# a buff table in its own table ({ forever = { buff = { ap = true } } }).
BUFF_KINDS = ("ap", "sp", "healing", "sta", "str", "agi", "int", "spi", "primary", "hpRegen", "mpRegen",
              "hit", "crit", "haste", "mastery", "vers", "expertise", "armorPen", "dodge", "parry", "armor",
              "resist", "fishing", "other")
# The buff's aura types: MOD_STAT (misc value = stat, -1 all), attack power, spell damage, healing,
# regen, MOD_RESISTANCE (misc bit 0 armor, the others magic schools; Forever has armor on an aura
# type of its own, 674), MOD_SKILL, MOD_RATING (misc value = a mask of combat ratings), crit
# chance and bonus armor.
STAT_KINDS = {0: "str", 1: "agi", 2: "sta", 3: "int", 4: "spi"}
AURA_KINDS = {"99": "ap", "124": "ap", "13": "sp", "135": "healing", "84": "hpRegen", "161": "hpRegen",
              "8": "hpRegen", "290": "crit", "465": "armor"}
MANA_REGEN_AURAS = {"85", "24"}
RESISTANCE_AURAS = {"22", "674"}
FISHING_SKILL = 356
RATING_KINDS = {2: "dodge", 3: "parry", 5: "hit", 6: "hit", 7: "hit", 8: "crit", 9: "crit", 10: "crit",
                17: "haste", 18: "haste", 19: "haste", 23: "expertise", 24: "armorPen", 25: "mastery",
                29: "vers"}
# Retail's buff food leaves a scripted Well Fed whose auras are dummies: the eating spell's
# description names the stats it gives ("... gaining 30 Haste and 30 Mastery for 1 hour.")
DESCRIPTION_KINDS = (("critical strike", "crit"), ("haste", "haste"), ("mastery", "mastery"),
                     ("versatility", "vers"), ("primary stat", "primary"), ("stamina", "sta"),
                     ("strength", "str"), ("agility", "agi"), ("intellect", "int"),
                     ("highest secondary", "other"))
# the spells that eating triggers, besides those of TRIGGER_SPELL effects: PERIODIC_TRIGGER_SPELL
# and its _WITH_VALUE variant, which give the buff after 10 seconds of eating
TRIGGER_AURAS = {"23", "227"}


def triggers(effect):
    """Whether a SpellEffect row casts its EffectTriggerSpell: TRIGGER_SPELL (64), 140 (a forced
    cast) or one of TRIGGER_AURAS."""
    return effect["Effect"] in ("64", "140") or (effect["Effect"] == "6" and effect["EffectAura"] in TRIGGER_AURAS)

# TraitDefinition holds the talent trees of Retail, Classic Era, TBC, Mists and Forever; Wrath and
# Cata keep theirs in Talent (one spell per rank)
TALENT_TABLES = ["TraitDefinition", "Talent", "SpellEffect"]
# cooldown-modifying auras: 341 modifies a spell category's cooldown (misc value = category),
# 107/219 are spell modifiers whose misc value 11 means cooldown
CATEGORY_COOLDOWN_AURA = "341"
SPELL_MOD_AURAS = {"107", "219"}
SPELL_MOD_COOLDOWN = "11"

DEF_RE = re.compile(r'^ham\.(\w+)\s*=\s*ham\.Item\.new\((\d+),\s*"((?:[^"\\]|\\.)*)"(?:,\s*(\{.*\}))?\)')
# what a food or drink item records it restores (Core/Item.lua): flat totals, shares of the
# maximum, or scaled = true when the amount follows the player's level
RESTORE_KEYS = ("hp", "mp", "hpPct", "mpPct", "scaled")
# SkillLine IDs of First Aid (Forever has its own, 2942)
FIRST_AID_SKILLS = (129, 2942)
FLAVORS = [fl for fl, _ in TOC_FLAVORS.values()]
ENTRY_RE = re.compile(r'ham\.(\w+),?\s*(--.*)?')
INSERT_RE = re.compile(r'table\.insert\(\w+,\s*(?:\d+,\s*)?ham\.(\w+)\)')
FUNC_RE = re.compile(r'function\s+(ham\.\w+)')
TALENT_RE = re.compile(r'^ham\.cooldownTalents\[(\d+)\]\s*=\s*\{\s*spell\s*=\s*ham\.(\w+),\s*'
                       r'seconds\s*=\s*(\d+)\s*(?:,\s*rankOf\s*=\s*\d+\s*)?\}\s*(?:--\s*(.*))?')


# ---- addon side ---------------------------------------------------------------------

def read_toc():
    versions = {}
    for line in (ROOT / "AutoPotion.toc").read_text(encoding="utf-8").splitlines():
        m = re.match(r'##\s*(Interface(?:-\w+)?)\s*:\s*(.+)', line)
        if m and m.group(1) in TOC_FLAVORS:
            nums = [int(x) for x in re.findall(r'\d+', m.group(2))]
            versions[TOC_FLAVORS[m.group(1)][0]] = [f"{n // 10000}.{n // 100 % 100}.{n % 100}" for n in nums]
    return versions


def read_definitions():
    defs = {}
    for path in sorted((ROOT / "Core").glob("*.lua")):
        for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            m = DEF_RE.match(line)
            if m:
                defs[m.group(1)] = dict(var=m.group(1), id=int(m.group(2)), name=m.group(3).replace('\\"', '"'),
                                        where=f"{path.relative_to(ROOT)}:{n}", tags=parse_tags(m.group(4) or "{}"))
    return defs


def parse_tags(text):
    """An item's tags, a Lua table of names set to true, numbers or such tables."""
    tokens = re.findall(r'[A-Za-z_]\w*|-?\d+(?:\.\d+)?|[{}=,]', text)
    pos = 0

    def table():
        nonlocal pos
        pos += 1  # {
        result = {}
        while tokens[pos] != "}":
            key = tokens[pos]
            if tokens[pos + 1] != "=":
                raise SystemExit(f"can't read the item tags {text}")
            pos += 2
            if tokens[pos] == "{":
                result[key] = table()
            else:
                value = tokens[pos]
                result[key] = True if value == "true" else False if value == "false" else float(value)
                pos += 1
            if tokens[pos] == ",":
                pos += 1
        pos += 1  # }
        return result

    return table()


def recorded_restores(tags, flavor):
    """What an item records it restores on this flavor: its flavor's table, when that records
    amounts, or its own amounts."""
    own = tags.get(flavor)
    if not (isinstance(own, dict) and any(k in own for k in RESTORE_KEYS)):
        own = tags
    return {k: own[k] for k in RESTORE_KEYS if k in own}


def recorded_buff_kinds(tags, flavor):
    """The buff kinds an item records on this flavor: its flavor's buff table or its own."""
    own = tags.get(flavor)
    kinds = own.get("buff") if isinstance(own, dict) and "buff" in own else tags.get("buff")
    return set(kinds or ())


def lua_buff_kinds(kinds):
    """A set of buff kinds as it reads in the item tags."""
    return "{ " + ", ".join(f"{k} = true" for k in BUFF_KINDS if k in kinds) + " }"


def restores_from_client(amounts):
    """What an item should record, from Client.amounts: scaled alone when an amount follows the
    player's level, else its flat amounts (over 1, smaller ones are placeholders) and shares."""
    if amounts["scaled"]:
        return {"scaled": True}
    rec = {}
    for key, client_key, least in (("hp", "hp", 1), ("mp", "mp", 1), ("hpPct", "hp%", 0), ("mpPct", "mp%", 0)):
        if amounts[client_key] > least:
            rec[key] = round(amounts[client_key], 1)
    return rec


def lua_restores(rec):
    """A restore record as it reads in the item tags."""
    return "{ " + ", ".join(f"{k} = {'true' if v is True else f'{v:g}'}" for k, v in rec.items()) + " }" \
        if rec else "{}"


def read_cooldown_talents(files):
    """{flavor: [dict(id, spell, seconds, name, where)]} from Core/Spells/<File>.lua."""
    talents = {}
    for fl, fname in files.items():
        path = ROOT / "Core" / "Spells" / f"{fname}.lua"
        if not path.exists():
            continue
        for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            m = TALENT_RE.match(line)
            if m:
                talents.setdefault(fl, []).append(dict(
                    id=int(m.group(1)), seconds=int(m.group(3)),
                    name=(m.group(4) or "").strip() or m.group(2), where=f"{path.relative_to(ROOT)}:{n}"))
            elif "ham.cooldownTalents[" in line and not line.lstrip().startswith("--"):
                raise SystemExit(f"{path.relative_to(ROOT)}:{n}: can't read this cooldown talent entry")
    return talents


def read_sections(path, defs):
    """Split a priority list file into sections: [(function, heading, [(line, var)])]."""
    sections, entries, heading, func, comment = [], [], "", "", []

    def close():
        nonlocal entries
        if entries:
            sections.append((func, heading, entries))
            entries = []

    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        s = line.strip()
        m = FUNC_RE.search(s)
        if m:
            close()
            func, heading, comment = m.group(1), "", []
            continue
        if s.startswith("--") and not s.startswith("---@"):
            close()
            comment.append(s.lstrip("- "))
            heading = " ".join(comment)
            continue
        comment = []
        if s in ("{", "},"):  # a group of potions of the same strength, part of the list around it
            continue
        m = ENTRY_RE.fullmatch(s)
        inserted = INSERT_RE.fullmatch(s)
        if m and m.group(1) in defs:
            entries.append((n, m.group(1)))
        elif inserted and inserted.group(1) in defs:  # in a section of its own: lists insert in any order
            close()
            entries.append((n, inserted.group(1)))
            close()
        elif s:
            close()
    close()
    return sections


def read_older(path, defs):
    """The blocks of a file's older list (getOlderFoodForRetail): [(expansion, [[(line, var)]])], a
    block's groups strongest first. An item outside a { } group is a group of its own."""
    blocks, group, inside = [], None, False
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        s = line.strip()
        if m := FUNC_RE.search(s):
            inside = "getOlder" in m.group(1)
        if not inside:
            continue
        if m := re.fullmatch(r"expansion = (\d+),", s):
            blocks.append((int(m.group(1)), []))
            group = None  # the { before it opened the block
        elif s == "{":
            group = []
        elif s == "},":
            if group:
                blocks[-1][1].append(group)
            group = None
        elif (m := ENTRY_RE.fullmatch(s)) and m.group(1) in defs:
            if group is None:
                blocks[-1][1].append([(n, m.group(1))])
            else:
                group.append((n, m.group(1)))
    return blocks


def read_lists(defs, files):
    """{flavor: {category: [sections]}}"""
    lists = defaultdict(dict)
    for flavor, fname in files.items():
        for cat in CATEGORIES:
            path = ROOT / "Core" / cat / f"{fname}.lua"
            if path.exists():
                lists[flavor][cat] = read_sections(path, defs)
    return lists


# ---- wago side ----------------------------------------------------------------------

def fetch(url, dest):
    dest.parent.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(".part")
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "AutoPotion wago_check"})
            with urllib.request.urlopen(req, timeout=600) as r, open(tmp, "wb") as f:
                while chunk := r.read(1 << 20):
                    f.write(chunk)
            tmp.replace(dest)
            return
        except urllib.error.HTTPError as e:
            if e.code in (400, 404):  # the table doesn't exist in this client (e.g. CraftingQuality in Classic)
                dest.write_bytes(b"")
                return
            if attempt == 2:
                raise SystemExit(f"download failed: {url}: {e}")
            time.sleep(2)
        except OSError as e:
            if attempt == 2:
                raise SystemExit(f"download failed: {url}: {e}")
            time.sleep(2)


def resolve_builds(cache, versions):
    """Newest client build for every TOC version: {flavor: [build, ...]}."""
    builds_file = cache / "builds.json"
    if not builds_file.exists() or time.time() - builds_file.stat().st_mtime > 6 * 3600:
        fetch(f"{WAGO}/api/builds", builds_file)
    known = [b for product in json.loads(builds_file.read_text()).values() for b in product]
    result = {}
    for flavor, vers in versions.items():
        result[flavor] = []
        for v in vers:
            matches = [b for b in known if b["version"].startswith(v + ".")]
            if not matches:
                print(f"NOTE     [{flavor}] no client build {v} on wago.tools yet, skipped")
                continue
            newest = max(matches, key=lambda b: int(b["version"].rsplit(".", 1)[1]))["version"]
            if newest not in result[flavor]:
                result[flavor].append(newest)
    return result


def download_tables(cache, builds, tables):
    jobs = [(b, t) for bs in builds.values() for b in bs for t in tables
            if not (cache / b / f"{t}.csv").exists()]
    if jobs:
        print(f"downloading {len(jobs)} tables from wago.tools (cached in {cache}) ...", file=sys.stderr)
    with ThreadPoolExecutor(6) as pool:
        list(pool.map(lambda j: fetch(f"{WAGO}/db2/{j[1]}/csv?build={j[0]}", cache / j[0] / f"{j[1]}.csv"), jobs))


def rows(cache, build, table):
    path = cache / build / f"{table}.csv"
    if not path.exists() or path.stat().st_size == 0:
        return
    with open(path, encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f)


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return 0.0


class Everything:
    """Stands in for a set of item IDs: Client then loads every item of the build."""

    def __contains__(self, item_id):
        return True


class Client:
    """The data of one client build, limited to the items in item_ids."""

    def __init__(self, cache, build, item_ids, with_spells, flavor=None):
        self.build = build
        self.flavor = flavor
        self.sparse = {int(r["ID"]): r for r in rows(cache, build, "ItemSparse") if int(r["ID"]) in item_ids}
        self.item = {int(r["ID"]): r for r in rows(cache, build, "Item") if int(r["ID"]) in item_ids}
        self.quality_tier = {r["ID"]: int(r["QualityTier"]) for r in rows(cache, build, "CraftingQuality")}
        self.item_spells = defaultdict(list)
        effects = list(rows(cache, build, "ItemEffect"))
        if effects and "ParentItemID" in effects[0]:
            links = ((int(e["ParentItemID"]), e) for e in effects)
        else:  # newer clients link items to effects through ItemXItemEffect
            by_id = {e["ID"]: e for e in effects}
            links = ((int(r["ItemID"]), by_id.get(r["ItemEffectID"])) for r in rows(cache, build, "ItemXItemEffect"))
        for item_id, e in links:
            if e and item_id in item_ids and e["TriggerType"] == "0":  # 0 = on use
                self.item_spells[item_id].append(int(e["SpellID"]))
        if with_spells:
            self._load_spells(cache)

    def _load_spells(self, cache):
        # spell effects, following triggered spells two levels deep
        self.effects = defaultdict(list)
        wanted = {s for spells in self.item_spells.values() for s in spells}
        loaded = set()
        for _ in range(3):
            todo = wanted - loaded
            if not todo:
                break
            for r in rows(cache, self.build, "SpellEffect"):
                sid = int(r["SpellID"])
                if sid in todo and r.get("DifficultyID", "0") == "0":
                    self.effects[sid].append(r)
            loaded |= todo
            wanted |= {int(num(r["EffectTriggerSpell"])) for s in todo for r in self.effects[s]
                       if triggers(r) and num(r["EffectTriggerSpell"]) > 0}
        # A new build's layout can come without column names yet (12.1.7 PTR:
        # Field_12_1_7_70493_000..); its first field is still Duration.
        durations = {r["ID"]: num(r.get("Duration", next((v for k, v in r.items() if k.startswith("Field_")), "0")))
                     for r in rows(cache, self.build, "SpellDuration")}
        self.duration = {int(r["SpellID"]): durations.get(r["DurationIndex"], 0)
                         for r in rows(cache, self.build, "SpellMisc")
                         if int(r["SpellID"]) in loaded and r.get("DifficultyID", "0") == "0"}
        # Retail: the descriptions of the items' own spells, where its buff food names its stats
        self.description = {}
        if self.flavor == "retail":
            on_use = {s for spells in self.item_spells.values() for s in spells}
            self.description = {int(r["ID"]): r["Description_lang"] for r in rows(cache, self.build, "Spell")
                                if int(r["ID"]) in on_use}

    def name(self, item_id):
        r = self.sparse.get(item_id)
        return r["Display_lang"] if r else None

    def amounts(self, item_id):
        """Health/mana restored: {'hp', 'hp%', 'mp', 'mp%'} (flat amounts and percentages), plus
        'scaled' when an amount depends on the player's level and can't be compared."""
        total = defaultdict(float)
        for spell in self.item_spells.get(item_id, []):
            self._spell_amounts(spell, total, 0)
        return total

    def strength(self, item_id, cat):
        """(kind, value) that compares what a Food or Drink item restores with others of its
        expansion: a share, a flat amount or, when it follows the player's level, the scaling
        coefficient over the whole eat. Only values of one kind compare. The War Within has
        coefficients of two scales, below 1 and in the hundreds, so those are two kinds."""
        amounts = self.amounts(item_id)
        if not amounts["scaled"]:
            return sort_value(cat, amounts)
        total = sum(self._coefficient(s, cat, 0) for s in self.item_spells.get(item_id, []))
        if total <= 0:  # Underspore Pod's mana is flat, its health isn't
            flat = amounts["mp" if cat in MANA_CATEGORIES else "hp"]
            return ("flat", round(flat, 1)) if flat > 1 else (None, 0)
        return ("large coefficient" if total > 100 else "coefficient"), round(total, 2)

    def _coefficient(self, spell, cat, depth):
        effects = self.effects.get(spell, [])
        per5 = defaultdict(float)
        for e in effects:
            if e["Effect"] == "6":
                per5[e["EffectAura"]] += num(e.get("Coefficient"))
        if cat in MANA_CATEGORIES:
            # the mana regen aura leaves its coefficient to the dummy aura on many drinks
            value = per5.get("85", 0) or ("85" in per5 and per5.get("226", 0))
        else:
            value = per5.get("84", 0)
        total = value * self.duration.get(spell, 0) / 5000
        for e in effects:
            if e["Effect"] in ("64", "140") and depth < 2 and num(e["EffectTriggerSpell"]) > 0:
                total += self._coefficient(int(num(e["EffectTriggerSpell"])), cat, depth + 1)
        return total

    def buff_kinds(self, item_id):
        """The buff kinds of the buff that eating the item leaves: from the description where its
        spell has one in the Spell table (Retail), else from the aura types of the long auras
        among the spells eating triggers. Other for feasts, which place an object (Retail's
        descriptions say "Place a ... for all players to enjoy!", whatever stats they name), and
        when nothing names a stat (buffs like run speed)."""
        kinds = set()
        spells = self.item_spells.get(item_id, [])
        descriptions = [self.description[s] for s in spells if s in self.description]
        if any(re.match(r"\s*Place an? ", d) for d in descriptions):
            return {"other"}
        if descriptions:
            # the stats follow the last "gain" ("... become Well Fed, gaining 30 Haste ...")
            m = re.search(r".*\bgain(?:ing)?\s(.*)", " ".join(descriptions), re.I | re.S)
            text = m.group(1).lower() if m else ""
            kinds = {kind for words, kind in DESCRIPTION_KINDS if words in text}
        else:
            seen, todo = set(), list(spells)
            while todo:
                spell = todo.pop()
                if spell in seen:
                    continue
                seen.add(spell)
                dur = self.duration.get(spell, 0)
                is_buff = dur > MAX_RESTORE_MS or dur < 0
                for e in self.effects.get(spell, []):
                    eff, aura = e["Effect"], e["EffectAura"]
                    trigger = int(num(e["EffectTriggerSpell"]))
                    if trigger and triggers(e):
                        todo.append(trigger)
                    if eff == "6" and is_buff:
                        kinds |= self._aura_kinds(aura, int(num(e.get("EffectMiscValue_0"))))
        return kinds or {"other"}

    @staticmethod
    def _aura_kinds(aura, misc):
        if aura == "29":
            return set(STAT_KINDS.values()) if misc == -1 else {STAT_KINDS[misc]} if misc in STAT_KINDS else set()
        if aura in AURA_KINDS:
            return {AURA_KINDS[aura]}
        if aura in MANA_REGEN_AURAS:
            return {"mpRegen"} if misc == 0 else set()
        if aura in RESISTANCE_AURAS:
            return ({"armor"} if misc & 1 else set()) | ({"resist"} if misc & 126 else set())
        if aura == "30":
            return {"fishing"} if misc == FISHING_SKILL else set()
        if aura == "189":
            return {kind for bit, kind in RATING_KINDS.items() if misc & (1 << bit)}
        return set()

    def _spell_amounts(self, spell, total, depth):
        effects = self.effects.get(spell, [])
        auras = {e["EffectAura"] for e in effects if e["Effect"] == "6"}
        dur = self.duration.get(spell, 0)
        short = 0 < dur <= MAX_RESTORE_MS
        # Cata and later carry the per-5-sec amount on a PERIODIC_DUMMY aura next to the
        # MOD_REGEN/MOD_POWER_REGEN aura; then the regen aura's own value is not the amount.
        dummy_aura = None
        if any(e["Effect"] == "6" and e["EffectAura"] == "226"
               and (num(e.get("EffectBasePoints")) or num(e.get("EffectBasePointsF"))) > 0 for e in effects):
            dummy_aura = "85" if "85" in auras else "84" if "84" in auras else None
        for e in effects:
            eff, aura = e["Effect"], e["EffectAura"]
            mana = num(e.get("EffectMiscValue_0")) == 0  # power type 0 = mana
            base = num(e.get("EffectBasePoints")) or num(e.get("EffectBasePointsF"))
            die = num(e.get("EffectDieSides"))
            val = base + ((die + 1) / 2 if die > 1 else die)  # classic clients roll base + 1..die
            period = num(e["EffectAuraPeriod"])
            ticks = dur / period if period > 0 and dur > 0 else 0
            key, amount = None, 0
            if eff == "10":                        # HEAL
                key, amount = "hp", val
            elif eff == "136":                     # HEAL_PCT
                key, amount = "hp%", val
            elif eff == "30" and mana:             # ENERGIZE
                key, amount = "mp", val
            elif eff == "137" and mana:            # ENERGIZE_PCT
                key, amount = "mp%", val
            elif eff == "6" and short:
                if aura == "8":                    # PERIODIC_HEAL
                    key, amount = "hp", val * ticks
                elif aura == "20":                 # OBS_MOD_HEALTH (percent per tick)
                    key, amount = "hp%", val * ticks
                elif aura == "21" and mana:        # OBS_MOD_POWER (percent per tick)
                    key, amount = "mp%", val * ticks
                elif aura == "24" and mana:        # PERIODIC_ENERGIZE
                    key, amount = "mp", val * ticks
                elif aura == "84" and dummy_aura != "84":  # MOD_REGEN: health per 5 sec while eating
                    key, amount = "hp", val * dur / 5000
                elif aura == "85" and mana and dummy_aura != "85":  # MOD_POWER_REGEN: mana per 5 sec
                    key, amount = "mp", val * dur / 5000
                elif aura == "226" and val > 0 and dummy_aura:  # PERIODIC_DUMMY with the amount
                    key, amount = "mp" if dummy_aura == "85" else "hp", val * dur / 5000
                elif aura == "226" and base <= 1 and num(e.get("Coefficient")) > 0 and auras & {"84", "85"}:
                    # the scaling coefficient on the dummy aura, none on the regen aura next to it
                    # (most of Retail's older drinks)
                    key = "mp" if "85" in auras else "hp"
            if key:
                # a base of 0/1 with a scaling coefficient is a placeholder: the game computes the
                # amount from the player's level instead (Retail potions, old food in Mists)
                if base <= 1 and num(e.get("Coefficient")) > 0:
                    total["scaled"] += 1
                else:
                    total[key] += amount
            if eff in ("64", "140") and depth < 2 and num(e["EffectTriggerSpell"]) > 0:
                self._spell_amounts(int(num(e["EffectTriggerSpell"])), total, depth + 1)


# ---- checks -------------------------------------------------------------------------

def norm(s):
    return (s or "").replace("’", "'").replace("“", '"').replace("”", '"').strip().lower()


def base_name(name):
    """A Fleeting potion does what the normal one of the same quality does; it just expires."""
    return re.sub(r"^fleeting ", "", norm(name))


def rank_of(var):
    m = re.search(r'R?(\d)$', var)
    return int(m.group(1)) if m else None


def sort_value(cat, amounts):
    """(kind, value) used to compare two entries; kind None means not comparable."""
    flat, pct = ("mp", "mp%") if cat in MANA_CATEGORIES else ("hp", "hp%")
    if amounts["scaled"]:
        return None, 0
    if amounts[flat] > 1:
        return "flat", round(amounts[flat], 1)
    if amounts[pct] > 0:
        return "pct", round(amounts[pct], 1)
    return None, 0


def misplaced(values):
    """Indices outside the longest non-increasing subsequence: the fewest entries to move."""
    n = len(values)
    best, prev = [1] * n, [-1] * n
    for i in range(n):
        for j in range(i):
            if values[j] >= values[i] and best[j] + 1 > best[i]:
                best[i], prev[i] = best[j] + 1, j
    keep = set()
    i = max(range(n), key=lambda k: best[k]) if n else -1
    while i != -1:
        keep.add(i)
        i = prev[i]
    return [i for i in range(n) if i not in keep]


def unit(cat, kind):
    what = "mana" if cat in MANA_CATEGORIES else "health"
    return f"% {what}" if kind == "pct" else f" {what}"


# (var, flavor) pairs whose recorded restore amounts were reported: Food and Drink share items
checked_restores = set()
# the same for the buff kinds of buff food
checked_buffs = set()
# food and drinks whose long buff isn't the food buff, so they count as plain: {var: what it leaves}
NOT_FOOD_BUFFS = {
    "poachedSunscaleSalmon": "Health Regeneration, a few health every 5 s (not Well Fed)",
    "bottledAlteracSpringWater": "a small Spirit buff (not Well Fed)",
}


def check_order(flavor, cat, fname, sections, defs, client, dump, out):
    path = f"Core/{cat}/{fname}.lua"
    for func, heading, entries in sections:
        info = []
        for line, var in entries:
            d = defs[var]
            amounts = client.amounts(d["id"])
            kind, value = sort_value(cat, amounts)
            cq = (client.item.get(d["id"]) or {}).get("CraftingQualityID") or "0"
            info.append(dict(line=line, var=var, id=d["id"], kind=kind, value=value, amounts=amounts,
                             name=base_name(client.name(d["id"]) or d["name"]), tier=client.quality_tier.get(cq, 0)))
        if dump:
            print(f"\n[{flavor}] {path} {func}: {heading or '(no comment)'}")
            for e in info:
                a = e["amounts"]
                shown = "  ".join(f"{k}={a[k]:g}" for k in ("hp", "hp%", "mp", "mp%", "scaled") if a[k])
                print(f"  {path}:{e['line']:<4} {e['var']:<40} {e['id']:<7} {shown or '-'}")
        if cat in RESTORE_CATEGORIES:
            for e in info:
                d = defs[e["var"]]
                want, have = restores_from_client(e["amounts"]), recorded_restores(d["tags"], flavor)
                if want != have and (d["var"], flavor) not in checked_restores:
                    checked_restores.add((d["var"], flavor))
                    out.append(f"RESTORE  [{flavor}] {d['where']} {e['var']} ({e['id']}) records "
                               f"{lua_restores(have)} but restores {lua_restores(want)} in this client")
                if d["tags"].get("buffFood") and (d["var"], flavor) not in checked_buffs:
                    checked_buffs.add((d["var"], flavor))
                    want, have = client.buff_kinds(e["id"]), recorded_buff_kinds(d["tags"], flavor)
                    if want != have:
                        out.append(f"BUFF     [{flavor}] {d['where']} {e['var']} ({e['id']}) records buff = "
                                   f"{lua_buff_kinds(have)} but its buff raises {lua_buff_kinds(want)} "
                                   f"in this client")
                elif (not d["tags"].get("buffFood") and d["var"] not in NOT_FOOD_BUFFS
                      and (d["var"], flavor) not in checked_buffs):
                    checked_buffs.add((d["var"], flavor))
                    kinds = client.buff_kinds(e["id"])
                    if kinds != {"other"}:
                        out.append(f"BUFF     [{flavor}] {d['where']} {e['var']} ({e['id']}) isn't marked as buff "
                                   f"food but leaves a buff that raises {lua_buff_kinds(kinds)} in this client")
        if re.search(UNORDERED, heading, re.I):
            continue
        for kind in ("flat", "pct"):
            group = [e for e in info if e["kind"] == kind]
            for i in misplaced([e["value"] for e in group]):
                e = group[i]
                lower = next((p for p in reversed(group[:i]) if p["value"] < e["value"]), None)
                if lower:
                    why = f"listed below {lower['var']} ({lower['value']:g}{unit(cat, kind)})"
                else:
                    higher = next((p for p in group[i + 1:] if p["value"] > e["value"]), e)
                    why = f"listed above {higher['var']} ({higher['value']:g}{unit(cat, kind)})"
                out.append(f"ORDER    [{flavor}] {path}:{e['line']} {e['var']} ({e['id']}) restores "
                           f"{e['value']:g}{unit(cat, kind)} but is {why}")
        for i, e in enumerate(info):
            for later in info[i + 1:]:
                if e["tier"] and later["tier"] > e["tier"] and later["name"] == e["name"]:
                    out.append(f"ORDER    [{flavor}] {path}:{e['line']} {e['var']} (quality {e['tier']}) is listed "
                               f"above {later['var']} (quality {later['tier']}) of the same item")


def check_older(flavor, cat, fname, defs, client, out):
    """Checks an older list's blocks against the client: the expansion, the groups, their order."""
    path = f"Core/{cat}/{fname}.lua"
    blocks = read_older(ROOT / path, defs)
    for (newer, _), (older, _) in zip(blocks, blocks[1:]):
        if newer <= older:
            out.append(f"ORDER    [{flavor}] {path} lists expansion {older} below {newer}")
    for expansion, groups in blocks:
        weakest = {}  # kind -> (value, var) of the last group of that kind
        for group in groups:
            strengths = []
            for line, var in group:
                item_id = defs[var]["id"]
                strengths.append(client.strength(item_id, cat))
                # none (-3) counts as the oldest
                filed = max(0, int(num((client.sparse.get(item_id) or {}).get("ExpansionID"))))
                if filed != expansion:
                    out.append(f"ORDER    [{flavor}] {path}:{line} {var} ({item_id}) is listed under expansion "
                               f"{expansion} but the client files it under {filed}")
                if strengths[-1] != strengths[0]:
                    out.append(f"ORDER    [{flavor}] {path}:{line} {var} ({item_id}) restores {strengths[-1]} "
                               f"but shares a group with {group[0][1]}, {strengths[0]}")
            (line, var), (kind, value) = group[0], strengths[0]
            if kind in weakest and value >= weakest[kind][0]:
                out.append(f"ORDER    [{flavor}] {path}:{line} {var} ({defs[var]['id']}) restores {value:g} "
                           f"({kind}) but is listed below {weakest[kind][1]}, {weakest[kind][0]:g}")
            weakest[kind] = (value, var)


def read_skip_list():
    """The groups of scripts/missing_skip.json for the --missing report, regexes compiled."""
    groups = json.loads((ROOT / "scripts" / "missing_skip.json").read_text(encoding="utf-8"))
    for group in groups:
        group["names"] = re.compile(group.get("names") or r"(?!)")
        group["items"] = {int(i) for i in group.get("items", {})}
    return groups


def skipped(groups, flavor, item_id, name):
    return any(flavor in g["flavors"] and (item_id in g["items"] or g["names"].search(name)) for g in groups)


def listed_ids(fname, defs):
    """The IDs of every item a flavor's list files name, however they add it."""
    ids = set()
    for cat in CATEGORIES:
        path = ROOT / "Core" / cat / f"{fname}.lua"
        if path.exists():
            ids |= {defs[v]["id"] for v in re.findall(r'ham\.(\w+)', path.read_text(encoding="utf-8")) if v in defs}
    return ids


def report_missing(cache, flavor, fname, build, defs, groups, out, notes):
    """A MISSING line for each item of the build that restores health or mana on use, on no list."""
    client = Client(cache, build, Everything(), with_spells=True)
    listed = listed_ids(fname, defs)
    for item_id in sorted(client.item_spells):
        if item_id in listed:
            continue
        sparse, item = client.sparse.get(item_id), client.item.get(item_id) or {}
        amounts = client.amounts(item_id)
        restores = {k: round(amounts[k], 1) for k in ("hp", "hp%", "mp", "mp%", "scaled") if amounts[k]}
        name = sparse["Display_lang"] if sparse else ""
        if not restores or skipped(groups, flavor, item_id, name):
            continue
        shown = "  ".join(f"{k}={v:g}" for k, v in restores.items())
        if sparse:
            out.append(f"MISSING  [{flavor}] {item_id} {name} (class {item.get('ClassID')}.{item.get('SubclassID')}) "
                       f"{shown}")
        else:
            # wago's exports lack rows that are encrypted or only delivered by hotfix
            notes.append(f"NOTE     [{flavor}] {item_id} has no name in wago's data (encrypted or hotfix "
                         f"item?) {shown}")


def check_cooldown_talents(cache, flavor, build, talents, out):
    """Each talent is in the build's talent tree and has a cooldown aura of -seconds."""
    ids = {t["id"] for t in talents}
    tree = {int(r["SpellID"]) for r in rows(cache, build, "TraitDefinition")}
    for r in rows(cache, build, "Talent"):
        tree |= {int(r[f"SpellRank_{i}"]) for i in range(9) if num(r.get(f"SpellRank_{i}"))}
    if not tree:
        out.append(f"ERROR    [{flavor}] TraitDefinition and Talent of {build} are missing, cooldown talents not checked")
        return
    in_tree = tree & ids
    amounts = defaultdict(list)
    for r in rows(cache, build, "SpellEffect"):
        sid = int(r["SpellID"])
        if sid in ids and r["Effect"] == "6" and r.get("DifficultyID", "0") == "0" and (
                r["EffectAura"] == CATEGORY_COOLDOWN_AURA
                or (r["EffectAura"] in SPELL_MOD_AURAS and r["EffectMiscValue_0"] == SPELL_MOD_COOLDOWN)):
            # Wrath's rows leave EffectBasePointsF at 0: the amount is base points plus a roll of
            # 1..die sides, and these talents roll 1
            amount = num(r.get("EffectBasePointsF"))
            if not amount:
                amount = num(r.get("EffectBasePoints")) + min(num(r.get("EffectDieSides")), 1)
            amounts[sid].append(amount)
    for t in talents:
        what = f"[{flavor}] {t['where']} cooldown talent {t['name']} ({t['id']})"
        if t["id"] not in in_tree:
            out.append(f"ERROR    {what} is not in the talent tree of {build}")
        elif not amounts[t["id"]]:
            out.append(f"ERROR    {what} has no cooldown-modifying aura in {build}")
        elif -t["seconds"] * 1000 not in amounts[t["id"]]:
            found = ", ".join(f"{-a / 1000:g}" for a in amounts[t["id"]])
            out.append(f"ERROR    {what} takes off {found} s in {build}, not {t['seconds']} s")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--flavor", nargs="*")
    ap.add_argument("--no-order", action="store_true")
    ap.add_argument("--dump", action="store_true")
    ap.add_argument("--missing", action="store_true")
    ap.add_argument("--verbose", action="store_true")
    ap.add_argument("--cache", type=Path, default=Path(
        os.environ.get("AUTOPOTION_WAGO_CACHE")
        or Path(os.environ.get("WOW_DATA_CACHE") or Path.home() / ".cache" / "wow-data") / "db2"))
    args = ap.parse_args()

    toc = read_toc()
    versions = toc
    if args.flavor:
        unknown = set(args.flavor) - set(versions)
        if unknown:
            raise SystemExit(f"unknown flavor: {', '.join(sorted(unknown))} (have: {', '.join(versions)})")
        versions = {f: v for f, v in versions.items() if f in args.flavor}
    files = {fl: fname for fl, fname in TOC_FLAVORS.values() if fl in versions}
    defs = read_definitions()
    lists = read_lists(defs, files)
    item_ids = {d["id"] for d in defs.values()}
    talents = read_cooldown_talents(files)

    builds = resolve_builds(args.cache, versions)
    if args.missing:
        download_tables(args.cache, {fl: bs[-1:] for fl, bs in builds.items()}, ITEM_TABLES + SPELL_TABLES)
        out, notes, groups = [], [], read_skip_list()
        for fl, bs in builds.items():
            if bs:
                report_missing(args.cache, fl, files[fl], bs[-1], defs, groups, out, notes)
        for line in notes + out:
            print(line)
        print(f"{len(out)} item(s) missing" if out else "ok", file=sys.stderr)
        sys.exit(1 if out else 0)
    download_tables(args.cache, builds, ITEM_TABLES + ([] if args.no_order else SPELL_TABLES))
    download_tables(args.cache, {fl: bs[-1:] for fl, bs in builds.items() if fl in talents}, TALENT_TABLES)
    if not args.no_order and builds.get("retail"):
        download_tables(args.cache, {"retail": builds["retail"][-1:]}, ["Spell"])  # buff food descriptions
    clients = {fl: [Client(args.cache, b, item_ids, with_spells=not args.no_order and b == bs[-1], flavor=fl) for b in bs]
               for fl, bs in builds.items()}
    for fl, cs in clients.items():
        print(f"{fl:<8} {', '.join(c.build for c in cs) or '-'}", file=sys.stderr)

    out = []
    # names: an ID whose name matches no client points to another item. Items get renamed
    # between clients, so this is only conclusive when every client is loaded.
    partial = set(versions) != set(toc)
    listed = {var for cats in lists.values() for sections in cats.values() for _, _, entries in sections
              for _, var in entries}
    for d in defs.values():
        if partial and d["var"] not in listed:
            continue
        names = {c.name(d["id"]) for cs in clients.values() for c in cs} - {None}
        if names and not any(norm(n) == norm(d["name"]) for n in names):
            level = "NOTE    " if partial else "ERROR   "
            out.append(f"{level} {d['where']} {d['var']} ({d['id']}) is \"{d['name']}\" in the addon but "
                       f"{' / '.join(sorted(names))} in the game" + (" (run without --flavor to confirm)"
                                                                       if partial else ""))
    for fl, cats in lists.items():
        cs = clients.get(fl) or []
        if not cs:
            continue
        seen = set()
        for cat, sections in cats.items():
            for func, heading, entries in sections:
                for line, var in entries:
                    d = defs[var]
                    where = f"Core/{cat}/{files[fl]}.lua:{line}"
                    if (var, cat) in seen:
                        continue
                    seen.add((var, cat))
                    sparse = next((c.sparse[d["id"]] for c in cs if d["id"] in c.sparse), None)
                    item = next((c.item[d["id"]] for c in cs if d["id"] in c.item), None)
                    if not sparse:
                        # wago's exports lack rows that are encrypted or only delivered by hotfix,
                        # so an Item row or an on-use effect still means the item exists
                        if item or any(d["id"] in c.item_spells for c in cs):
                            out.append(f"NOTE     [{fl}] {where} {var} ({d['id']}) is only partly in wago's data "
                                       f"(encrypted or hotfix item?), check it on Wowhead")
                        else:
                            out.append(f"ERROR    [{fl}] {where} {var} ({d['id']}) \"{d['name']}\" does not "
                                       f"exist in this client")
                        continue
                    if sparse["Display_lang"].upper().startswith("UNUSED"):
                        out.append(f"ERROR    [{fl}] {where} {var} ({d['id']}) is \"{sparse['Display_lang']}\" "
                                   f"in this client")
                        continue
                    if args.verbose and norm(sparse["Display_lang"]) != norm(d["name"]):
                        out.append(f"NOTE     [{fl}] {where} {var} ({d['id']}) is called "
                                   f"\"{sparse['Display_lang']}\" in this client")
                    if item and item["ClassID"] != "0" and d["id"] not in NOT_CONSUMABLE_CLASS_OK:
                        out.append(f"ERROR    [{fl}] {where} {var} ({d['id']}) is not a consumable "
                                   f"(item class {item['ClassID']}/{item['SubclassID']})")
                    cq = (item or {}).get("CraftingQualityID") or "0"
                    tier = next((c.quality_tier[cq] for c in cs if cq in c.quality_tier), 0)
                    rank = rank_of(var)
                    if tier and rank and rank != tier:
                        out.append(f"ERROR    [{fl}] {where} {var} ({d['id']}) has crafting quality {tier}, "
                                   f"not {rank}")
                    # firstAid: the First Aid rank a bandage needs (an unusable item below it);
                    # Retail has no First Aid and ignores the tag
                    if fl != "retail":
                        needs = int(num(sparse.get("RequiredSkillRank"))) \
                            if int(num(sparse.get("RequiredSkill"))) in FIRST_AID_SKILLS else 0
                        tagged = int(d["tags"].get("firstAid", 0))
                        if needs != tagged:
                            out.append(f"ERROR    [{fl}] {d['where']} {var} ({d['id']}) needs skill "
                                       f"{sparse.get('RequiredSkill')} at {needs}, but its firstAid tag "
                                       f"says {tagged or 'nothing'}")
        if not args.no_order:
            for cat, sections in cats.items():
                check_order(fl, cat, files[fl], sections, defs, cs[-1], args.dump, out)
                if cat in RESTORE_CATEGORIES:
                    check_older(fl, cat, files[fl], defs, cs[-1], out)

    for fl, ts in talents.items():
        if builds.get(fl):
            check_cooldown_talents(args.cache, fl, builds[fl][-1], ts, out)

    for line in out:
        print(line)
    failed = sum(1 for line in out if line.startswith(("ERROR", "ORDER", "RESTORE", "BUFF")))
    print(f"{failed} problem(s) found" if failed else "ok", file=sys.stderr)
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
