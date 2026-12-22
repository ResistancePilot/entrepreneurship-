"""Build course.json from the semester plan document.

Usage: python3 content/build_content.py <semester-plan.docx>
Session tables and rubrics are read from the document. Deliverable instructions and student
guides are written here, restated for students (no grade weights: grades live in Canvas).
"""
import json
import re
import sys
from datetime import date
from pathlib import Path

from docx import Document

MONTHS = {"Jan": 1, "Feb": 2, "Mar": 3, "Apr": 4, "May": 5}

STAGES = [
    ("founders", "Individual founders", "2027-01-06", "2027-02-11",
     "Could this startup serve customers profitably and grow beyond its founder?"),
    ("hiring1", "Hiring I", "2027-02-18", "2027-02-22", "From founder to company."),
    ("companies", "Startup companies", "2027-02-24", "2027-03-25",
     "Can the company deliver its value consistently with people, processes and a defensible path to growth?"),
    ("hiring2", "Hiring II", "2027-04-05", "2027-04-07", "Company restructuring."),
    ("finalists", "Finalist companies", "2027-04-09", "2027-05-12",
     "Can the team persuade experienced professionals that this opportunity merits serious attention?"),
    ("closure", "Closure", "2027-05-14", "2027-05-20", "Feedback and individual portfolio."),
]


def sessions(doc):
    out = []
    for table in doc.tables:
        if table.rows[0].cells[0].text.strip() != "Class / Date":
            continue
        for row in table.rows[1:]:
            head, focus, checkpoint = (c.text.strip() for c in row.cells)
            m = re.match(r"(\d+)\s+(\w{3}) (\w{3}) (\d+)", head)
            number, weekday, month, day = m.groups()
            d = date(2027, MONTHS[month], int(day)).isoformat()
            stage = next(s[0] for s in STAGES if s[2] <= d <= s[3])
            out.append({"number": int(number), "date": d, "weekday": weekday, "stage": stage,
                        "focus": " ".join(focus.split()), "checkpoint": " ".join(checkpoint.split())})
    return sorted(out, key=lambda s: s["number"])


def criteria(text):
    out = []
    for part in text.split(";"):
        m = re.match(r"\s*(.+?)\s+(\d+)\.?\s*$", " ".join(part.split()))
        label, points = m.groups()
        out.append({"label": label[0].upper() + label[1:], "points": int(points), "detail": ""})
    return out


RUBRIC_KEYS = {
    "Individual venture plan": "founder_plan",
    "Preliminary pitch and revisions": "prelim_pitch",
    "Competition I pitch": "comp1_pitch",
    "Each hiring event": "hiring",
    "Company dossier": "company_dossier",
    "Competition II pitch": "comp2_pitch",
    "Phase II contribution record": "contribution2",
    "Final company proposal": "final_proposal",
    "Final pitch": "final_pitch",
    "Phase III contribution record": "contribution3",
    "Individual final portfolio": "portfolio",
}


def rubrics(doc):
    out = []
    for table in doc.tables:
        first = table.rows[0].cells[0].text.strip()
        if first == "Selection criterion":
            crit = [{"label": r.cells[0].text.strip(), "points": int(r.cells[1].text),
                     "detail": r.cells[2].text.strip()}
                    for r in table.rows[1:] if r.cells[0].text.strip() != "Total"]
            out.append({"key": "competition", "title": "Competition selection rubric",
                        "note": "Used to decide which ventures advance. It is separate from your course grade.",
                        "criteria": crit})
        elif first == "Assignment":
            for row in table.rows[1:]:
                name = " ".join(row.cells[0].text.split())
                title = re.sub(r"\s*\(\d+\)$", "", name)
                out.append({"key": RUBRIC_KEYS[title], "title": title,
                            "note": "Grades are recorded in Canvas.",
                            "criteria": criteria(row.cells[1].text)})
    return out


def deliverable(key, title, stage, due, scope, rubric, instructions):
    return {"key": key, "title": title, "stage": stage, "due": due, "scope": scope,
            "rubric": rubric, "instructions": instructions}


