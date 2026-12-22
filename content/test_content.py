import json
from datetime import date
from pathlib import Path

C = json.loads((Path(__file__).parent / "course.json").read_text())


def test_43_sessions_in_order():
    s = C["sessions"]
    assert [x["number"] for x in s] == list(range(1, 44))
    assert (s[0]["date"], s[-1]["date"]) == ("2027-01-06", "2027-05-20")
    assert [x["date"] for x in s] == sorted(x["date"] for x in s)


def test_weekdays_match_dates():
    for x in C["sessions"]:
        assert date.fromisoformat(x["date"]).strftime("%a") == x["weekday"], x


def test_competition_rubric_totals_100():
    r = next(r for r in C["rubrics"] if r["key"] == "competition")
    assert sum(c["points"] for c in r["criteria"]) == 100


def test_stage_block_counts():
    counts = {}
    for x in C["sessions"]:
        counts[x["stage"]] = counts.get(x["stage"], 0) + 1
    assert counts == {"founders": 13, "hiring1": 2, "companies": 11,
                      "hiring2": 2, "finalists": 12, "closure": 3}


def test_every_deliverable_has_instructions_and_a_real_rubric():
    keys = {r["key"] for r in C["rubrics"]}
    for d in C["deliverables"]:
        assert d["instructions"].strip(), d["title"]
        assert d["rubric"] is None or d["rubric"] in keys, d["title"]
