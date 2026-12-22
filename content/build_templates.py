"""Generate the downloadable templates into content/templates/."""
from pathlib import Path

from docx import Document
from docx.shared import Inches, Pt, RGBColor
from openpyxl import Workbook
from openpyxl.styles import Alignment, Font, PatternFill

OUT = Path(__file__).parent / "templates"


def table(doc, headers, rows):
    t = doc.add_table(rows=1, cols=len(headers))
    t.style = "Light Grid Accent 1"
    for cell, h in zip(t.rows[0].cells, headers):
        cell.text = h
    for row in rows:
        for cell, v in zip(t.add_row().cells, row):
            cell.text = v
    doc.add_paragraph()


def make(name, title, intro, blocks):
    """blocks: (heading, content). content is a list of prompts, or (headers, rows) for a table."""
    doc = Document()
    for s in doc.sections:
        s.left_margin = s.right_margin = Inches(0.8)
    doc.styles["Normal"].font.size = Pt(11)
    doc.add_heading(title, 0)
    p = doc.add_paragraph("Entrepreneurship Through Startup · Spring 2027")
    p.runs[0].font.color.rgb = RGBColor(0x66, 0x66, 0x66)
    doc.add_paragraph("Name: ______________________    Startup: ______________________    Date: __________")
    doc.add_paragraph(intro)
    for heading, content in blocks:
        doc.add_heading(heading, 1)
        if isinstance(content, tuple):
            table(doc, *content)
        else:
            for prompt in content:
                doc.add_paragraph(prompt, style="List Bullet")
                doc.add_paragraph("")
    doc.save(OUT / f"{name}.docx")


def blank(n, *first):
    """n rows; the first column is prefilled when labels are given."""
    if first:
        return [[label] for label in first]
    return [[""] for _ in range(n)]


def documents():
    make("venture-plan-outline", "Individual Venture Plan", "Clarity matters more than page count. Include source links and assumptions.", [
        ("Opportunity", ["What problem, and what evidence shows it is real?", "Who exactly is the customer?", "Value proposition and what makes it different"]),
        ("Market", ["What did you learn from customer research?", "Competitors and substitutes", "Demand you think you can reach, and how you will test it"]),
        ("Business model", ["Product or service and price", "How you deliver it", "How customers find you", "Resources you need"]),
        ("Startup viability", ["Startup costs and funding need", "Unit economics and recurring costs", "Break-even and realistic early operations"]),
        ("Growth model", ["Path to $50,000 annual operating profit", "Path to $1 million annual revenue", "Capacity, staffing, margins and a downside case"]),
        ("Risk and responsible action", ["Biggest assumptions", "Ethics and constraints", "Next validation steps", "Sources"]),
    ])
    make("evidence-log", "Evidence and Assumption Log", "Record what you actually learned. Label hypothetical findings. Never invent responses.", [
        ("Log", (["Date", "Assumption", "How tested", "Evidence", "Source", "Confidence", "Next step"], blank(10))),
    ])
    make("competitor-comparison", "Competitor Comparison", "Include indirect substitutes, including doing nothing.", [
        ("Comparison", (["", "Us", "Competitor A", "Competitor B", "Substitute"], blank(0, "Customer served", "Price", "What they do well", "Weakness", "Channel", "Why a customer picks them"))),
        ("Our difference", ["What can we credibly claim that others cannot?"]),
    ])
    make("validation-record", "Prototype and Validation Record", "One test per record. Decide what success looks like before you run it.", [
        ("Plan", ["Highest-risk assumption", "Test: interview, survey, observation, experiment or prototype", "Success criteria", "School approvals and privacy steps"]),
        ("Results", ["What happened", "Limits of this evidence", "Decision we changed because of it"]),
    ])
    make("pitch-deck-guide", "Pitch Deck Guide", "One idea per slide. Charts need labels and units.", [
        ("Slides", (["Slide", "Answer this"], [["Problem", "Who hurts, and how do you know?"], ["Evidence", "What did customers do or say?"], ["Solution", "What do you sell?"], ["Market", "Who can you actually reach?"], ["Economics", "Price, cost, margin, break-even"], ["Growth", "$50K profit and $1M revenue"], ["Operations", "Who does the work?"], ["Team", "Roles and contributions"], ["Risk", "What could break, and your response"], ["Ask / next step", "Exactly what you want"]])),
        ("Before you present", ["Rehearse with a timer", "Plan speaker handoffs", "Bring a backup PDF"]),
    ])
    make("pitch-scorecard", "Pitch Scorecard", "Same criteria for every venture. Judge evidence, not popularity.", [
        ("Score", (["Criterion", "Max", "Score", "Notes"], [["Customer value and market opportunity", "20"], ["Financial viability and economics", "25"], ["Feasibility and execution", "20"], ["Scalability", "20"], ["Evidence and risk", "10"], ["Communication", "5"], ["Total", "100"]])),
        ("Feedback", ["One strength", "One priority improvement"]),
    ])
    make("resume", "Resume (one page)", "Real skills and achievements. No private contact details.", [
        ("Summary", ["Two sentences: what you are good at and what you want to do"]),
        ("Skills and strengths", ["Skill, and the evidence for it"]),
        ("Projects and achievements", (["Situation", "Action", "Result"], blank(3))),
        ("Interests", ["What draws you to this kind of work?"]),
    ])
    make("job-description", "Company Profile and Job Description", "No real employment or pay is promised.", [
        ("Company", ["What we do and who for", "Where we are now"]),
        ("Role", ["Title", "Why the company needs it", "Responsibilities", "Essential skills", "Expected work and decision rights"]),
        ("Interview criteria", (["Criterion", "Strong evidence looks like"], blank(4))),
    ])
    make("interview-prompts", "Structured Interview", "Ask every applicant the same core questions.", [
        ("Questions", ["Tell us about work you are proud of: situation, action, result.", "Which part of this role would you own first, and how?", "Describe a time feedback changed your approach.", "How do you keep a commitment when you are stuck?", "What do you want to ask us?"]),
        ("Evidence against criteria", (["Criterion", "Evidence heard"], blank(4))),
    ])
    make("preference-ranking", "Private Preference Ranking", "Only your teacher sees this. Rank at least two where available.", [
        ("Ranking", (["Rank", "Startup and role", "Why it fits"], blank(0, "1", "2", "3"))),
    ])
    make("team-charter", "Team Charter", "Agree on this at kickoff and revisit it after each hire.", [
        ("Company", ["Mission in one sentence", "Priorities for this phase"]),
        ("Ownership", (["Area", "Owner", "Decides"], blank(0, "Finance", "Sales", "Product", "Operations"))),
        ("Working agreement", ["How we communicate", "How we decide when we disagree", "What happens when a task is late"]),
        ("Milestones", (["Milestone", "Owner", "Date"], blank(4))),
    ])
    make("contribution-log", "Contribution Log", "Short entries, visible work products.", [
        ("Log", (["Date", "What I did", "Work product", "Decision I made", "Next"], blank(12))),
    ])
    make("final-proposal-checklist", "Final Proposal Checklist", "Due May 10.", [
        ("Checklist", (["Item", "Owner", "Done"], blank(0, "Executive summary and opportunity", "Demand evidence and competitors", "Validation and proof of concept", "Business model, sales and market size", "Implementation roadmap", "Financial projections, base and downside", "Funding or self-funded path", "Risks, ethics, regulation, sources", "Contribution record", "Deck with a specific ask"))),
    ])
    make("portfolio", "Individual Final Portfolio", "Due May 20.", [
        ("Where I started", ["Original concept and what early research and Competition I taught me"]),
        ("Professional growth", ["Hiring materials, roles, contributions, decisions, collaboration", "A revision I made because of feedback"]),
        ("How the business changed", ["A financial tradeoff", "A risk", "A question still open"]),
        ("Looking ahead", ["Entrepreneurial mindset: what I would do differently", "Evidence-based next step for a future venture"]),
    ])


