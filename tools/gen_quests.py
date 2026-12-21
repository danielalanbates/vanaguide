#!/usr/bin/env python3
"""Vanaguide :: tools/gen_quests.py

Build the quest database from LandSandBoat's server scripts.

Why the server and not a wiki: every private server this addon can run on IS a
LandSandBoat (or AirSkyBoat) server, so its scripts are not a description of the quests —
they are the quests. Each quest file states its log area and quest id, the coordinates of
the NPCs involved, what it awards, and which quest it requires, in a form that does not
drift from what the player will actually experience. Wiki text is prose about the same
facts, under licences that do not permit redistribution; these are the facts.

The generated file holds ids, coordinates and names — game data, not LandSandBoat's code
or prose. Nothing is copied out of their scripts.

    tools/gen_quests.py <path to a LandSandBoat checkout> [-o Vanaguide/data/quests.lua]

Copyright (c) 2026 Bates LLC.  All rights reserved.
"""
import argparse
import os
import re
import sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lsbdata  # noqa: E402

AREA_LOG = {
    'sandoria': 'sandoria', 'bastok': 'bastok', 'windurst': 'windurst',
    'jeuno': 'jeuno', 'otherAreas': 'other', 'outlands': 'outlands',
    'ahtUrhgan': 'ahturhgan', 'crystalWar': 'wotg', 'abyssea': 'abyssea',
    'adoulin': 'adoulin', 'coalition': 'coalition',
}
# A prerequisite names its log the server's way (CRYSTAL_WAR); the guides key it the client's
# way (wotg). data/quests.lua carries the same table as Q.canonical_area.
AREA_ALIASES = {
    'other_areas': 'other', 'otherareas': 'other',
    'aht_urhgan': 'ahturhgan',
    'crystal_war': 'wotg', 'crystalwar': 'wotg',
}


def canonical_area(area):
    value = str(area).lower()
    return AREA_ALIASES.get(value, value)


def parse_ids(root):
    """scripts/globals/quests.lua -> {lsb area: {CONST: id}}"""
    path = os.path.join(root, 'scripts/globals/quests.lua')
    text = open(path, encoding='utf-8').read()
    out, area = defaultdict(dict), None
    for line in text.splitlines():
        m = re.search(r"\[xi\.quest\.area\[xi\.questLog\.(\w+)\]\]", line)
        if m:
            area = m.group(1)
            continue
        m = re.match(r"\s*([A-Z][A-Z0-9_]+)\s*=\s*(\d+)", line)
        if m and area:
            out[area][m.group(1)] = int(m.group(2))
    return out


def parse_key_items(root):
    out = {}
    lua_path = os.path.join(root, 'scripts/enum/key_item.lua')
    if os.path.exists(lua_path):
        with open(lua_path, encoding='utf-8', errors='replace') as fh:
            for line in fh:
                m = re.match(r"\s*([A-Z][A-Z0-9_]+)\s*=\s*(\d+)", line)
                if m:
                    out[m.group(1)] = int(m.group(2))
        return out
    yaml_path = os.path.join(root, 'data/enums/key_item.yaml')
    if os.path.exists(yaml_path):
        in_values = False
        with open(yaml_path, encoding='utf-8', errors='replace') as fh:
            for line in fh:
                if line.startswith('values:'):
                    in_values = True
                    continue
                if in_values:
                    if line and not line[0].isspace():
                        break
                    m = re.match(r"^\s+([a-z0-9_]+)\s*:\s*(\d+)", line)
                    if m:
                        out[m.group(1).upper()] = int(m.group(2))
    return out


def parse_items(root):
    """scripts/enum/item.lua -> {NAME: id}, so a quest's `item = xi.item.HORN_RING` reward
    becomes something the gear finder can point at."""
    out = {}
    path = os.path.join(root, 'scripts/enum/item.lua')
    if not os.path.exists(path):
        return out
    with open(path, encoding='utf-8', errors='replace') as fh:
        for line in fh:
            m = re.match(r"\s*([A-Z][A-Z0-9_]*)\s*=\s*(\d+)", line)
            if m:
                out[m.group(1)] = int(m.group(2))
    return out


# Upstream script headers with a copy-pasted title (checked against scripts/globals/quests.lua).
TITLE_FIXES = {
    ('sandoria', 60): "The General's Secret",   # The_Generals_Secret.lua says "A Sentry's Peril"
}


