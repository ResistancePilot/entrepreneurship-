insert into public.stages (key, title, start_date, end_date, question, position) values
('founders', 'Individual founders', '2027-01-06', '2027-02-11', 'Could this startup serve customers profitably and grow beyond its founder?', 0),
('hiring1', 'Hiring I', '2027-02-18', '2027-02-22', 'From founder to company.', 1),
('companies', 'Startup companies', '2027-02-24', '2027-03-25', 'Can the company deliver its value consistently with people, processes and a defensible path to growth?', 2),
('hiring2', 'Hiring II', '2027-04-05', '2027-04-07', 'Company restructuring.', 3),
('finalists', 'Finalist companies', '2027-04-09', '2027-05-12', 'Can the team persuade experienced professionals that this opportunity merits serious attention?', 4),
('closure', 'Closure', '2027-05-14', '2027-05-20', 'Feedback and individual portfolio.', 5)
on conflict (key) do update set title = excluded.title, start_date = excluded.start_date, end_date = excluded.end_date, question = excluded.question, position = excluded.position;

insert into public.class_sessions (number, date, weekday, stage_key, focus, checkpoint) values
(1, '2027-01-06', 'Wed', 'founders', 'Launch the accelerator. Introduce three growth benchmarks and the competition/hiring process; brainstorm, compare and select a venture.', 'One-page concept and rationale'),
(2, '2027-01-08', 'Fri', 'founders', 'Differentiate a problem from a solution. Define a target customer, problem evidence and a value proposition; identify assumptions.', 'Customer/problem statement'),
(3, '2027-01-12', 'Tue', 'founders', 'Define reachable market; research customers, willingness to pay, trends and demand. Plan ethical customer discovery.', 'Market notes; research plan'),
(4, '2027-01-14', 'Thu', 'founders', 'Compare direct/indirect substitutes; map differentiation, business model, channels and customer journey.', 'Competitor matrix; business model'),
(5, '2027-01-19', 'Tue', 'founders', 'Estimate startup capital, fixed/variable costs, unit economics, pricing and break-even. Build initial model.', 'Startup budget; break-even'),
(6, '2027-01-21', 'Thu', 'founders', 'Reverse-engineer sales volume needed for $50K annual profit; test owner workload, cash needs and compensation.', 'Founder-stage projection'),
(7, '2027-01-25', 'Mon', 'founders', 'Model $1M annual sales by price × volume; identify staffing, capacity, marketing costs and profitability; stress-test downside.', 'Growth-stage projection'),
(8, '2027-01-27', 'Wed', 'founders', 'Preliminary pitches, first cohort; classmates record evidence-based feedback. Remaining founders test their own assumptions.', 'Draft pitch; feedback'),
(9, '2027-02-01', 'Mon', 'founders', 'Preliminary pitches, second cohort; compare feedback and identify highest-impact revisions.', 'Draft pitch; revision priorities'),
(10, '2027-02-03', 'Wed', 'founders', 'Flexible revision block (late opening). Individual conferences; correct evidence/model weaknesses and work on visuals.', 'Revised financial model and claim'),
(11, '2027-02-05', 'Fri', 'founders', 'Pitch clinic and final verification. Practice short Q&A, rehearse timing and submit business plan and deck.', 'Individual plan + pitch deck due'),
(12, '2027-02-09', 'Tue', 'founders', 'Competition I, first cohort. Judge business evidence, growth potential and pitch; all students attend and record constructive feedback.', 'Competition pitch score'),
(13, '2027-02-11', 'Thu', 'founders', 'Competition I, second cohort. Complete judging before announcing which business ideas advance. Discuss next hiring phase.', 'Selection and founder feedback'),
(14, '2027-02-18', 'Thu', 'hiring1', 'Careers workshop: candidates build a one-page resume, identify strengths and review company opportunities. Founders define needed work, write a job description and interview rubric. Everyone prepares interview responses and questions.', 'Resume or job description; interview prep'),
(15, '2027-02-22', 'Mon', 'hiring1', 'Structured hiring event: company introductions, interviews, preference matching, confirmation and team agreement.', 'Hiring record; team assignments'),
(16, '2027-02-24', 'Wed', 'companies', 'Company kickoff: share prior evidence and feedback, assign responsibilities, evaluate competing assumptions and establish working agreement and milestones.', 'Team charter; revision priorities'),
(17, '2027-02-26', 'Fri', 'companies', 'Customer discovery: define a high-risk assumption; design interview, survey, observation or experiment and success criteria.', 'Validation plan and data collection'),
(18, '2027-03-02', 'Tue', 'companies', 'Build a minimum useful prototype, mockup, demo or service workflow; use feedback to change an important decision.', 'Test artifact; iteration notes'),
(19, '2027-03-04', 'Thu', 'companies', 'Create acquisition funnel: reachable customers, channel test, conversion and repeat purchase assumptions, costs and sales targets.', 'Sales/marketing model'),
(20, '2027-03-08', 'Mon', 'companies', 'Map delivery operations, suppliers, bottlenecks and capacity. Connect forecast volume to realistic processes and quality controls.', 'Operations / capacity map'),
(21, '2027-03-10', 'Wed', 'companies', 'Design staffing plan, responsibilities, scheduling, loaded payroll and capacity; test hiring timing and founder delegation.', 'Staffing and cost plan'),
(22, '2027-03-15', 'Mon', 'companies', 'Explore funding, cash needs, business structure, liability, ethical obligations and industry-specific constraints. Research applicable requirements.', 'Risk and funding memo'),
(23, '2027-03-17', 'Wed', 'companies', 'Update projections using new evidence; model base/downside and compare the $50K and $1M growth cases. Audit assumptions and math.', 'Revised financial workbook'),
(24, '2027-03-19', 'Fri', 'companies', 'Integrate the company dossier; peer challenge, rehearsal and Q&A preparation. Submit plan and competition deck.', 'Team dossier + deck due'),
(25, '2027-03-23', 'Tue', 'companies', 'Competition II, first cohort. Three teams (illustrative) present evidence, revised business model, financial growth and execution.', 'Competition pitch score'),
(26, '2027-03-25', 'Thu', 'companies', 'Competition II, second cohort. Complete independent judging; identify finalists and reflect on transferable work.', 'Finalist selection and feedback'),
(27, '2027-04-05', 'Mon', 'hiring2', 'Finalist companies review gaps, current staff and implementation goals; candidates update resumes with real project accomplishments. All prepare evidence-based interviews.', 'Updated resume or staffing plan + posting'),
(28, '2027-04-07', 'Wed', 'hiring2', 'Hiring Event II: opportunities, role interviews, private mutual preferences and teacher-approved placement; restructure teams.', 'Final team chart and role commitments'),
(29, '2027-04-09', 'Fri', 'finalists', 'Reset company plan; integrate new people, prioritize judge feedback, establish goals, milestones and division of labor.', 'Team charter and ownership map'),
(30, '2027-04-13', 'Tue', 'finalists', 'Revisit product, value proposition, business model and competitive advantage. Resolve inconsistencies across plan and model.', 'Refined business model'),
(31, '2027-04-15', 'Thu', 'finalists', 'Extend or strengthen market validation; improve prototype or service proof of concept; document limits and results.', 'Validation / test evidence'),
(32, '2027-04-19', 'Mon', 'finalists', 'Build implementation roadmap: resources, process, hires, customer acquisition, time, dependencies and launch milestones.', 'Action plan with ownership'),
(33, '2027-04-21', 'Wed', 'finalists', 'Audit revenue, expenses, unit economics, break-even, capacity and base/downside cases; update cash needs.', 'Financial workbook audit'),
(34, '2027-04-23', 'Fri', 'finalists', 'Compare funding paths, capital needs, use of funds and milestones. Define a specific, reasonable request or next step.', 'Funding / use-of-funds plan'),
(35, '2027-04-27', 'Tue', 'finalists', 'Stress-test operational bottlenecks, competition, ethics, legal requirements and financial risk. Establish mitigations.', 'Risk register and contingency'),
(36, '2027-04-29', 'Thu', 'finalists', 'Integrate the final business plan; cross-check forecasts, market proof, growth assumptions and citations.', 'Business plan draft'),
(37, '2027-05-04', 'Tue', 'finalists', 'Develop professional pitch deck: problem, evidence, solution, economics, growth, team, risk and clear next step.', 'Final deck draft'),
(38, '2027-05-06', 'Thu', 'finalists', 'Mock industry panel; timed rehearsal with hard questions and independent scoring against final rubric; identify changes.', 'Mock pitch feedback'),
(39, '2027-05-10', 'Mon', 'finalists', 'Refine materials, verify financials and narrative, rehearse speaker handoffs and Q&A. Submit final plan and deck.', 'Final dossier + deck due'),
(40, '2027-05-12', 'Wed', 'finalists', 'Final pitch competition: industry professionals, independent review, Q&A and feedback.', 'Final pitch and panel feedback'),
(41, '2027-05-14', 'Fri', 'closure', 'Debrief panel feedback and compare what changed across rounds; identify the next test or action. Backup event if needed.', 'Panel-feedback response'),
(42, '2027-05-18', 'Tue', 'closure', 'Individual portfolio workshop; organize evidence from founder and company roles. If final event moved, incorporate panel debrief here.', 'Portfolio and reflection draft'),
(43, '2027-05-20', 'Thu', 'closure', 'Submit final portfolio; reflect on entrepreneurial judgment, team leadership and career skills. Recognize all students’ growth.', 'Individual final portfolio due')
on conflict (number) do update set date = excluded.date, weekday = excluded.weekday, stage_key = excluded.stage_key, focus = excluded.focus, checkpoint = excluded.checkpoint;

