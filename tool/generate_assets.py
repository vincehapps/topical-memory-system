#!/usr/bin/env python3
"""Merge the ESV verse text, study notes, and scenarios into assets/data/tms.json.

Run from the project root after tool/fetch_verses.py:
    python3 tool/generate_assets.py
"""
import json
import os
import random
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tool"))

from content_notes import NOTES  # noqa: E402
from content_topics_1 import TOPICS_AB  # noqa: E402
from content_topics_2 import TOPICS_CD  # noqa: E402
from content_topics_3 import TOPICS_E  # noqa: E402
from content_scenarios_1 import SCENARIOS_1  # noqa: E402
from content_scenarios_2 import SCENARIOS_2  # noqa: E402
from content_scenarios_3 import SCENARIOS_3  # noqa: E402

TOPICS = {}
TOPICS.update(TOPICS_AB)
TOPICS.update(TOPICS_CD)
TOPICS.update(TOPICS_E)
SCENARIOS = SCENARIOS_1 + SCENARIOS_2 + SCENARIOS_3

REQUIRED_TOPIC_KEYS = {"context", "points", "use", "caution"}


def main():
    with open(os.path.join(ROOT, "tool", "verses_esv.json"), encoding="utf-8") as f:
        data = json.load(f)

    all_ids = set()
    for series in data["series"]:
        for topic in series["topics"]:
            content = TOPICS.get(topic["title"])
            if not content:
                raise SystemExit(f"Missing topic content: {topic['title']}")
            missing = REQUIRED_TOPIC_KEYS - set(content)
            if missing:
                raise SystemExit(f"Topic {topic['title']} missing keys: {missing}")
            topic["context"] = content["context"]
            topic["points"] = content["points"]
            topic["use"] = content["use"]
            topic["caution"] = content["caution"]
            for verse in topic["verses"]:
                all_ids.add(verse["id"])
                verse["series"] = series["id"]
                verse["topic"] = topic["title"]
                note = NOTES.get(verse["id"])
                if not note:
                    raise SystemExit(f"Missing note: {verse['id']}")
                verse["note"] = note

    # Scenarios: validate ids, shuffle options with a fixed seed.
    rng = random.Random(20261219)
    seen_scenario_ids = set()
    for scenario in SCENARIOS:
        if scenario["id"] in seen_scenario_ids:
            raise SystemExit(f"Duplicate scenario id {scenario['id']}")
        seen_scenario_ids.add(scenario["id"])
        for step in scenario["steps"]:
            correct = [o for o in step["options"] if o.get("correct")]
            if len(correct) != 1:
                raise SystemExit(
                    f"Scenario {scenario['id']} step needs exactly one correct option, got {len(correct)}"
                )
            for option in step["options"]:
                if option["verse"] not in all_ids:
                    raise SystemExit(
                        f"Scenario {scenario['id']} uses unknown verse {option['verse']}"
                    )
                if not option.get("feedback"):
                    raise SystemExit(f"Scenario {scenario['id']} option missing feedback")
            rng.shuffle(step["options"])

    data["scenarios"] = SCENARIOS
    data["copyright"] = (
        "Scripture quotations are from The Holy Bible, English Standard Version, "
        "copyright (c) 2001 by Crossway Bibles, a division of Good News Publishers. "
        "Used by permission. All rights reserved."
    )
    data["tmsNotice"] = (
        "The Topical Memory System is a trademark of The Navigators. "
        "This app is not affiliated with or endorsed by The Navigators."
    )
    out_dir = os.path.join(ROOT, "assets", "data")
    os.makedirs(out_dir, exist_ok=True)
    out_path = os.path.join(out_dir, "tms.json")
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, separators=(",", ":"))
    print("wrote", out_path)
    print("verses:", len(all_ids), "topics:", sum(len(s["topics"]) for s in data["series"]),
          "scenarios:", len(SCENARIOS),
          "steps:", sum(len(s["steps"]) for s in SCENARIOS))


if __name__ == "__main__":
    main()