def quest_start(text, lines, title, server):
    """Who gives the quest and where: {'zone', 'x', 'y', 'z', 'npc', 'place', 'from'} or None.

    A quest header lists everyone involved -- the giver first, then where it is turned in, a
    door on the way, the objective. Each line is read through lsbdata.header_places, so a
    door's internal name, a misspelt name or a mistyped coordinate resolves to the entity the
    server actually spawns. In order:

    1. The header's first positioned line, when the server has something standing there.
    2. The script's own "quest available" section: whoever it lets start the quest. This is
       what a first line the server cannot place gives way to -- "Datta : !pos -43.9 -10 -2.4
       237" puts Rabao's Datta in the Metalworks, and the section says Rabao.
    3. The first line as a place: "Region !pos -389 13 -445 68" is the trigger region What
       Friends Are For starts in (the script's trigger area 2, which the zone never registers).
    4. A later header line the server can place.
    5. A header naming the NPC without a coordinate ("Dominion Sergeant (Nanaa Mihgo's Camp)").
    6. A "!zone" header.
    """
    places = lsbdata.header_places(text, lines, server)
    if places and places[0]['hit'] is not None:
        return lsbdata.start_from_header(places[0])
    found = lsbdata.script_start(text, server, 'quest')
    if found is not None:
        return lsbdata.start_from_script(found)
    if places and places[0]['zone'] is not None:
        return lsbdata.start_from_header(places[0])
    later = next((p for p in places if p['hit'] is not None), None)
    if later is not None:
        return lsbdata.start_from_header(later)
    named = lsbdata.header_named(text, lines, title, server)
    if named is not None:
        return named
    zone = lsbdata.header_zone(lines)
    if zone is not None:
        return {'zone': zone, 'x': None, 'y': None, 'z': None, 'npc': None, 'place': None}
    return None