insert into public.rubrics (key, title, note, criteria) values
('competition', 'Competition selection rubric', 'Used to decide which ventures advance. It is separate from your course grade.', '[{"label": "Customer value and market opportunity", "points": 20, "detail": "Specific need, customer, value proposition and evidence of demand."}, {"label": "Financial viability and economics", "points": 25, "detail": "Credible pricing, costs, margins, break-even, startup/cash needs and profit logic."}, {"label": "Feasibility and execution", "points": 20, "detail": "Operational process, resources, staffing, constraints, and realistic next steps."}, {"label": "Scalability", "points": 20, "detail": "Evidence-backed path to $50K annual profit and $1M annual revenue; capacity and sustainable economics."}, {"label": "Evidence and risk", "points": 10, "detail": "Credible sources, assumptions, test results and risk mitigation appropriate to stage."}, {"label": "Communication", "points": 5, "detail": "Organized pitch and thoughtful, responsive answers."}]'),
('founder_plan', 'Individual venture plan', 'Grades are recorded in Canvas.', '[{"label": "Opportunity/customer/value", "points": 25, "detail": ""}, {"label": "Market and competition", "points": 20, "detail": ""}, {"label": "Business model and pricing", "points": 20, "detail": ""}, {"label": "Startup costs, unit economics and break-even", "points": 25, "detail": ""}, {"label": "Both growth models and downside case", "points": 40, "detail": ""}, {"label": "Risks, sources and unknowns", "points": 10, "detail": ""}]'),
('prelim_pitch', 'Preliminary pitch and revisions', 'Grades are recorded in Canvas.', '[{"label": "Clear initial pitch and evidence", "points": 10, "detail": ""}, {"label": "Active use of feedback", "points": 10, "detail": ""}, {"label": "Specific revisions or justified decisions not to revise", "points": 10, "detail": ""}]'),
('comp1_pitch', 'Competition I pitch', 'Grades are recorded in Canvas.', '[{"label": "Venture argument and evidence", "points": 25, "detail": ""}, {"label": "Financial/growth explanation", "points": 25, "detail": ""}, {"label": "Clarity, visuals and timing", "points": 15, "detail": ""}, {"label": "Responsive Q&A", "points": 15, "detail": ""}]'),
('hiring', 'Each hiring event', 'Grades are recorded in Canvas.', '[{"label": "Professional materials (resume or job posting/staffing plan)", "points": 20, "detail": ""}, {"label": "Interview preparation", "points": 10, "detail": ""}, {"label": "Interview communication and evidence-based evaluation", "points": 15, "detail": ""}, {"label": "Role-fit reflection and commitments", "points": 5, "detail": ""}]'),
('company_dossier', 'Company dossier', 'Grades are recorded in Canvas.', '[{"label": "Customer validation/evidence and documented iteration", "points": 30, "detail": ""}, {"label": "Solution and prototype/feasibility", "points": 20, "detail": ""}, {"label": "Sales and marketing", "points": 20, "detail": ""}, {"label": "Operations and staffing", "points": 25, "detail": ""}, {"label": "Revised financial/growth model", "points": 40, "detail": ""}, {"label": "Risks, funding and source quality", "points": 15, "detail": ""}]'),
('comp2_pitch', 'Competition II pitch', 'Grades are recorded in Canvas.', '[{"label": "Shared venture evidence and execution", "points": 25, "detail": ""}, {"label": "Shared financial/growth case", "points": 20, "detail": ""}, {"label": "Shared organization and visuals", "points": 10, "detail": ""}, {"label": "Individual delivery/contribution and Q&A", "points": 15, "detail": ""}]'),
('contribution2', 'Phase II contribution record', 'Grades are recorded in Canvas.', '[{"label": "Documented work and ownership", "points": 15, "detail": ""}, {"label": "Collaborative follow-through", "points": 10, "detail": ""}, {"label": "Individual explanation of decisions", "points": 5, "detail": ""}]'),
('final_proposal', 'Final company proposal', 'Grades are recorded in Canvas.', '[{"label": "Opportunity, market and competition", "points": 25, "detail": ""}, {"label": "Product/validation and iteration", "points": 25, "detail": ""}, {"label": "Sales/growth strategy", "points": 20, "detail": ""}, {"label": "Operations/staffing and implementation", "points": 25, "detail": ""}, {"label": "Financial modeling, funding and scaling", "points": 40, "detail": ""}, {"label": "Risks, ethics, sources and remaining unknowns", "points": 15, "detail": ""}]'),
('final_pitch', 'Final pitch', 'Grades are recorded in Canvas.', '[{"label": "Shared evidence and value proposition", "points": 25, "detail": ""}, {"label": "Shared financial/growth case", "points": 25, "detail": ""}, {"label": "Shared implementation and risk", "points": 20, "detail": ""}, {"label": "Shared visual communication, timing and coordination", "points": 10, "detail": ""}, {"label": "Individual substantive delivery and Q&A", "points": 20, "detail": ""}]'),
('contribution3', 'Phase III contribution record', 'Grades are recorded in Canvas.', '[{"label": "Evidence of individual work and ownership", "points": 25, "detail": ""}, {"label": "Collaboration and follow-through", "points": 15, "detail": ""}, {"label": "Explanation of decisions and feedback response", "points": 10, "detail": ""}]'),
('portfolio', 'Individual final portfolio', 'Grades are recorded in Canvas.', '[{"label": "Founder-stage evidence and learning", "points": 20, "detail": ""}, {"label": "Professional growth and documented contributions", "points": 30, "detail": ""}, {"label": "Analysis of venture evolution and tradeoffs", "points": 30, "detail": ""}, {"label": "Mindset reflection and actionable next step", "points": 20, "detail": ""}]')
on conflict (key) do update set title = excluded.title, note = excluded.note, criteria = excluded.criteria;

