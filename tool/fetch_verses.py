#!/usr/bin/env python3
"""Extract the 60 TMS verses (ESV) from the local SWORD module.

Run from the project root:
    python3 tool/fetch_verses.py
Requires: pysword (python3 -m pip install pysword)
"""
import json
import os
import re
import sys

from pysword.bible import ZTextModule

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MODULE = os.path.join(ROOT, "sword", "modules", "texts", "ztext", "esvlite")

# (series id, series title, [(topic title, [reference, reference])])
TMS = [
    ("A", "Live the New Life", [
        ("Christ the Center", ["2 Corinthians 5:17", "Galatians 2:20"]),
        ("Obedience to Christ", ["Romans 12:1", "John 14:21"]),
        ("The Word", ["2 Timothy 3:16", "Joshua 1:8"]),
        ("Prayer", ["John 15:7", "Philippians 4:6-7"]),
        ("Fellowship", ["Matthew 18:20", "Hebrews 10:24-25"]),
        ("Witnessing", ["Matthew 4:19", "Romans 1:16"]),
    ]),
    ("B", "Proclaim Christ", [
        ("All Have Sinned", ["Romans 3:23", "Isaiah 53:6"]),
        ("Sin's Penalty", ["Romans 6:23", "Hebrews 9:27"]),
        ("Christ Paid the Penalty", ["Romans 5:8", "1 Peter 3:18"]),
        ("Salvation Is Not by Works", ["Ephesians 2:8-9", "Titus 3:5"]),
        ("Must Receive Christ", ["John 1:12", "Revelation 3:20"]),
        ("Assurance of Salvation", ["1 John 5:13", "John 5:24"]),
    ]),
    ("C", "Rely on God's Resources", [
        ("His Spirit", ["1 Corinthians 3:16", "1 Corinthians 2:12"]),
        ("His Strength", ["Isaiah 41:10", "Philippians 4:13"]),
        ("His Faithfulness", ["Lamentations 3:22-23", "Numbers 23:19"]),
        ("His Peace", ["Isaiah 26:3", "1 Peter 5:7"]),
        ("His Provision", ["Romans 8:32", "Philippians 4:19"]),
        ("His Help in Temptation", ["Hebrews 2:18", "Psalms 119:9-11"]),
    ]),
    ("D", "Be Christ's Disciple", [
        ("Put Christ First", ["Matthew 6:33", "Luke 9:23"]),
        ("Separate from the World", ["1 John 2:15-16", "Romans 12:2"]),
        ("Be Steadfast", ["1 Corinthians 15:58", "Hebrews 12:3"]),
        ("Serve Others", ["Mark 10:45", "2 Corinthians 4:5"]),
        ("Give Generously", ["Proverbs 3:9-10", "2 Corinthians 9:6-7"]),
        ("Develop World Vision", ["Acts 1:8", "Matthew 28:19-20"]),
    ]),
    ("E", "Grow in Christlikeness", [
        ("Love", ["John 13:34-35", "1 John 3:18"]),
        ("Humility", ["Philippians 2:3-4", "1 Peter 5:5-6"]),
        ("Purity", ["Ephesians 5:3", "1 Peter 2:11"]),
        ("Honesty", ["Leviticus 19:11", "Acts 24:16"]),
        ("Faith", ["Hebrews 11:6", "Romans 4:20-21"]),
        ("Good Works", ["Galatians 6:9-10", "Matthew 5:16"]),
    ]),
]

PH_ORDER = ["Chapter", "Verses", "Psalms", "Book"]


def parse_ref(ref):
    """Return (book, chapter, [verses]) from a reference like '1 John 2:15-16'."""
    m = re.match(r"^(.*)\s+(\d+):(\d+)(?:-(\d+))?$", ref)
    if not m:
        raise ValueError("Bad reference: " + ref)
    book, chapter = m.group(1), int(m.group(2))
    start = int(m.group(3))
    end = int(m.group(4) or start)
    return book, chapter, list(range(start, end + 1))


def sword_book(book):
    """Map a display book name to the KJV name used by pysword."""
    names = {
        "1 Samuel": "I Samuel", "2 Samuel": "II Samuel",
        "1 Kings": "I Kings", "2 Kings": "II Kings",
        "1 Corinthians": "I Corinthians", "2 Corinthians": "II Corinthians",
        "1 Thessalonians": "I Thessalonians", "2 Thessalonians": "II Thessalonians",
        "1 Timothy": "I Timothy", "2 Timothy": "II Timothy",
        "1 Peter": "I Peter", "2 Peter": "II Peter",
        "1 John": "I John", "2 John": "II John", "3 John": "III John",
        "Revelation": "Revelation of John",
    }
    return names.get(book, book)


def clean(text):
    text = re.sub(r"\s+", " ", text or "").strip()
    text = re.sub(r"\s+([,.;:!?'’])", r"\1", text)
    return text


def main():
    module = ZTextModule(
        MODULE,
        versification="kjv",
        encoding="utf-8",
        source_type="OSIS",
        block_type="BOOK",
        compress_type="ZIP",
    )
    series_out = []
    verse_no = 0
    missing = []
    for series_id, series_title, topics in TMS:
        topics_out = []
        topic_no = 0
        for topic_title, refs in topics:
            topic_no += 1
            verses_out = []
            for ref in refs:
                verse_no += 1
                book, chapter, numbers = parse_ref(ref)
                parts = []
                for n in numbers:
                    try:
                        text = clean(module.get(books=[sword_book(book)], chapters=[chapter], verses=[n]))
                    except Exception:
                        text = ""
                    if not text:
                        missing.append(f"{ref} v{n}")
                    parts.append({"verse": n, "text": text})
                # context: verse before and after the passage
                before_no = numbers[0] - 1 if numbers[0] > 1 else None
                after_no = numbers[-1] + 1
                before = after = ""
                if before_no:
                    try:
                        before = clean(module.get(books=[sword_book(book)], chapters=[chapter], verses=[before_no]))
                    except Exception:
                        before = ""
                try:
                    after = clean(module.get(books=[sword_book(book)], chapters=[chapter], verses=[after_no]))
                except Exception:
                    after = ""
                full_text = " ".join(p["text"] for p in parts)
                verses_out.append({
                    "id": f"{series_id}{verse_no if False else ''}",
                    "reference": ref,
                    "book": book,
                    "chapter": chapter,
                    "verses": parts,
                    "text": full_text,
                    "before": before,
                    "after": after,
                })
            topics_out.append({"title": topic_title, "verses": verses_out})
        series_out.append({"id": series_id, "title": series_title, "topics": topics_out})

    # assign ids A1..E12 in order
    n = 0
    for s in series_out:
        n = 0
        for t in s["topics"]:
            for v in t["verses"]:
                n += 1
                v["id"] = f"{s['id']}{n}"
    out = {"translation": "ESV", "series": series_out}
    dest = os.path.join(ROOT, "tool", "verses_esv.json")
    with open(dest, "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=2)
    print("wrote", dest)
    print("verses:", sum(len(t["verses"]) for s in series_out for t in s["topics"]))
    if missing:
        print("MISSING:", missing)
        sys.exit(1)


if __name__ == "__main__":
    main()
