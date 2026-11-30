"""Static smoke checks for mage chat commands; requires no WoW runtime."""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]

class CommandContractTests(unittest.TestCase):
    def test_commands(self):
        s = (ROOT / "core" / "Commands.lua").read_text(encoding="utf-8")
        for cmd in ("help", "status", "list", "debug", "chance", "cooldown",
                    "racial", "language", "channel", "ambient"):
            self.assertIn('action == "' + cmd + '"', s)
        self.assertIn('SLASH_MAGIERRP1 = "/mrp"', s)
        self.assertIn('SLASH_MAGIERRP2 = "/magierrp"', s)

    def test_channel_and_emote(self):
        chat = (ROOT / "core" / "Chat.lua").read_text(encoding="utf-8")
        self.assertIn('local channel = emote and "EMOTE" or resolveChannel(requested)', chat)
        self.assertIn('SendChatMessage(line, channel, languageID)', chat)
        self.assertIn('IsInGroup(LE_PARTY_CATEGORY_INSTANCE)', chat)
        self.assertIn('GetNumRaidMembers()', chat)
        self.assertIn('GetNumPartyMembers()', chat)

    def test_command_validation_uses_listed_catalog(self):
        commands = (ROOT / "core" / "Commands.lua").read_text(encoding="utf-8")
        self.assertIn('ipairs(GetKeys("all"))', commands)

    def test_control_center_fields(self):
        settings = (ROOT / "config" / "Settings.lua").read_text(encoding="utf-8")
        for key in ("textChance", "outputLanguage", "chatChannel", "racialTextChance"):
            self.assertIn(key, settings)

if __name__ == "__main__":
    unittest.main()