insert into public.deliverables (key, title, stage_key, due_date, scope, rubric_key, instructions) values
('founder_plan', 'Milestone I: Individual venture plan', 'founders', '2027-02-05', 'individual', 'founder_plan', 'Submit a written plan, a financial workbook (or clearly labeled calculation tables) and your pitch deck. Clarity matters more than page count. Use headings and purposeful graphics, and include source links and assumptions.

- **Opportunity:** problem evidence, target customer, value proposition, differentiation
- **Market:** customer research, competitors and substitutes, demand assumptions and how you will test them
- **Business model:** product or service, price, delivery, customer acquisition, resources
- **Startup viability:** startup costs, funding need, unit economics, recurring costs, break-even
- **Growth model:** separate annual forecasts for $50,000 profit and $1 million revenue, with capacity, staffing, margins and a downside case
- **Risk and responsible action:** biggest assumptions, ethics or constraints, next validation steps, credible sources'),
('prelim_revision', 'Preliminary pitch and revision record', 'founders', '2027-02-05', 'individual', 'prelim_pitch', 'Pitch for four minutes, then take two minutes of feedback (Jan 27 or Feb 1). Submit a short revision record with the concrete changes you made, or why you decided not to change something. A summary of praise does not count.'),
('comp1_pitch', 'Competition I pitch', 'founders', '2027-02-09', 'individual', 'comp1_pitch', 'Six minutes to pitch, two minutes of Q&A. You present Feb 9 or Feb 11. Your deck is locked on Feb 5 so both groups are comparable; only approved logistical edits after that.'),
('hiring1', 'Hiring Event I materials', 'hiring1', '2027-02-22', 'individual', 'hiring', '**Candidates:** a one-page resume with real skills and achievements (no private contact details), plus two examples of past work told as situation, action, result.

**Founders:** a short company profile and job description with responsibilities, essential skills, expected work and interview criteria.

Everyone prepares interview answers and questions, and finishes with a role-fit reflection.'),
('company_dossier', 'Milestone II: Company development dossier', 'companies', '2027-03-19', 'team', 'company_dossier', 'An updated business plan, evidence log, financial workbook and competition deck, with at least one documented market-validation activity and one prototype, service workflow or feasibility test.

- What changed since Competition I, and the evidence that justified it
- Customer evidence, target market, solution, prototype or test, feedback and revisions
- Sales channels, acquisition assumptions, repeat use and a plausible sales forecast
- Workflow, capacity, suppliers, staffing and costs at both growth thresholds
- Break-even and profit projections, base and downside cases, funding and cash needs
- Biggest risks, regulatory research, ethics, and each person''s contribution'),
('comp2_pitch', 'Competition II pitch', 'companies', '2027-03-23', 'team', 'comp2_pitch', 'Ten minutes to pitch, six minutes of Q&A. You present Mar 23 or Mar 25. Every team member contributes to delivery or Q&A.'),
('contrib2', 'Phase II contribution record', 'companies', '2027-03-25', 'individual', 'contribution2', 'Document the work you owned, how you followed through with your team, and the reasoning behind your own decisions.'),
('hiring2', 'Hiring Event II materials', 'hiring2', '2027-04-07', 'individual', 'hiring', 'Candidates update their resume with real project accomplishments. Finalist companies post their staffing plan and roles. Finish with a reflection on professional growth and role fit.'),
('final_proposal', 'Milestone III: Final business proposal', 'finalists', '2027-05-10', 'team', 'final_proposal', 'One coherent proposal, an editable financial model, a final pitch deck and supporting evidence. Real sales, outside funding and legal formation are not required.

- Executive summary, customer opportunity, demand evidence, competitors, value proposition
- Refined offer, validation results, iteration, and a demonstration or proof of concept
- Business model, price, sales process, acquisition, market size, growth assumptions
- Implementation roadmap: people, resources, timeline, responsibilities, quality, capacity
- Financial projections: startup and recurring costs, the $50,000 profit and $1 million revenue scenarios, break-even, cash, payroll, base and downside cases
- Funding or self-funded path, use of funds and milestones
- Risks, ethics and regulation, sources, remaining unknowns
- Team contribution record, clear charts, and a specific ask or next step'),
('final_pitch', 'Final pitch to the industry panel', 'finalists', '2027-05-12', 'team', 'final_pitch', 'Twelve minutes to pitch, six minutes of Q&A in front of industry professionals. Proposed date May 12 (backup May 14).'),
('contrib3', 'Phase III contribution record', 'closure', '2027-05-20', 'individual', 'contribution3', 'Evidence of your own work and ownership, collaboration and follow-through, and how you responded to feedback.'),
('portfolio', 'Individual final portfolio', 'closure', '2027-05-20', 'individual', 'portfolio', '- Your original founder concept and what you learned from research, modeling and Competition I
- Professional growth: resume or hiring materials, roles, contributions, decisions, collaboration, and at least one feedback-driven revision
- How the business changed, including one financial tradeoff, one risk and one open question
- What you would do differently, and an evidence-based next step for a future venture')
on conflict (key) do update set title = excluded.title, stage_key = excluded.stage_key, due_date = excluded.due_date, scope = excluded.scope, rubric_key = excluded.rubric_key, instructions = excluded.instructions;

insert into public.resources (key, title, stage_key, body, position) values
('how_class_works', 'How class works', null, 'A typical 75-minute block: 5 min opening decision or case, 15 min mini-lesson, 45 min venture work and check-ins, 10 min submit evidence and plan next steps.

**Every weekly check-in needs:** one artifact or update, your strongest piece of evidence, one unresolved assumption and your next action.

Label hypothetical findings. Never invent interviews, demand or citations. Interviews, prototypes and off-campus work follow school approvals and privacy practices. AI is an aid when authorized: verify facts and math, edit the output and defend your own decisions.', 0),
('benchmarks', 'The three growth benchmarks', null, '| Stage | Target | Explain |
|---|---|---|
| 1. Viable startup | First paying customers; break-even | Problem, willingness to pay, delivery cost, startup funding, first-year assumptions |
| 2. Sustainable founder business | $50,000 annual operating profit | Revenue, volume, costs, owner pay assumptions, cash needs, founder workload |
| 3. Scalable company | $1 million annual revenue | Customer volume, staffing cost and capacity, processes, marketing, capital, margin, risk |

These are modeled targets, not sales quotas. Operating profit is revenue less operating costs before income tax; say whether your own pay is included. $1 million is revenue, not profit.', 1),
('financial_example', 'Financial model: worked example', null, 'Service business, $100 average order, $30 non-payroll variable cost per order. No founder salary included.

| Annual model | Founder stage | Growth stage |
|---|---|---|
| Orders | 1,000 | 10,000 |
| Revenue | $100,000 | $1,000,000 |
| Variable costs | $30,000 | $300,000 |
| Payroll and benefits | $0 | $350,000 |
| Other fixed costs | $20,000 | $150,000 |
| Operating profit before tax | $50,000 | $200,000 |
| Operating margin | 50% | 20% |

Founder-stage break-even: $20,000 / ($100 - $30) = 286 orders. At scale, 10,000 orders over 250 days is 40 a day; a one-hour service needs at least 40 billable hours daily. Check cost and capacity together. Separate startup purchases from recurring costs, use base and downside cases, and show the source of each estimate.', 2),
('judge_prompts', 'Questions judges will ask', null, '- What evidence shows customers would pay, not just like the idea?
- Which assumption drives profit most? What if it is worse than expected?
- What annual volume gets you to $50,000 profit and $1 million revenue?
- What must change operationally when the founder can no longer do all the work?
- What are the biggest risks or regulations, and how will you manage them?
- What would you do with the next increment of time, resources or funding?', 3),
('prelim_guide', 'Preliminary pitches: how they run', 'founders', 'Jan 27 and Feb 1. Four minutes to pitch, two minutes of feedback, one minute to switch. Feedback prompts: What is compelling? What is unsupported? What financial or scaling assumption should be tested?', 4),
('competition_guide', 'Competitions: formats and rules', null, '**Competition I (Feb 9 and 11):** 6 min pitch, 2 min Q&A. Judged on viability, growth potential and evidence, not popularity.

**Competition II (Mar 23 and 25):** 10 min pitch, 6 min Q&A. Stronger evidence expected. About half the companies advance.

**Final (May 12, backup May 14):** 12 min pitch, 6 min Q&A, industry panel.

Results are released only after everyone has presented. Scores and feedback are private. Competition placement has no grade weight.', 5),
('hiring_guide', 'Hiring events: how they run', 'hiring1', '5 min opening, 8 min company recruitment pitches, 30 min interview rotations, 10 min private preference rankings, 12 min offers and matching, 10 min team agreement and reflection.

Candidates rank at least two roles where available. Founders note the strongest evidence against their job criteria. Your teacher reviews matches for skills, fairness and team size. Everyone gets a meaningful role. No real employment or pay is promised. An offer is not a measure of academic performance.', 6),
('final_agenda', 'Final pitch day agenda', 'finalists', '| Time | Activity |
|---|---|
| 9:50-9:55 | Welcome and introductions |
| 9:55-10:15 | Company 1: 12 min pitch, 6 min Q&A, 2 min switch |
| 10:15-10:35 | Company 2 |
| 10:35-10:55 | Company 3 |
| 10:55-11:05 | Scoring, panel comments, recognition |', 7)
on conflict (key) do update set title = excluded.title, stage_key = excluded.stage_key, body = excluded.body, position = excluded.position;