DELIVERABLES = [
    deliverable("founder_plan", "Milestone I: Individual venture plan", "founders", "2027-02-05", "individual", "founder_plan",
        "Submit a written plan, a financial workbook (or clearly labeled calculation tables) and your pitch deck. Clarity matters more than page count. Use headings and purposeful graphics, and include source links and assumptions.\n\n- **Opportunity:** problem evidence, target customer, value proposition, differentiation\n- **Market:** customer research, competitors and substitutes, demand assumptions and how you will test them\n- **Business model:** product or service, price, delivery, customer acquisition, resources\n- **Startup viability:** startup costs, funding need, unit economics, recurring costs, break-even\n- **Growth model:** separate annual forecasts for $50,000 profit and $1 million revenue, with capacity, staffing, margins and a downside case\n- **Risk and responsible action:** biggest assumptions, ethics or constraints, next validation steps, credible sources"),
    deliverable("prelim_revision", "Preliminary pitch and revision record", "founders", "2027-02-05", "individual", "prelim_pitch",
        "Pitch for four minutes, then take two minutes of feedback (Jan 27 or Feb 1). Submit a short revision record with the concrete changes you made, or why you decided not to change something. A summary of praise does not count."),
    deliverable("comp1_pitch", "Competition I pitch", "founders", "2027-02-09", "individual", "comp1_pitch",
        "Six minutes to pitch, two minutes of Q&A. You present Feb 9 or Feb 11. Your deck is locked on Feb 5 so both groups are comparable; only approved logistical edits after that."),
    deliverable("hiring1", "Hiring Event I materials", "hiring1", "2027-02-22", "individual", "hiring",
        "**Candidates:** a one-page resume with real skills and achievements (no private contact details), plus two examples of past work told as situation, action, result.\n\n**Founders:** a short company profile and job description with responsibilities, essential skills, expected work and interview criteria.\n\nEveryone prepares interview answers and questions, and finishes with a role-fit reflection."),
    deliverable("company_dossier", "Milestone II: Company development dossier", "companies", "2027-03-19", "team", "company_dossier",
        "An updated business plan, evidence log, financial workbook and competition deck, with at least one documented market-validation activity and one prototype, service workflow or feasibility test.\n\n- What changed since Competition I, and the evidence that justified it\n- Customer evidence, target market, solution, prototype or test, feedback and revisions\n- Sales channels, acquisition assumptions, repeat use and a plausible sales forecast\n- Workflow, capacity, suppliers, staffing and costs at both growth thresholds\n- Break-even and profit projections, base and downside cases, funding and cash needs\n- Biggest risks, regulatory research, ethics, and each person's contribution"),
    deliverable("comp2_pitch", "Competition II pitch", "companies", "2027-03-23", "team", "comp2_pitch",
        "Ten minutes to pitch, six minutes of Q&A. You present Mar 23 or Mar 25. Every team member contributes to delivery or Q&A."),
    deliverable("contrib2", "Phase II contribution record", "companies", "2027-03-25", "individual", "contribution2",
        "Document the work you owned, how you followed through with your team, and the reasoning behind your own decisions."),
    deliverable("hiring2", "Hiring Event II materials", "hiring2", "2027-04-07", "individual", "hiring",
        "Candidates update their resume with real project accomplishments. Finalist companies post their staffing plan and roles. Finish with a reflection on professional growth and role fit."),
    deliverable("final_proposal", "Milestone III: Final business proposal", "finalists", "2027-05-10", "team", "final_proposal",
        "One coherent proposal, an editable financial model, a final pitch deck and supporting evidence. Real sales, outside funding and legal formation are not required.\n\n- Executive summary, customer opportunity, demand evidence, competitors, value proposition\n- Refined offer, validation results, iteration, and a demonstration or proof of concept\n- Business model, price, sales process, acquisition, market size, growth assumptions\n- Implementation roadmap: people, resources, timeline, responsibilities, quality, capacity\n- Financial projections: startup and recurring costs, the $50,000 profit and $1 million revenue scenarios, break-even, cash, payroll, base and downside cases\n- Funding or self-funded path, use of funds and milestones\n- Risks, ethics and regulation, sources, remaining unknowns\n- Team contribution record, clear charts, and a specific ask or next step"),
    deliverable("final_pitch", "Final pitch to the industry panel", "finalists", "2027-05-12", "team", "final_pitch",
        "Twelve minutes to pitch, six minutes of Q&A in front of industry professionals. Proposed date May 12 (backup May 14)."),
    deliverable("contrib3", "Phase III contribution record", "closure", "2027-05-20", "individual", "contribution3",
        "Evidence of your own work and ownership, collaboration and follow-through, and how you responded to feedback."),
    deliverable("portfolio", "Individual final portfolio", "closure", "2027-05-20", "individual", "portfolio",
        "- Your original founder concept and what you learned from research, modeling and Competition I\n- Professional growth: resume or hiring materials, roles, contributions, decisions, collaboration, and at least one feedback-driven revision\n- How the business changed, including one financial tradeoff, one risk and one open question\n- What you would do differently, and an evidence-based next step for a future venture"),
]

