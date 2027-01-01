#!/usr/bin/env python3
"""Offline tests for tools/gen_achievements.py mapping rules and --remap-lua.

Copyright (c) 2026 Bates LLC. All rights reserved.
"""

import sys
import tempfile
import unittest
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS))

import gen_achievements as ga


class GenAchievementsTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = ga.GameData()

    def test_single_quoted_internal_trailing_apostrophe(self):
        phrases = ga.quoted_phrases("Complete 'The Amazin' Scorpio' in Windurst Woods.")
        self.assertIn("the amazin scorpio", phrases)
        ach = {
            "id": 390839,
            "title": "Great Grappler Scorpio!?",
            "description": "Complete 'The Amazin' Scorpio' in Windurst Woods.",
        }
        m = ga.best_mapping(ach, self.data, {})
        self.assertEqual(m["kind"], "quest")
        self.assertEqual(m["area"], "windurst")
        self.assertEqual(m["id"], 61)
        self.assertEqual(m["confidence"], 0.9)
        self.assertEqual(m["method"], "quoted-name")

    def test_generic_single_word_item_does_not_match(self):
        for ach_id, desc, expected_zone in [
            (643914, "Obtain a Shaman's Cloak from Centurio X-I in the Quicksand Caves.", 208),
            (643941, "Obtain a pair of Boreas Cesti from Kirata in Beaucedine Glacier.", 111),
            (644067, "Obtain a pair of Mycophile Cuffs from Mycophile in Carpenters' Landing.", 2),
        ]:
            m = ga.best_mapping({"id": ach_id, "title": "t", "description": desc}, self.data, {})
            self.assertEqual(m["kind"], "zone", msg=f"{ach_id} mapped to {m}")
            self.assertEqual(m["zone"], expected_zone)

        unmapped = ga.best_mapping(
            {"id": 644020, "title": "Greaves of War",
             "description": "Open a treasure coffer as a Warrior in Castle Zvahl Vaileys and obtain the Fighter's Cuisses."},
            self.data, {},
        )
        self.assertIsNone(unmapped)

    def test_substring_quest_is_not_rival(self):
        m = ga.best_mapping(
            {"id": 644000, "title": "Swift and Stylish",
             "description": "Obtain a Rapparee Harness from Brygid the Stylist Returns."},
            self.data, {},
        )
        self.assertEqual(m["kind"], "quest")
        self.assertEqual(m["id"], 74)
        self.assertEqual(m["method"], "name-in-description")

    def test_remap_lua_is_deterministic_and_matches_shipped(self):
        shipped = ga.DEFAULT_OUT
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "remapped.lua"
            rc = ga.main(["--remap-lua", str(shipped), "--out", str(out)])
            self.assertEqual(rc, 0)
            self.assertEqual(out.read_text(encoding="utf-8"), shipped.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
