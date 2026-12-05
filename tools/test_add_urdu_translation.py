import unittest

from add_urdu_translation import add_urdu, has_presentation_forms


def _verse(a, ur=None):
    tr = {"en": "e", "id": "i", "zh": "z", "ja": "j"}
    if ur is not None:
        tr["ur"] = ur
    return {"s": 1, "a": a, "ar": "x", "tr": tr, "m": {"juz": 1, "page": 1}}


class AddUrduTest(unittest.TestCase):
    def test_adds_ur_and_keeps_other_fields(self):
        before = [_verse(1), _verse(2)]
        after = add_urdu(before, {1: "ایک", 2: "دو"})
        self.assertEqual(after[0]["tr"]["ur"], "ایک")
        self.assertEqual(after[1]["tr"]["ur"], "دو")
        self.assertNotIn("ur", before[0]["tr"])
        self.assertEqual(list(after[0]["tr"]), ["en", "id", "zh", "ja", "ur"])

    def test_rerun_replaces_existing_ur(self):
        after = add_urdu([_verse(1, ur="old")], {1: "نیا"})
        self.assertEqual(after[0]["tr"]["ur"], "نیا")

    def test_rejects_empty_text(self):
        with self.assertRaises(ValueError):
            add_urdu([_verse(1)], {1: ""})

    def test_rejects_presentation_forms(self):
        self.assertTrue(has_presentation_forms("واﻻ"))
        with self.assertRaises(ValueError):
            add_urdu([_verse(1)], {1: "واﻻ"})


if __name__ == "__main__":
    unittest.main()
