"""Regression tests for structured TomTom waypoint metadata."""

import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from guide_tool_npcs import _waypoint_marker


class WaypointMarkerTests(unittest.TestCase):
    def test_known_zone_produces_normalized_marker(self):
        marker = _waypoint_marker("Zarrin", "Teldrassil", 9945.0, 963.0)
        self.assertTrue(marker.startswith(" [[agwaypoint:1:"))
        self.assertRegex(marker, r":[0-9]+\\.[0-9]:[0-9]+\\.[0-9]:Zarrin\\]\\]$")

    def test_unknown_zone_does_not_produce_marker(self):
        self.assertEqual(_waypoint_marker("Unknown", "Not a zone", 1, 2), "")

    def test_missing_coordinates_do_not_produce_marker(self):
        self.assertEqual(_waypoint_marker("Zarrin", "Teldrassil", None, 2), "")

    def test_protocol_delimiters_are_removed_from_title(self):
        marker = _waypoint_marker("NPC|name:unsafe", "Teldrassil", 9945.0, 963.0)
        self.assertNotIn("|", marker)
        self.assertEqual(marker.count(":"), 4)


if __name__ == "__main__":
    unittest.main()