BOLD = Font(bold=True)
HEAD = Font(bold=True, color="FFFFFF")
HEAD_FILL = PatternFill("solid", fgColor="1F2A44")
INPUT_FILL = PatternFill("solid", fgColor="FFF4CC")


def workbook():
    wb = Workbook()
    m = wb.active
    m.title = "Annual model"
    m.append(["Yellow cells are your inputs. Replace the example with your own assumptions."])
    m.append(["Line", "Founder stage", "Growth stage", "Downside (growth)", "Unit", "Source of estimate"])
    inputs = [("Orders per year", 1000, 10000, 7000, "orders"), ("Average price per order", 100, 100, 100, "$"),
              ("Variable cost per order", 30, 30, 35, "$"), ("Payroll and benefits", 0, 350000, 350000, "$/year"),
              ("Other fixed operating costs", 20000, 150000, 150000, "$/year")]
    for row in inputs:
        m.append(list(row))
    calcs = [("Revenue", "={c}3*{c}4", "$"), ("Variable costs", "={c}3*{c}5", "$"),
             ("Contribution margin", "={c}8-{c}9", "$"), ("Operating profit before tax", "={c}10-{c}6-{c}7", "$"),
             ("Operating margin", "=IF({c}8=0,0,{c}11/{c}8)", "%"),
             ("Break-even orders", '=IF({c}4<={c}5,"never",ROUNDUP(({c}6+{c}7)/({c}4-{c}5),0))', "orders"),
             ("Orders per operating day", "={c}3/250", "orders")]
    for label, formula, unit in calcs:
        m.append([label] + [formula.format(c=c) for c in "BCD"] + [unit])
    for row in range(3, 8):
        for col in "BCD":
            m[f"{col}{row}"].fill = INPUT_FILL
    for row in range(3, 15):
        for col in "BCD":
            m[f"{col}{row}"].number_format = "0.0%" if row == 12 else "#,##0"

    cf = wb.create_sheet("Cash flow")
    cf.append(["Month"] + [str(i) for i in range(1, 13)])
    for label in ["Cash in: sales", "Cash in: funding", "Cash out: startup purchases", "Cash out: variable costs", "Cash out: fixed costs and payroll"]:
        cf.append([label] + [0] * 12)
        for c in cf[cf.max_row][1:]:
            c.fill = INPUT_FILL
    cols = "BCDEFGHIJKLM"
    cf.append(["Net cash flow"] + [f"={c}2+{c}3-{c}4-{c}5-{c}6" for c in cols])
    cf.append(["Ending cash"] + [f"={c}7" if c == "B" else f"={cols[i-1]}8+{c}7" for i, c in enumerate(cols)])

    a = wb.create_sheet("Startup costs")
    a.append(["Item", "Cost ($)", "Source", "How funded"])
    for _ in range(12):
        a.append([None, None, None, None])
    a.append(["Total startup costs", "=SUM(B2:B13)"])

    for ws in wb.worksheets:
        head = 2 if ws.title == "Annual model" else 1
        for c in ws[head]:
            c.font, c.fill, c.alignment = HEAD, HEAD_FILL, Alignment(vertical="center")
        ws.column_dimensions["A"].width = 34
        for col in "BCDEFGHIJKLM":
            ws.column_dimensions[col].width = 17 if ws.title != "Cash flow" else 11
        ws.freeze_panes = f"B{head + 1}"
    m["A1"].font = BOLD
    wb.save(OUT / "financial-model.xlsx")


if __name__ == "__main__":
    OUT.mkdir(exist_ok=True)
    documents()
    workbook()