def parse_quest(path, ids, key_items, item_ids, server=None):
    with open(path, encoding='utf-8', errors='replace') as fh:
        text = fh.read()

    m = re.search(r"Quest:new\(\s*xi\.questLog\.(\w+)\s*,\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text)
    is_helper = False
    if m:
        log_area, id_area, const = m.groups()
    else:
        # Helper-constructed quests in scripts/quests/jeuno/ (Gobbiebag Part I-X, Borghertz's Hands):
        # `questId = xi.quest.id.jeuno.THE_GOBBIEBAG_PART_I`
        hm = re.search(r"\bquestId\s*=\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text)
        if not hm or 'hiddenQuests' in path:
            return None
        id_area, const = hm.groups()
        log_area = id_area.upper()
        is_helper = True
    qid = ids.get(log_area, {}).get(const)
    if qid is None:
        # The id table is keyed by the area *name*; a few files name a different one.
        for area_ids in ids.values():
            if const in area_ids:
                qid = area_ids[const]
                break
    if qid is None:
        return None

    lines = text.splitlines()
    title = lines[1].lstrip('- ').strip() if len(lines) > 1 else const.title()

    # Header comments: "-- Balasiel : !pos -136 -11 64 230". Preserve every marker as
    # reference data, as the comment states it. The quest-giver waypoint is quest_start()'s:
    # the same header read against the server.
    locations = []
    for line in lines[:40]:
        m = re.match(r"--\s*(.+?)\s*:\s*!pos\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(\d+)", line)
        if m:
            locations.append({
                'name': m.group(1).strip(),
                'x': float(m.group(2)), 'y': float(m.group(3)), 'z': float(m.group(4)),
                'zone': int(m.group(5)),
            })
    npc = quest_start(text, lines, title, server) if server is not None else (locations[0] if locations else None)
    # Borghertz's Hands helper quests list Torch first in the header comment, but every one of
    # them starts by talking to Guslam in Upper Jeuno (zone 244).
    if is_helper and const.startswith('BORGHERTZS_') and server is not None:
        guslam = server.npcs.get((244, 'guslam'))
        if guslam:
            gx, gy, gz, gname = guslam[0]
            npc = {'zone': 244, 'x': gx, 'y': gy, 'z': gz, 'npc': gname, 'place': None}

    reward_ki = None
    m = re.search(r"keyItem\s*=\s*xi\.ki\.([A-Z0-9_]+)", text)
    if m:
        reward_ki = key_items.get(m.group(1))

    # Reward items: `item = xi.item.HORN_RING`, or a list of them. These are the other half of
    # "where does this gear come from" -- a quest reward is a source you can be routed to, and
    # nothing drops or sells it.
    reward_items = []
    for m in re.finditer(r"(?:item|handAFId)\s*=\s*xi\.item\.([A-Z0-9_]+)", text):
        iid = item_ids.get(m.group(1))
        if iid is not None and iid not in reward_items:
            reward_items.append(iid)
    for m in re.finditer(r"item\s*=\s*\{([^}]*)\}", text):
        for n in re.finditer(r"xi\.item\.([A-Z0-9_]+)", m.group(1)):
            iid = item_ids.get(n.group(1))
            if iid is not None and iid not in reward_items:
                reward_items.append(iid)

    level = None
    m = re.search(r"getMainLvl\(\)\s*>=\s*(\d+)", text)
    if m:
        level = int(m.group(1))

    prereq = None
    m = re.search(r"hasCompletedQuest\(\s*xi\.questLog\.(\w+)\s*,\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text)
    if m:
        p_log, _, p_const = m.groups()
        p_id = ids.get(p_log, {}).get(p_const)
        if p_id is not None:
            prereq = (canonical_area(p_log), p_id)
    elif is_helper:
        pm = re.search(r"requiredLogId\s*=\s*xi\.questLog\.(\w+).*?requiredQuestId\s*=\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text, re.S)
        if pm:
            p_log, _, p_const = pm.groups()
            p_id = ids.get(p_log, {}).get(p_const)
            if p_id is not None:
                prereq = (canonical_area(p_log), p_id)
        else:
            pm = re.search(r"\bprerequisite\s*=\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text)
            if pm:
                p_area, p_const = pm.groups()
                p_id = ids.get(p_area.upper(), {}).get(p_const)
                if p_id is not None:
                    prereq = (canonical_area(AREA_LOG.get(p_area, p_area)), p_id)

    return {
        'area': canonical_area(AREA_LOG.get(id_area, id_area)),
        'id': qid,
        'name': TITLE_FIXES.get((AREA_LOG.get(id_area, id_area.lower()), qid), title),
        'npc': npc,
        'locations': locations,
        'key_item': reward_ki,
        'items': reward_items,
        'level': level,
        'prereq': prereq,
    }


# Known punctuation / apostrophe / hyphenated FFXI quest titles for legacy NPC-script quests
# whose constant names in scripts/globals/quests.lua lose punctuation.
LEGACY_TITLES = {
    'A_BOYS_DREAM': "A Boy's Dream",
    'A_CRAFTSMANS_WORK': "A Craftsman's Work",
    'A_MINSTREL_IN_DESPAIR': "A Minstrel in Despair",
    'A_POSE_BY_ANY_OTHER_NAME': "A Pose by Any Other Name",
    'A_POTTERS_PREFERENCE': "A Potter's Preference",
    'A_TASTE_OF_HONEY': "A Taste of Honey",
    'AN_EMPTY_VESSEL': "An Empty Vessel",
    'AN_EXPLORERS_FOOTSTEPS': "An Explorer's Footsteps",
    'BORGHERTZS_CALLING_HANDS': "Borghertz's Calling Hands",
    'BORGHERTZS_CHASING_HANDS': "Borghertz's Chasing Hands",
    'BORGHERTZS_DRAGON_HANDS': "Borghertz's Dragon Hands",
    'BORGHERTZS_ELUSIVE_HANDS': "Borghertz's Elusive Hands",
    'BORGHERTZS_HARMONIOUS_HANDS': "Borghertz's Harmonious Hands",
    'BORGHERTZS_HEALING_HANDS': "Borghertz's Healing Hands",
    'BORGHERTZS_LOYAL_HANDS': "Borghertz's Loyal Hands",
    'BORGHERTZS_LURKING_HANDS': "Borghertz's Lurking Hands",
    'BORGHERTZS_SHADOWY_HANDS': "Borghertz's Shadowy Hands",
    'BORGHERTZS_SNEAKY_HANDS': "Borghertz's Sneaky Hands",
    'BORGHERTZS_SORCEROUS_HANDS': "Borghertz's Sorcerous Hands",
    'BORGHERTZS_STALWART_HANDS': "Borghertz's Stalwart Hands",
    'BORGHERTZS_STRIKING_HANDS': "Borghertz's Striking Hands",
    'BORGHERTZS_VERMILLION_HANDS': "Borghertz's Vermillion Hands",
    'BORGHERTZS_WARRING_HANDS': "Borghertz's Warring Hands",
    'BORGHERTZS_WILD_HANDS': "Borghertz's Wild Hands",
    'CHASING_QUOTAS': "Chasing Quotas",
    'CHILDREN_OF_THE_RUNE': "Children of the Rune",
    'CATCH_IT_IF_YOU_CAN': "Catch It If You Can!",
    'DONT_FORGET_THE_ANTIDOTE': "Don't Forget the Antidote",
    'FISTFUL_OF_FURY': "Fistful of Fury",
    'FLYERS_FOR_REGINE': "Flyers for Regine",
    'GALLOPING_GALLANT': "Galloping Gallant",
    'GATES_TO_PARADISE': "Gates to Paradise",
    'HER_MAJESTYS_GARDEN': "Her Majesty's Garden",
    'I_CAN_HEAR_A_RAINBOW': "I Can Hear a Rainbow",
    'IN_DEFIANT_CHALLENGE': "In Defiant Challenge",
    'IN_THE_MOOD_FOR_LOVE': "In the Mood for Love",
    'KNOW_ONES_ONIONS': "Know One's Onions",
    'LET_SLEEPING_DOGS_LIE': "Let Sleeping Dogs Lie",
    'MAKING_THE_GRADE': "Making the Grade",
    'MANDRAGORA_MAD': "Mandragora-Mad",
    'MITHRAN_DELICACIES': "Mithran Delicacies",
    'MOM_THE_ADVENTURER': "Mom, the Adventurer?",
    'NO_LAUGHING_MATTER': "No Laughing Matter",
    'ONIONS_RINGS': "Onion Rings",
    'PEACE_FOR_THE_SPIRIT': "Peace for the Spirit",
    'PIEUJES_DECISION': "Pieuje's Decision",
    'PRETTY_LITTLE_THINGS': "Pretty Little Things",
    'PROMISE_ME_YOU_WONT_GO': "Promise Me You Won't Go",
    'REAP_WHAT_YOU_SOW': "Reap What You Sow",
    'SAY_IT_WITH_FLOWERS': "Say It with Flowers",
    'SCATTERED_INTO_SHADOW': "Scattered into Shadow",
    'SHATTERING_STARS': "Shattering Stars",
    'SOMETHING_FISHY': "Something Fishy",
    'THE_GOBBIEBAG_PART_I': "The Gobbiebag Part I",
    'THE_GOBBIEBAG_PART_II': "The Gobbiebag Part II",
    'THE_GOBBIEBAG_PART_III': "The Gobbiebag Part III",
    'THE_GOBBIEBAG_PART_IV': "The Gobbiebag Part IV",
    'THE_GOBBIEBAG_PART_V': "The Gobbiebag Part V",
    'THE_GOBBIEBAG_PART_VI': "The Gobbiebag Part VI",
    'THE_GOBBIEBAG_PART_VII': "The Gobbiebag Part VII",
    'THE_GOBBIEBAG_PART_VIII': "The Gobbiebag Part VIII",
    'THE_GOBBIEBAG_PART_IX': "The Gobbiebag Part IX",
    'THE_GOBBIEBAG_PART_X': "The Gobbiebag Part X",
    'THE_HOLY_CREST': "The Holy Crest",
    'THE_MOOGLES_PICNIC': "The Moogle's Picnic!",
    'THE_POSTMAN_ALWAYS_KOS_TWICE': "The Postman Always KO's Twice",
    'THE_SAND_CHARM': "The Sand Charm",
    'THE_STARS_OF_IFRIT': "The Stars of Ifrit",
    'TO_BEE_OR_NOT_TO_BEE': "To Bee or Not to Bee?",
    'TO_CATCH_A_FALLING_STAR': "To Catch a Falling Star",
    'TRIAL_BY_EARTH': "Trial by Earth",
    'TRIAL_BY_FIRE': "Trial by Fire",
    'TRIAL_BY_ICE': "Trial by Ice",
    'TRIAL_BY_LIGHTNING': "Trial by Lightning",
    'TRIAL_BY_WATER': "Trial by Water",
    'TRIAL_BY_WIND': "Trial by Wind",
    'TRIAL_SIZE_TRIAL_BY_EARTH': "Trial-Size Trial by Earth",
    'TRIAL_SIZE_TRIAL_BY_FIRE': "Trial-Size Trial by Fire",
    'TRIAL_SIZE_TRIAL_BY_ICE': "Trial-Size Trial by Ice",
    'TRIAL_SIZE_TRIAL_BY_LIGHTNING': "Trial-Size Trial by Lightning",
    'TRIAL_SIZE_TRIAL_BY_WATER': "Trial-Size Trial by Water",
    'TRIAL_SIZE_TRIAL_BY_WIND': "Trial-Size Trial by Wind",
    'UNDER_OATH': "Under Oath",
    'UNDYING_FLAMES': "Undying Flames",
    'UNLOCKING_A_MYTH_WARRIOR': "Unlocking a Myth (Warrior)",
    'UNLOCKING_A_MYTH_MONK': "Unlocking a Myth (Monk)",
    'UNLOCKING_A_MYTH_WHITE_MAGE': "Unlocking a Myth (White Mage)",
    'UNLOCKING_A_MYTH_BLACK_MAGE': "Unlocking a Myth (Black Mage)",
    'UNLOCKING_A_MYTH_RED_MAGE': "Unlocking a Myth (Red Mage)",
    'UNLOCKING_A_MYTH_THIEF': "Unlocking a Myth (Thief)",
    'UNLOCKING_A_MYTH_PALADIN': "Unlocking a Myth (Paladin)",
    'UNLOCKING_A_MYTH_DARK_KNIGHT': "Unlocking a Myth (Dark Knight)",
    'UNLOCKING_A_MYTH_BEASTMASTER': "Unlocking a Myth (Beastmaster)",
    'UNLOCKING_A_MYTH_BARD': "Unlocking a Myth (Bard)",
    'UNLOCKING_A_MYTH_RANGER': "Unlocking a Myth (Ranger)",
    'UNLOCKING_A_MYTH_SAMURAI': "Unlocking a Myth (Samurai)",
    'UNLOCKING_A_MYTH_NINJA': "Unlocking a Myth (Ninja)",
    'UNLOCKING_A_MYTH_DRAGOON': "Unlocking a Myth (Dragoon)",
    'UNLOCKING_A_MYTH_SUMMONER': "Unlocking a Myth (Summoner)",
    'UNLOCKING_A_MYTH_BLUE_MAGE': "Unlocking a Myth (Blue Mage)",
    'UNLOCKING_A_MYTH_CORSAIR': "Unlocking a Myth (Corsair)",
    'UNLOCKING_A_MYTH_PUPPETMASTER': "Unlocking a Myth (Puppetmaster)",
    'UNLOCKING_A_MYTH_DANCER': "Unlocking a Myth (Dancer)",
    'UNLOCKING_A_MYTH_SCHOLAR': "Unlocking a Myth (Scholar)",
    'WHISPER_OF_THE_WYRMKING': "Whisper of the Wyrmking",
    'WONDER_WANDS': "Wonder Wands",
}
_MINOR_WORDS = {'a', 'an', 'and', 'as', 'at', 'by', 'for', 'from', 'in', 'into', 'nor', 'of', 'on', 'or', 'the', 'to', 'with'}
_ROMAN = {'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'}


def legacy_title(const):
    if const in LEGACY_TITLES:
        return LEGACY_TITLES[const]
    words = const.split('_')
    out = []
    for i, w in enumerate(words):
        if w in _ROMAN:
            out.append(w)
        elif 0 < i < len(words) - 1 and w.lower() in _MINOR_WORDS:
            out.append(w.lower())
        else:
            out.append(w.capitalize())
    return ' '.join(out)


def parse_legacy_quests(root, ids, key_items, item_ids, server, existing):
    """Scan scripts/zones/ for unconverted quests that call player:addQuest(...)."""
    zones_dir = os.path.join(root, 'scripts/zones')
    if not os.path.isdir(zones_dir):
        return {}
    # Map normalized zone folder name -> zone id using zone_ids.
    folder_to_zone = {}
    for zname, zid in server.zone_ids.items():
        folder_to_zone[lsbdata.normalize(zname)] = zid

    found = defaultdict(dict)
    for dirpath, dirnames, files in os.walk(zones_dir):
        dirnames.sort()
        rel = os.path.relpath(dirpath, zones_dir)
        parts = rel.split(os.sep)
        zone_folder = parts[0] if parts and parts[0] != '.' else None
        zone_id = folder_to_zone.get(lsbdata.normalize(zone_folder)) if zone_folder else None
        if zone_id is None:
            continue
        is_npc_dir = (len(parts) >= 2 and parts[1] == 'npcs')
        for f in sorted(files):
            if not f.endswith('.lua'):
                continue
            fpath = os.path.join(dirpath, f)
            with open(fpath, encoding='utf-8', errors='replace') as fh:
                text = fh.read()
            if 'addQuest(' not in text:
                continue
            stem = f[:-4]
            # Resolve the NPC standing in this zone (for npcs/<stem>.lua).
            npc_info = None
            if is_npc_dir:
                key = lsbdata.normalize(stem)
                rows = server.npcs.by_internal.get((zone_id, key)) or server.npcs.get((zone_id, key))
                if rows:
                    r = rows[0]
                    npc_info = {
                        'zone': zone_id, 'x': r[0], 'y': r[1], 'z': r[2],
                        'npc': r[3] or stem.replace('_', ' '), 'place': None,
                    }
                else:
                    npc_info = {
                        'zone': zone_id, 'x': None, 'y': None, 'z': None,
                        'npc': stem.replace('_', ' '), 'place': None,
                    }
            else:
                npc_info = {'zone': zone_id, 'x': None, 'y': None, 'z': None, 'npc': None, 'place': None}

            for m in re.finditer(r"addQuest\(\s*xi\.questLog\.(\w+)\s*,\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", text):
                log_area, id_area, const = m.groups()
                area = canonical_area(AREA_LOG.get(id_area, id_area))
                qid = ids.get(log_area, {}).get(const)
                if qid is None:
                    for area_ids in ids.values():
                        if const in area_ids:
                            qid = area_ids[const]
                            break
                if qid is None or qid >= 256:
                    continue
                if qid in existing.get(area, {}) or qid in found.get(area, {}):
                    continue
                # Extract optional prereq/level near addQuest when straightforward.
                window = text[max(0, m.start() - 1200):min(len(text), m.end() + 400)]
                level = None
                lm = re.search(r"getMainLvl\(\)\s*>=\s*(\d+)", window)
                if lm:
                    level = int(lm.group(1))
                prereq = None
                pm = re.search(r"hasCompletedQuest\(\s*xi\.questLog\.(\w+)\s*,\s*xi\.quest\.id\.(\w+)\.([A-Z0-9_]+)", window)
                if pm:
                    p_log, _, p_const = pm.groups()
                    p_id = ids.get(p_log, {}).get(p_const)
                    p_area = canonical_area(p_log)
                    if p_id is not None and (p_area, p_id) != (area, qid):
                        prereq = (p_area, p_id)
                found[area][qid] = {
                    'area': area,
                    'id': qid,
                    'name': TITLE_FIXES.get((area, qid), legacy_title(const)),
                    'npc': npc_info,
                    'locations': [],
                    'key_item': None,
                    'items': [],
                    'level': level,
                    'prereq': prereq,
                }
    return found


def lua_str(s):
    return "'" + str(s).replace('\\', '\\\\').replace("'", "\\'") + "'"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('root', help='path to a LandSandBoat server checkout')
    ap.add_argument('-o', '--out', default='Vanaguide/data/quests.lua')
    args = ap.parse_args()

    ids = parse_ids(args.root)
    key_items = parse_key_items(args.root)
    item_ids = parse_items(args.root)
    server = lsbdata.Server(args.root)

    quests, skipped = defaultdict(dict), 0
    qdir = os.path.join(args.root, 'scripts/quests')
    for dirpath, dirnames, files in os.walk(qdir):
        dirnames.sort()
        for f in sorted(files):
            if not f.endswith('.lua'):
                continue
            q = parse_quest(os.path.join(dirpath, f), ids, key_items, item_ids, server)
            if q is None:
                skipped += 1
                continue
            quests[q['area']][q['id']] = q

    legacy = parse_legacy_quests(args.root, ids, key_items, item_ids, server, quests)
    for area, area_qs in legacy.items():
        for qid, q in area_qs.items():
            quests[area][qid] = q

    total = sum(len(v) for v in quests.values())
    with_pos = sum(1 for a in quests.values() for q in a.values()
                   if q['npc'] and q['npc'].get('x') is not None)
    zoned = sum(1 for a in quests.values() for q in a.values()
                if q['npc'] and q['npc'].get('x') is None)

    with open(args.out, 'w', encoding='utf-8') as fh:
        fh.write("""-- Vanaguide :: data/quests.lua
-- GENERATED by tools/gen_quests.py from a LandSandBoat checkout.  Do not hand-edit.
--
-- Every quest the server code implements, keyed the way the client's quest log keys them,
-- so `Q|area,id|` in a guide and this table are the same numbers.  Fields:
--
--   name    the quest's name
--   zone    where it is taken, and x/z/y there (x/z/y nil when taking it means entering the
--           zone; all nil when the script states no position)
--   npc     who gives it, by the name the client shows: the first header marker the server
--           has an NPC for, else the script's own "quest available" section
--   place   what the header calls the spot, when nobody stands there to talk to
--   locations  every parsed header !pos marker for reference; may include objectives, not just NPCs
--   ki      the key item it awards, when it awards one
--   level   the level the script checks for, when it checks one
--   prereq  { area, id } of the quest it requires, when it requires one
--
-- Coordinates and ids are game data.  See docs/QUEST_DATABASE.md.
--
-- Copyright (c) 2026 Bates LLC.  All rights reserved.

local Q = {}

""")
        fh.write('Q.quests = {\n')
        for area in sorted(quests):
            fh.write('    %s = {\n' % area)
            for qid in sorted(quests[area]):
                q = quests[area][qid]
                bits = ['name = %s' % lua_str(q['name'])]
                if q['npc']:
                    n = q['npc']
                    bits.append('zone = %d' % n['zone'])
                    if n.get('x') is not None:
                        bits.append('x = %.1f' % n['x'])
                        bits.append('z = %.1f' % n['z'])
                        if n.get('y') is not None:
                            bits.append('y = %.1f' % n['y'])
                    if n.get('npc'):
                        bits.append('npc = %s' % lua_str(n['npc']))
                    if n.get('place'):
                        bits.append('place = %s' % lua_str(n['place']))
                    if n.get('from'):
                        bits.append('from = %d' % n['from'])
                if q['locations']:
                    locations = []
                    for location in q['locations']:
                        locations.append('{ name = %s, zone = %d, x = %.1f, z = %.1f, y = %.1f }' % (
                            lua_str(location['name']), location['zone'], location['x'],
                            location['z'], location['y']))
                    bits.append('locations = { %s }' % ', '.join(locations))
                if q['key_item']:
                    bits.append('ki = %d' % q['key_item'])
                if q['level']:
                    bits.append('level = %d' % q['level'])
                if q['prereq']:
                    bits.append("prereq = { %s, %d }" % (lua_str(q['prereq'][0]), q['prereq'][1]))
                if q['items']:
                    bits.append('rewards = { %s }' % ', '.join(str(i) for i in q['items']))
                fh.write('        [%d] = { %s },\n' % (qid, ', '.join(bits)))
            fh.write('    },\n')
        fh.write('}\n\n')
        fh.write("""local AREA_ALIASES = {
    other_areas = 'other', otherareas = 'other',
    aht_urhgan = 'ahturhgan', crystal_war = 'wotg', crystalwar = 'wotg',
}

function Q.canonical_area(area)
    if type(area) ~= 'string' then return area end
    local value = area:lower()
    return AREA_ALIASES[value] or value
end

--- One quest, or nil.
function Q.get(area, id)
    local a = Q.quests[Q.canonical_area(area)]
    return a ~= nil and a[id] or nil
end

--- Which quests award this item?  Returns { area, id, quest } for each.
function Q.awarding(item_id)
    local out = {}
    for area, quests in pairs(Q.quests) do
        for id, q in pairs(quests) do
            for _, r in ipairs(q.rewards or {}) do
                if r == item_id then out[#out + 1] = { area = area, id = id, quest = q } end
            end
        end
    end
    return out
end

--- Every quest in an area, sorted by id.
function Q.area(area)
    local out = {}
    for id, q in pairs(Q.quests[Q.canonical_area(area)] or {}) do
        out[#out + 1] = { id = id, quest = q }
    end
    table.sort(out, function(a, b) return a.id < b.id end)
    return out
end

return Q
""")

    rewarded = sum(1 for a in quests.values() for q in a.values() if q['items'])
    print('%d quests in %d areas (%d with coordinates, %d with a zone only, %d awarding an item); '
          '%d files skipped' % (total, len(quests), with_pos, zoned, rewarded, skipped))


if __name__ == '__main__':
    sys.exit(main())
