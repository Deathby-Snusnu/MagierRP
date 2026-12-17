"""Guard variant-specific forms and shared locale contracts."""
import re
import unittest
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
LANGS = ("deDE", "enUS", "frFR")
FORBIDDEN_COW = {
    "deDE": r"(?i)schaf|wolle|blök",
    "enUS": r"(?i)sheep|wool|fleece|bleat",
    "frFR": r"(?i)mouton|laine|bêl",
}

class PolymorphVariants(unittest.TestCase):
    def test_variant_pools(self):
        for lang in LANGS:
            source = (ROOT / "locales" / lang / "Texts.lua").read_text(encoding="utf-8")
            racial = (ROOT / "locales" / lang / "Racial.lua").read_text(encoding="utf-8")
            for key in ("POLYMORPH_PIG", "POLYMORPH_TURTLE", "POLYMORPH_COW"):
                with self.subTest(lang=lang, key=key):
                    line = re.search(r"^    " + key + r" = .*", source, re.M).group()
                    if key == "POLYMORPH_COW":
                        self.assertNotRegex(line, FORBIDDEN_COW[lang])
                    self.assertIn("%s", line.split("gruppe =")[0])
                    self.assertNotIn("%s", line.split("gruppe =")[1])
                    pools = re.findall(r"^        " + key + r" = (.*)", racial, re.M)
                    self.assertEqual(len(pools), 10)
                    if key == "POLYMORPH_COW":
                        for pool in pools:
                            self.assertNotRegex(pool, FORBIDDEN_COW[lang])
                    for pool in pools:
                        self.assertNotIn("%s", pool)
            self.assertNotIn("SendChatMessage", source)
