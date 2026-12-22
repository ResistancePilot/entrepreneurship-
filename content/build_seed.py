"""Turn course.json into content/seed.sql. Re-running updates rows and keeps publish flags."""
import json
from pathlib import Path

HERE = Path(__file__).parent


def q(v):
    if v is None:
        return "null"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("'", "''") + "'"


def upsert(table, key, rows):
    cols = list(rows[0])
    values = ",\n".join("(" + ", ".join(q(r[c]) for c in cols) + ")" for r in rows)
    updates = ", ".join(f"{c} = excluded.{c}" for c in cols if c != key)
    return f"insert into public.{table} ({', '.join(cols)}) values\n{values}\non conflict ({key}) do update set {updates};\n"


def main():
    c = json.loads((HERE / "course.json").read_text())
    stages = [{"key": s["key"], "title": s["title"], "start_date": s["start"], "end_date": s["end"],
               "question": s["question"], "position": i} for i, s in enumerate(c["stages"])]
    sessions = [{"number": s["number"], "date": s["date"], "weekday": s["weekday"], "stage_key": s["stage"],
                 "focus": s["focus"], "checkpoint": s["checkpoint"]} for s in c["sessions"]]
    deliverables = [{"key": d["key"], "title": d["title"], "stage_key": d["stage"], "due_date": d["due"],
                     "scope": d["scope"], "rubric_key": d["rubric"], "instructions": d["instructions"]}
                    for d in c["deliverables"]]
    rubrics = [{"key": r["key"], "title": r["title"], "note": r["note"],
                "criteria": json.dumps(r["criteria"])} for r in c["rubrics"]]
    guides = [{"key": g["key"], "title": g["title"], "stage_key": g["stage"], "body": g["body"],
               "position": i} for i, g in enumerate(c["guides"])]
    sql = [upsert("stages", "key", stages), upsert("class_sessions", "number", sessions),
           upsert("rubrics", "key", rubrics), upsert("deliverables", "key", deliverables),
           upsert("resources", "key", guides)]
    (HERE / "seed.sql").write_text("\n".join(sql))


if __name__ == "__main__":
    main()
