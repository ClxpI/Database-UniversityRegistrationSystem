"""Build the database in SQLite and run every query in sql/03_queries.sql.

Usage:  python3 scripts/run_sqlite.py            (prints result tables)
        python3 scripts/run_sqlite.py --markdown  (prints them as Markdown)
Author: Ismail Aslam
"""
import re
import sqlite3
import sys
import textwrap
from pathlib import Path

SQL = Path(__file__).resolve().parent.parent / "sql"

# Labels are the comments written above each query in the project report.
LABELS = [
    "Select address of a student",
    "Select phone of a student",
    "Select email of a student",
    "Select major of a student",
    "Select department of a major",
    "Select courses of a student",
    "Select transcript of a student",
    "Select goals of a student",
    "Get credits accumulated by a student",
    "Select courses that satisfy all goals",
    "Select all students that have satisfied all goals",
    "Select all students who did not satisfy any goal",
    "Select all senior students",
    "Select all courses that satisfy multiple goals",
    "Select students that have taken courses of a department",
    "Select students who did not take any course of a department",
    "Update the student with student_id = 3",
    "Update the email of a student",
]


def statements(text):
    text = re.sub(r"--[^\n]*", "", text)
    return [s.strip() for s in re.split(r";\s*(?:\n|$)", text) if s.strip()]


def table(cols, rows, markdown):
    cells = [[str(c) for c in cols]] + [["NULL" if v is None else str(v) for v in r] for r in rows]
    if markdown:
        out = ["| " + " | ".join(cells[0]) + " |", "|" + "---|" * len(cols)]
        out += ["| " + " | ".join(r) + " |" for r in cells[1:]]
        return "\n".join(out)
    w = [max(len(r[i]) for r in cells) for i in range(len(cols))]
    line = lambda r: "  ".join(v.ljust(w[i]) for i, v in enumerate(r))
    return "\n".join([line(cells[0]), line(["-" * x for x in w])] + [line(r) for r in cells[1:]])


def main():
    markdown = "--markdown" in sys.argv
    db = sqlite3.connect(":memory:")
    db.execute("PRAGMA foreign_keys = ON")
    for name in ("01_schema.sql", "02_seed_data.sql"):
        db.executescript((SQL / name).read_text())
    counts = {t: db.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
              for (t,) in db.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")}
    print("SQLite", sqlite3.sqlite_version)
    print(textwrap.fill("rows loaded: " + ", ".join(f"{t} {n}" for t, n in counts.items()), 88))
    print("foreign key violations after loading:", len(db.execute("PRAGMA foreign_key_check").fetchall()), "\n")
    for i, stmt in enumerate(statements((SQL / "03_queries.sql").read_text())):
        label = LABELS[i]
        cur = db.execute(stmt)
        head = f"{i + 1}. {label}"
        print(("#### " if markdown else "") + head)
        if cur.description:
            rows = cur.fetchall()
            body = table([d[0] for d in cur.description], rows, markdown) if rows else "(no rows)"
            print(("\n" if markdown else "") + body + f"\n\n{len(rows)} row(s)\n")
        else:
            print(f"{cur.rowcount} row(s) changed\n")


if __name__ == "__main__":
    main()
