"""Draw the schema diagram (docs/schema.svg) from sql/01_schema.sql.

Tables, columns, keys and foreign keys are read from the database that the
DDL creates, so the picture always matches the code. Only the box positions
and the line routes are laid out by hand below.
Author: Ismail Aslam
"""
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
db = sqlite3.connect(":memory:")
db.executescript((ROOT / "sql" / "01_schema.sql").read_text())

W, HEAD, ROW = 290, 30, 21
POS = {  # table: (x, y)
    "Address": (40, 40), "Phone": (40, 300), "Email": (40, 470),
    "Student": (440, 40), "Transcript": (440, 400),
    "Major": (840, 40), "Minor": (840, 220), "Department": (840, 380),
    "Course": (840, 590), "Course_Goal": (840, 790), "Goal": (1240, 590),
}

info = {}
for (name,) in db.execute("SELECT name FROM sqlite_master WHERE type='table'"):
    cols = db.execute(f"PRAGMA table_info({name})").fetchall()
    fks = {r[3]: (r[2], r[4]) for r in db.execute(f"PRAGMA foreign_key_list({name})")}
    info[name] = [(c[1], c[2], bool(c[5]), c[1] in fks) for c in cols]


def height(t):
    return HEAD + ROW * len(info[t]) + 8


def L(t): return POS[t][0]
def R(t): return POS[t][0] + W
def T(t): return POS[t][1]
def B(t): return POS[t][1] + height(t)
def row_y(t, col):  # vertical centre of a column row
    names = [c[0] for c in info[t]]
    return POS[t][1] + HEAD + ROW * names.index(col) + 12


out = []
add = out.append
add('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1580 1010" width="1580" height="1010" '
    'font-family="Helvetica, Arial, sans-serif">')
add('<rect width="1580" height="1010" fill="#ffffff"/>')
add('<text x="40" y="24" font-size="15" fill="#1f2937" font-weight="bold">'
    'University registration schema: 11 tables, drawn from sql/01_schema.sql</text>')

# (child, parent, route from the child's foreign key column to the parent's key)
sid = lambda t: row_y("Student", "student_id")
LINES = [
    ("Address", "Student", [(R("Address"), row_y("Address", "student_id")), (390, row_y("Address", "student_id")), (390, 92), (L("Student"), 92)]),
    ("Phone", "Student", [(R("Phone"), row_y("Phone", "student_id")), (375, row_y("Phone", "student_id")), (375, 112), (L("Student"), 112)]),
    ("Email", "Student", [(R("Email"), row_y("Email", "student_id")), (405, row_y("Email", "student_id")), (405, 132), (L("Student"), 132)]),
    ("Transcript", "Student", [(L("Transcript") + 145, T("Transcript")), (L("Transcript") + 145, B("Student"))]),
    ("Major", "Student", [(L("Major"), row_y("Major", "student_id")), (815, row_y("Major", "student_id")), (815, 84), (R("Student"), 84)]),
    ("Minor", "Student", [(L("Minor"), row_y("Minor", "student_id")), (790, row_y("Minor", "student_id")), (790, 126), (R("Student"), 126)]),
    ("Major", "Department", [(R("Major"), row_y("Major", "department_id")), (1165, row_y("Major", "department_id")), (1165, row_y("Department", "department_id")), (R("Department"), row_y("Department", "department_id"))]),
    ("Minor", "Department", [(R("Minor"), row_y("Minor", "department_id")), (1145, row_y("Minor", "department_id")), (1145, T("Department") + 12), (R("Department"), T("Department") + 12)]),
    ("Course", "Department", [(L("Course") + 145, T("Course")), (L("Course") + 145, B("Department"))]),
    ("Transcript", "Course", [(R("Transcript"), row_y("Transcript", "course_id")), (770, row_y("Transcript", "course_id")), (770, row_y("Course", "course_id")), (L("Course"), row_y("Course", "course_id"))]),
    ("Goal", "Course", [(L("Goal"), row_y("Goal", "course_id")), (R("Course"), row_y("Goal", "course_id"))]),
    ("Course_Goal", "Course", [(L("Course_Goal") + 145, T("Course_Goal")), (L("Course_Goal") + 145, B("Course"))]),
    ("Course_Goal", "Goal", [(R("Course_Goal"), row_y("Course_Goal", "goal_id")), (L("Goal") + 145, row_y("Course_Goal", "goal_id")), (L("Goal") + 145, B("Goal"))]),
]


def label(txt, p, q):
    x, y = p
    if p[1] == q[1]:  # leaves horizontally
        add(f'<text x="{x + (7 if q[0] > p[0] else -14)}" y="{y - 6}" font-size="12" font-weight="bold" fill="#0f766e">{txt}</text>')
    else:  # leaves vertically
        add(f'<text x="{x + 6}" y="{y + (15 if q[1] > p[1] else -6)}" font-size="12" font-weight="bold" fill="#0f766e">{txt}</text>')


for child, parent, pts in LINES:
    d = " ".join(("M" if i == 0 else "L") + f"{x},{y}" for i, (x, y) in enumerate(pts))
    add(f'<path d="{d}" fill="none" stroke="#64748b" stroke-width="1.6"/>')
    label("N", pts[0], pts[1])
    label("1", pts[-1], pts[-2])

for t, (x, y) in POS.items():
    h = height(t)
    add(f'<rect x="{x}" y="{y}" width="{W}" height="{h}" rx="5" fill="#f8fafc" stroke="#334155" stroke-width="1.4"/>')
    add(f'<path d="M{x},{y + HEAD} V{y + 5} Q{x},{y} {x + 5},{y} H{x + W - 5} Q{x + W},{y} {x + W},{y + 5} V{y + HEAD} Z" fill="#1e3a5f"/>')
    add(f'<text x="{x + 12}" y="{y + 20}" font-size="14" font-weight="bold" fill="#ffffff">{t}</text>')
    for i, (c, typ, pk, fk) in enumerate(info[t]):
        ry = y + HEAD + ROW * i + 16
        badge = "PK" if pk else ("FK" if fk else "")
        if pk and fk:
            badge = "PK FK"
        col = "#b45309" if pk else ("#0f766e" if fk else "#94a3b8")
        add(f'<text x="{x + 10}" y="{ry}" font-size="11" font-weight="bold" fill="{col}">{badge}</text>')
        add(f'<text x="{x + 52}" y="{ry}" font-size="12.5" fill="#0f172a">{c}</text>')
        add(f'<text x="{x + W - 10}" y="{ry}" font-size="11" fill="#64748b" text-anchor="end">{typ}</text>')

add('<g font-size="12" fill="#334155">')
add('<text x="40" y="920">PK  primary key      FK  foreign key      1 / N  one-to-many (N is the table holding the foreign key)</text>')
add('<text x="40" y="942">Transcript links Student and Course: it is the many-to-many table, carrying grade and goal_status.</text>')
add('<text x="40" y="964">Course_Goal and the Goal.course_id column both record which course a goal belongs to (see README).</text>')
add('</g></svg>')
(ROOT / "docs").mkdir(exist_ok=True)
(ROOT / "docs" / "schema.svg").write_text("\n".join(out) + "\n")
print("wrote docs/schema.svg")