GUIDES = [
    ("how_class_works", "How class works", None,
     "A typical 75-minute block: 5 min opening decision or case, 15 min mini-lesson, 45 min venture work and check-ins, 10 min submit evidence and plan next steps.\n\n**Every weekly check-in needs:** one artifact or update, your strongest piece of evidence, one unresolved assumption and your next action.\n\nLabel hypothetical findings. Never invent interviews, demand or citations. Interviews, prototypes and off-campus work follow school approvals and privacy practices. AI is an aid when authorized: verify facts and math, edit the output and defend your own decisions."),
    ("benchmarks", "The three growth benchmarks", None,
     "| Stage | Target | Explain |\n|---|---|---|\n| 1. Viable startup | First paying customers; break-even | Problem, willingness to pay, delivery cost, startup funding, first-year assumptions |\n| 2. Sustainable founder business | $50,000 annual operating profit | Revenue, volume, costs, owner pay assumptions, cash needs, founder workload |\n| 3. Scalable company | $1 million annual revenue | Customer volume, staffing cost and capacity, processes, marketing, capital, margin, risk |\n\nThese are modeled targets, not sales quotas. Operating profit is revenue less operating costs before income tax; say whether your own pay is included. $1 million is revenue, not profit."),
    ("financial_example", "Financial model: worked example", None,
     "Service business, $100 average order, $30 non-payroll variable cost per order. No founder salary included.\n\n| Annual model | Founder stage | Growth stage |\n|---|---|---|\n| Orders | 1,000 | 10,000 |\n| Revenue | $100,000 | $1,000,000 |\n| Variable costs | $30,000 | $300,000 |\n| Payroll and benefits | $0 | $350,000 |\n| Other fixed costs | $20,000 | $150,000 |\n| Operating profit before tax | $50,000 | $200,000 |\n| Operating margin | 50% | 20% |\n\nFounder-stage break-even: $20,000 / ($100 - $30) = 286 orders. At scale, 10,000 orders over 250 days is 40 a day; a one-hour service needs at least 40 billable hours daily. Check cost and capacity together. Separate startup purchases from recurring costs, use base and downside cases, and show the source of each estimate."),
    ("judge_prompts", "Questions judges will ask", None,
     "- What evidence shows customers would pay, not just like the idea?\n- Which assumption drives profit most? What if it is worse than expected?\n- What annual volume gets you to $50,000 profit and $1 million revenue?\n- What must change operationally when the founder can no longer do all the work?\n- What are the biggest risks or regulations, and how will you manage them?\n- What would you do with the next increment of time, resources or funding?"),
    ("prelim_guide", "Preliminary pitches: how they run", "founders",
     "Jan 27 and Feb 1. Four minutes to pitch, two minutes of feedback, one minute to switch. Feedback prompts: What is compelling? What is unsupported? What financial or scaling assumption should be tested?"),
    ("competition_guide", "Competitions: formats and rules", None,
     "**Competition I (Feb 9 and 11):** 6 min pitch, 2 min Q&A. Judged on viability, growth potential and evidence, not popularity.\n\n**Competition II (Mar 23 and 25):** 10 min pitch, 6 min Q&A. Stronger evidence expected. About half the companies advance.\n\n**Final (May 12, backup May 14):** 12 min pitch, 6 min Q&A, industry panel.\n\nResults are released only after everyone has presented. Scores and feedback are private. Competition placement has no grade weight."),
    ("hiring_guide", "Hiring events: how they run", "hiring1",
     "5 min opening, 8 min company recruitment pitches, 30 min interview rotations, 10 min private preference rankings, 12 min offers and matching, 10 min team agreement and reflection.\n\nCandidates rank at least two roles where available. Founders note the strongest evidence against their job criteria. Your teacher reviews matches for skills, fairness and team size. Everyone gets a meaningful role. No real employment or pay is promised. An offer is not a measure of academic performance."),
    ("final_agenda", "Final pitch day agenda", "finalists",
     "| Time | Activity |\n|---|---|\n| 9:50-9:55 | Welcome and introductions |\n| 9:55-10:15 | Company 1: 12 min pitch, 6 min Q&A, 2 min switch |\n| 10:15-10:35 | Company 2 |\n| 10:35-10:55 | Company 3 |\n| 10:55-11:05 | Scoring, panel comments, recognition |"),
]


def build(docx_path):
    doc = Document(docx_path)
    return {
        "course": {"title": "Entrepreneurship Through Startup", "term": "Spring 2027",
                   "teacher": "Mr. E", "block": "F Block",
                   "meeting": "Gold 1: 9:50-11:05 a.m. Gold 2: 8:15-9:30 a.m. LC106, The Makery."},
        "stages": [dict(zip(("key", "title", "start", "end", "question"), s)) for s in STAGES],
        "sessions": sessions(doc),
        "deliverables": DELIVERABLES,
        "rubrics": rubrics(doc),
        "guides": [dict(zip(("key", "title", "stage", "body"), g)) for g in GUIDES],
    }


if __name__ == "__main__":
    out = Path(__file__).parent / "course.json"
    out.write_text(json.dumps(build(sys.argv[1]), indent=1, ensure_ascii=False) + "\n")
