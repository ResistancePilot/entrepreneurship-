-- The rewrite as applied to the Entrepreneurship Hub database, in order.
with n(key,i,s,d,w) as (values
('class_01',1,$q$You judged at least three ideas against the same questions, so anyone can see why one beat the others.$q$,$q$You listed several ideas but judged each on different things. Put them in one table and score every idea on the same questions.$q$,$q$There is only one idea, so there was nothing to choose.$q$),
('class_01',2,$q$In a sentence or two a stranger knows who you help and what you do for them.$q$,$q$The customer or the offer is fuzzy ("people," "an app"). Name one kind of person and one job you do for them.$q$,$q$A reader cannot tell what you would sell or to whom.$q$),
('class_01',3,$q$You point to something real: a skill you have, something you have seen, or a test you can run this month.$q$,$q$The reason is mostly that you like it. Add what you can do or find out that makes it worth your semester.$q$,$q$No reason is given.$q$),
('class_02',1,$q$One specific person in one specific situation has a problem, described without mentioning your product.$q$,$q$The customer or problem is broad. Narrow it until you could name someone who has it.$q$,$q$You described your product and called its absence the problem.$q$),
('class_02',2,$q$You say what result the customer gets and why it beats what they do now.$q$,$q$The benefit could fit any business ("saves time and money"). Say how much, or compared with what.$q$,$q$No value to the customer is stated.$q$),
('class_02',3,$q$Each assumption can be proven wrong by a test, and the one that would sink you is first.$q$,$q$Assumptions are vague or unranked. Rewrite each as "I think customers will..." and order them by damage if false.$q$,$q$No assumptions, as if everything were already known.$q$),
('class_03',1,$q$You start with everyone nearby and narrow step by step to who would pay this year, with each number labeled.$q$,$q$You give one big total with little narrowing. Show who drops out at each step and why.$q$,$q$No estimate of how many customers you could reach.$q$),
('class_03',2,$q$You name whom you will ask, what you will ask about their past behavior, and how many.$q$,$q$The plan is general ("survey people"). Write the actual questions and a number of people.$q$,$q$No plan for learning from customers.$q$),
('class_03',3,$q$You explain consent and privacy, and every number is marked as sourced or assumed.$q$,$q$You cover consent or sources, but not both.$q$,$q$Neither consent nor sources are addressed.$q$),
('class_04',1,$q$Your matrix includes direct rivals, other ways to solve the problem, and doing nothing, and admits where they win.$q$,$q$Only look-alike competitors. Ask what your customer does today instead of buying from anyone like you.$q$,$q$No comparison, or a claim that there is no competition.$q$),
('class_04',2,$q$It is clear who pays, what they get, the price, and how they find you.$q$,$q$One of those pieces is missing or does not connect to the others.$q$,$q$No business model.$q$),
('class_04',3,$q$Your difference is something the customer would care about, and the journey shows each step and where people might quit.$q$,$q$The difference or the steps are vague ("better quality"). Say what the customer would notice.$q$,$q$Neither a difference nor a journey.$q$),
('class_05',1,$q$Every cost is sorted into startup, fixed or variable, with the items listed.$q$,$q$Costs are missing or in the wrong group. Check fees, travel, mistakes and supplies.$q$,$q$No cost list.$q$),
('class_05',2,$q$You show price minus variable cost per sale and explain why a customer would accept that price.$q$,$q$The math is there but the price seems picked from the air. Compare it with what people pay now.$q$,$q$No per-sale math.$q$),
('class_05',3,$q$Break-even is correct, the formula is shown, and you say what the number means for a normal month.$q$,$q$Small errors or hidden steps. Show fixed costs divided by contribution, rounded up.$q$,$q$No break-even.$q$),
('class_06',1,$q$You work backward from $50,000 profit to a number of sales, showing each step.$q$,$q$The calculation is incomplete. Add fixed costs to the profit target, then divide by contribution per sale.$q$,$q$No calculation.$q$),
('class_06',2,$q$You test whether one person could really do that much work in the busiest month, and say what you would be paid.$q$,$q$You cover workload or pay, but not both.$q$,$q$Workload, cash and pay are not addressed.$q$),
('class_06',3,$q$You rerun the numbers with fewer sales and say what you would do about it.$q$,$q$You show a lower number but not what it means for you.$q$,$q$No bad case.$q$),
('class_07',1,$q$Price times volume reaches $1 million, and each assumption is stated.$q$,$q$The assumptions are unclear. Say where the average sale and sales count come from.$q$,$q$You state $1 million without showing how sales get there.$q$),
('class_07',2,$q$The volume is turned into workers, managers, equipment and marketing, each with a cost.$q$,$q$Major costs are missing. Ask what a company ten times your size pays for that you do not.$q$,$q$No costs of delivering the sales.$q$),
('class_07',3,$q$You change the riskiest number, recalculate, and report the result even if it is a loss.$q$,$q$The test is too gentle to teach anything. Move the number that scares you.$q$,$q$No bad-year test.$q$),
('class_08',1,$q$A listener can follow problem, solution and money in order.$q$,$q$Parts are missing or out of order. Lead with the customer's problem.$q$,$q$No draft.$q$),
('class_08',2,$q$You wrote down specific comments and questions, close to the words used.$q$,$q$Notes are vague ("they liked it"). Capture what they questioned.$q$,$q$No feedback recorded.$q$),
('class_08',3,$q$You named a strength, a gap backed by something you noticed, and a test the presenter could run.$q$,$q$Kind but general. Point to one claim or number.$q$,$q$No feedback, or comments about the person instead of the business.$q$),
('class_09',1,$q$Comments are grouped by theme and weighed by how much they affect whether the business works.$q$,$q$A list with no comparison. Which comments repeat, and which matter most?$q$,$q$Feedback is not compared.$q$),
('class_09',2,$q$A short, ordered list of the changes that matter most.$q$,$q$You plan to change everything. Pick the two that would change a judge's mind.$q$,$q$No priorities.$q$),
('class_09',3,$q$Each choice has a reason, including what you decided to leave alone.$q$,$q$Reasons are thin ("someone said so"). Tie each to evidence or a number.$q$,$q$No reasons.$q$),
('class_10',1,$q$Before and after are side by side, so the change is obvious.$q$,$q$Only the new version appears. Show what you replaced.$q$,$q$Nothing changed or the change is not shown.$q$),
('class_10',2,$q$The change follows from something you learned or a math error you caught.$q$,$q$The link to evidence is weak. Say what made you change it.$q$,$q$No support for the change.$q$),
('class_10',3,$q$You name what is still unproven and the next step to check it.$q$,$q$You name a weakness with no plan to check it.$q$,$q$You claim nothing is weak.$q$),
('class_14',1,$q$One page where every skill has proof, or every duty is something a person would actually do.$q$,$q$General words ("hard-working," "help out"). Replace them with actions and results.$q$,$q$No resume or job description.$q$),
('class_14',2,$q$Real stories with your own action and the result, or questions that ask candidates for real examples.$q$,$q$Examples or questions are thin. Use situation, action, result.$q$,$q$No stories or questions.$q$),
('class_14',3,$q$You match skills to the work honestly and name one thing you want to get better at.$q$,$q$You assume you fit. Say why, and where you would need help.$q$,$q$Fit is not addressed.$q$),
('class_16',1,$q$Every area of work has exactly one owner.$q$,$q$Some work has no owner, or "everyone" owns it.$q$,$q$No roles.$q$),
('class_16',2,$q$You say when you meet, how you decide disagreements, and what happens after a missed task.$q$,$q$The agreement is vague ("we will communicate"). Add days and actions.$q$,$q$No working agreement.$q$),
('class_16',3,$q$Assumptions are ranked using evidence you already have.$q$,$q$Listed but not ranked. Which one would hurt most if wrong?$q$,$q$No priorities.$q$),
('class_17',1,$q$You chose the belief that would sink the company if false.$q$,$q$You chose a safe or minor one. Test what you are nervous about.$q$,$q$No assumption chosen.$q$),
('class_17',2,$q$The test watches what people do (book, pay, sign up) and can be run safely with approval.$q$,$q$The test only asks opinions. Find a way to see an action.$q$,$q$No method.$q$),
('class_17',3,$q$A number and a date are set before the test, plus what you will do if you miss.$q$,$q$Success is loose ("people are interested"). Put a number on it.$q$,$q$No success line.$q$),
('class_18',1,$q$The cheapest version that gets a real reaction.$q$,$q$More than you needed to build, or too rough for anyone to react to.$q$,$q$Nothing to test.$q$),
('class_18',2,$q$You report what actually happened with numbers, including disappointments.$q$,$q$Only good news. What surprised or disappointed you?$q$,$q$No results.$q$),
('class_18',3,$q$An important decision changed, or you explain why the evidence says keep it.$q$,$q$The change is cosmetic (color, name). Look at customer, price or delivery.$q$,$q$No decision is mentioned.$q$),
('class_19',1,$q$You name who you can reach and one channel you will test first, and why.$q$,$q$You list every channel. Pick one you can measure.$q$,$q$No customer or channel.$q$),
('class_19',2,$q$Each step from reached to bought has a count, marked tested or assumed.$q$,$q$Some steps are missing.$q$,$q$No funnel.$q$),
('class_19',3,$q$Cost to win a customer, repeat purchases and a sales target are all there and fit together.$q$,$q$One or two are missing.$q$,$q$None of them.$q$),
('class_20',1,$q$Every step from order to payment is shown, with suppliers and who does what.$q$,$q$Steps are skipped. Walk through one order and write down all of it.$q$,$q$No map.$q$),
('class_20',2,$q$You find the step that limits everything and calculate capacity from timing or a labeled estimate.$q$,$q$You name a limit but give no numbers.$q$,$q$No bottleneck or capacity.$q$),
('class_20',3,$q$You compare forecast sales with what you can deliver and change whichever is wrong.$q$,$q$You compare them but leave the gap.$q$,$q$No check.$q$),
('class_21',1,$q$Duties and schedules are clear, with no gaps or double-ups.$q$,$q$Some work overlaps or nobody has it.$q$,$q$Missing.$q$),
('class_21',2,$q$Cost per person includes taxes and benefits, and headcount matches the work to be delivered.$q$,$q$Wages only. Add the other costs, labeled as estimates.$q$,$q$No staff costs.$q$),
('class_21',3,$q$You say what will trigger a hire and which task the founder hands off first.$q$,$q$You give a trigger or a handoff, but not both.$q$,$q$Neither.$q$),
('class_22',1,$q$How much, by when, from where, and what happens if it does not come.$q$,$q$An amount with no timing or source.$q$,$q$No funding or cash need.$q$),
('class_22',2,$q$Structure, liability, rules and ethics specific to your industry.$q$,$q$Only some are covered, or the risks could apply to any business.$q$,$q$None covered.$q$),
('class_22',3,$q$You separate what you confirmed from what still needs checking.$q$,$q$Guesses read like facts. Add "not yet confirmed" where true.$q$,$q$Claims have no support.$q$),
('class_23',1,$q$Numbers changed because of what you learned, and each change says why.$q$,$q$Numbers changed with no explanation.$q$,$q$No update.$q$),
('class_23',2,$q$$50K and $1M are side by side, with a downside.$q$,$q$One case is missing.$q$,$q$Cases are missing.$q$),
('class_23',3,$q$A teammate can follow the math, totals agree and assumptions are listed.$q$,$q$Some errors or hidden assumptions.$q$,$q$The work cannot be checked.$q$),
('class_27',1,$q$Company: gaps tied to goals. Candidate: real project work added, with results.$q$,$q$General claims ("we need help," "I learned a lot").$q$,$q$Missing.$q$),
('class_27',2,$q$Current and specific enough that someone could decide to apply or interview you.$q$,$q$Thin or out of date.$q$,$q$Missing.$q$),
('class_27',3,$q$You prepared examples or questions that ask for proof.$q$,$q$Opinions only.$q$,$q$No preparation.$q$),
('class_28',1,$q$Everyone appears with a clear area.$q$,$q$Someone or some area is missing.$q$,$q$No chart.$q$),
('class_28',2,$q$Each person has a specific task with a date.$q$,$q$Commitments are general ("help with marketing").$q$,$q$No commitments.$q$),
('class_28',3,$q$Each important job has an owner and a backup.$q$,$q$Some jobs depend on one person with no backup.$q$,$q$Coverage is not considered.$q$),
('class_29',1,$q$Every area has an owner, and new members have real ones.$q$,$q$Some ownership is unclear.$q$,$q$No ownership shown.$q$),
('class_29',2,$q$Judge comments are turned into specific actions, or you say why not.$q$,$q$Feedback is mentioned but nothing follows.$q$,$q$Feedback is ignored.$q$),
('class_29',3,$q$Goals have a number and a date.$q$,$q$Goals are vague ("grow").$q$,$q$No goals.$q$),
('class_30',1,$q$Product, customer, value and revenue each fit in a sentence and agree.$q$,$q$One part is unclear.$q$,$q$Model is missing.$q$),
('class_30',2,$q$You say why a customer would choose you, with evidence.$q$,$q$The edge could be anyone's ("quality," "service").$q$,$q$No edge.$q$),
('class_30',3,$q$You found where plan and model disagreed and fixed it.$q$,$q$Some mismatches remain.$q$,$q$Not checked.$q$),
('class_31',1,$q$New tests since the last round that aim at what was still unproven.$q$,$q$Mostly old evidence repeated.$q$,$q$No new proof.$q$),
('class_31',2,$q$Numbers and feedback are recorded so someone else could read them.$q$,$q$A loose summary.$q$,$q$No results.$q$),
('class_31',3,$q$You say plainly what the evidence cannot show (sample size, one site, one season).$q$,$q$Limits are brief or partial.$q$,$q$Limits are not stated.$q$),
('class_32',1,$q$Every step has one named owner.$q$,$q$Some steps have no owner.$q$,$q$No plan.$q$),
('class_32',2,$q$The order is realistic and shows what must happen before what.$q$,$q$Dates with no dependencies.$q$,$q$No timing.$q$),
('class_32',3,$q$Resources, hires and customer milestones are all included.$q$,$q$An important piece is missing.$q$,$q$No milestones.$q$),
('class_33',1,$q$Key results recalculate by hand and match across every sheet and slide.$q$,$q$Small errors remain.$q$,$q$Not checked.$q$),
('class_33',2,$q$Revenue, costs, unit economics, break-even, capacity and both cases are all audited.$q$,$q$Some were skipped.$q$,$q$Little was audited.$q$),
('class_33',3,$q$You list what you fixed and give the updated cash need.$q$,$q$You give one of the two.$q$,$q$Neither.$q$),
('class_34',1,$q$Funding paths are compared by what each would cost you.$q$,$q$Options are listed, not compared.$q$,$q$One option with no explanation.$q$),
('class_34',2,$q$Each dollar is itemized and the total matches the ask.$q$,$q$Rough amounts.$q$,$q$No use of funds.$q$),
('class_34',3,$q$A sensible amount tied to what it will prove and by when.$q$,$q$An ask with a vague goal.$q$,$q$No ask or next step.$q$),
('class_35',1,$q$Operations, competitors, ethics, legal and money risks are all considered.$q$,$q$A narrow range.$q$,$q$Few or no risks.$q$),
('class_35',2,$q$You say which risks matter most, using both how likely and how bad.$q$,$q$All risks are treated the same.$q$,$q$No weighing.$q$),
('class_35',3,$q$Each major risk has a concrete action and someone watching it.$q$,$q$Plans are vague ("be careful").$q$,$q$No plans.$q$),
('class_36',1,$q$All main sections are there, even if rough.$q$,$q$Gaps remain.$q$,$q$Mostly missing.$q$),
('class_36',2,$q$Forecasts, evidence and assumptions tell the same story.$q$,$q$Some sections conflict.$q$,$q$Not checked.$q$),
('class_36',3,$q$Every claim has a source or an "assumption" label.$q$,$q$Some claims do.$q$,$q$Claims are unsupported.$q$),
('class_37',1,$q$Problem, evidence, solution, economics, growth, team and risk flow in order.$q$,$q$Some parts are missing.$q$,$q$No clear story.$q$),
('class_37',2,$q$One point per slide, readable from the back of the room.$q$,$q$Crowded slides.$q$,$q$Unreadable or missing.$q$),
('class_37',3,$q$The deck ends with a clear, specific ask or action.$q$,$q$The ending is vague.$q$,$q$No next step.$q$),
('class_38',1,$q$You captured the hard questions, the scores and where you stumbled.$q$,$q$Partial notes.$q$,$q$Nothing recorded.$q$),
('class_38',2,$q$A few specific changes, each with an owner.$q$,$q$General intentions ("practice more").$q$,$q$No changes chosen.$q$),
('class_38',3,$q$You say what worked and what did not, including your timing.$q$,$q$A brief note.$q$,$q$No reflection.$q$),
('class_41',1,$q$You answer the panel's main points, including any you disagree with, and say why.$q$,$q$You repeat their comments without responding.$q$,$q$No response.$q$),
('class_41',2,$q$You show what changed from round to round and what caused it.$q$,$q$A list of versions with no why.$q$,$q$Change is not shown.$q$),
('class_41',3,$q$One specific action with a success line.$q$,$q$A vague next step.$q$,$q$No next step.$q$),
('class_42',1,$q$Real work from both your founder and company phases.$q$,$q$One phase gets most of the attention.$q$,$q$Little evidence.$q$),
('class_42',2,$q$A reader can follow it without you, because each item says why it is there.$q$,$q$Items with no explanation.$q$,$q$Hard to follow.$q$),
('class_42',3,$q$A specific moment, what you thought before, and how your judgment changed.$q$,$q$General lessons ("teamwork matters").$q$,$q$No reflection.$q$)
), b as (select r.key, jsonb_agg(case when n.s is null then e.c else jsonb_set(e.c,'{detail}', to_jsonb(format('Strong (%s): %s Developing (%s): %s Missing or weak (%s): %s', substring(e.c->>'detail' from 'Strong \(([^)]*)\)'), n.s, substring(e.c->>'detail' from 'Developing \(([^)]*)\)'), n.d, substring(e.c->>'detail' from 'Missing or weak \(([^)]*)\)'), n.w))) end order by e.i) c from public.rubrics r cross join lateral jsonb_array_elements(r.criteria) with ordinality e(c,i) left join n on n.key=r.key and n.i=e.i where r.key in (select key from n) group by r.key)
update public.rubrics r set criteria=b.c from b where b.key=r.key returning r.key;

with n(key,i,s,d,w) as (values
('founder_plan',1,$q$A reader can picture your customer, sees proof the problem is real (what people did or paid, not only what they said), and understands why your offer follows from that.$q$,$q$The customer or problem is broad, the proof is mostly opinion, or the value could belong to any business. Narrow the customer and add one thing someone actually did.$q$,$q$No clear customer or problem, or the section only describes your product.$q$),
('founder_plan',2,$q$You build the market up from people you can reach, label every number, and compare direct, indirect and do-nothing alternatives, including where they beat you.$q$,$q$The market is a big or vague total, some numbers have no source, or the comparison is partial or tilted your way.$q$,$q$No usable market estimate, or no alternatives.$q$),
('founder_plan',3,$q$How you sell, deliver, price and find customers all fit together, and you can say why the price is believable.$q$,$q$The pieces are listed but not connected, or the price is weakly justified. Trace one customer from first hearing of you to paying.$q$,$q$No clear way to sell, deliver or price.$q$),
('founder_plan',4,$q$Startup, variable and fixed costs are separated, the math is right, and someone else could rebuild your funding need and break-even from what you show.$q$,$q$Some costs are missing or mixed up, there are small errors, or assumptions are hidden.$q$,$q$No break-even, or the numbers cannot be followed.$q$),
('founder_plan',5,$q$Two separate forecasts ($50,000 profit and $1 million revenue) show volume, capacity, staffing, margin and a bad case. A loss can earn full credit if you explain it.$q$,$q$Both are there, but capacity, staffing or the downside is weak, or the math has gaps. Check whether real people could do the work in your busiest month.$q$,$q$One or both forecasts are missing, or revenue is treated as profit.$q$),
('founder_plan',6,$q$You name what would hurt most if wrong, how you will test it next, and where your facts came from.$q$,$q$Risks could apply to any business, or sources are incomplete.$q$,$q$No risks or sources, or invented facts presented as real. Label anything you have not verified.$q$),
('prelim_pitch',1,$q$Within four minutes a listener can repeat your customer, problem, solution and key number, and knows what backs them up.$q$,$q$The main idea comes through, but the evidence or order is weak.$q$,$q$The idea is hard to follow or has no support.$q$),
('prelim_pitch',2,$q$You recorded specific comments and judged which matter most to whether the business works.$q$,$q$Some feedback recorded, with little weighing.$q$,$q$No record, or only compliments listed.$q$),
('prelim_pitch',3,$q$Each decision says what you changed, or why you did not, with a reason or evidence. "Test first" is a valid decision.$q$,$q$Changes are vague or reasons thin.$q$,$q$No decisions recorded.$q$),
('comp1_pitch',1,$q$One connected argument runs from problem to solution to money. Claims are backed up and you say what you have not proven.$q$,$q$The argument has gaps or several claims with nothing behind them.$q$,$q$No clear argument or evidence.$q$),
('comp1_pitch',2,$q$You explain price, what you keep per sale, break-even and both growth targets correctly, including what would have to be true.$q$,$q$Numbers are shown but only partly explained, or contain errors.$q$,$q$The money is missing or cannot be followed.$q$),
('comp1_pitch',3,$q$One readable idea per slide, you talk to the room instead of reading, and you finish on time.$q$,$q$Crowded or uneven, or somewhat over or under time.$q$,$q$Hard to follow or far off time.$q$),
('comp1_pitch',4,$q$You answer the question that was asked, give one piece of evidence, and say so when something is untested.$q$,$q$You answer partly or drift.$q$,$q$You cannot answer, or you make something up.$q$),
('comp2_pitch',1,$q$The team shows what it tested, what changed as a result and how it will actually deliver.$q$,$q$Evidence or the delivery plan is partial.$q$,$q$Little evidence or plan.$q$),
('comp2_pitch',2,$q$Numbers are current, agree everywhere and are explained, with a downside case.$q$,$q$Some inconsistencies or thin explanation.$q$,$q$Missing or contradictory.$q$),
('comp2_pitch',3,$q$Logical order, handoffs that lead into the next speaker, readable visuals, within time.$q$,$q$Uneven order, visuals or timing.$q$,$q$Disorganized.$q$),
('comp2_pitch',4,$q$You deliver or answer with real command of the company, including parts that were not yours.$q$,$q$You know your own part but struggle beyond it. Have teammates quiz you on theirs.$q$,$q$No meaningful contribution.$q$),
('company_dossier',1,$q$At least one real test of the market, with what it cannot show, and changes since Competition I traced to what you learned. A missed target reported honestly counts.$q$,$q$The test is weak, or it is unclear how it caused your changes.$q$,$q$No validation or comparable approved evidence.$q$),
('company_dossier',2,$q$People used or reacted to a prototype, service walkthrough or feasibility test, and it changed or confirmed a decision.$q$,$q$Something was built but barely tested.$q$,$q$Nothing built or tested.$q$),
('company_dossier',3,$q$Channel, cost to win a customer, repeat purchases and the sales forecast follow from each other, each labeled tested or assumed.$q$,$q$Channels are listed with weak or missing numbers.$q$,$q$No sales plan.$q$),
('company_dossier',4,$q$Workflow, bottleneck, suppliers, staffing and costs show you could actually deliver both growth targets.$q$,$q$Some pieces are missing, or capacity was never checked against sales.$q$,$q$No believable way to deliver.$q$),
('company_dossier',5,$q$Updated with what you learned; both targets, break-even, cash, base and downside cases; math checks out. Weak results shown honestly can earn full credit.$q$,$q$Only partly updated, or has errors and unclear assumptions.$q$,$q$Not updated, or unusable.$q$),
('company_dossier',6,$q$Your biggest risks, the rules that apply, ethics, funding and cash needs, backed by sources you opened yourself.$q$,$q$Generic risks or thin sources.$q$,$q$Missing.$q$),
('final_proposal',1,$q$A specific customer, evidence they want this, a market you can reach and a comparison that admits where others win.$q$,$q$Only partly supported.$q$,$q$Unclear or unsupported.$q$),
('final_proposal',2,$q$A refined offer, test results with their limits, the changes they caused and something that demonstrates it works.$q$,$q$Some testing or changes, but weakly connected.$q$,$q$No validation or demonstration.$q$),
('final_proposal',3,$q$Price, sales process, how you win customers and growth assumptions fit this particular market.$q$,$q$The strategy is general enough to fit any business.$q$,$q$Missing.$q$),
('final_proposal',4,$q$A roadmap with people, resources, dates, one owner per step, a quality check and capacity that matches sales.$q$,$q$The roadmap has gaps.$q$,$q$No workable plan.$q$),
('final_proposal',5,$q$Startup and recurring costs, both targets, break-even, cash, payroll, base and downside, and funding that matches the need. A reader can rebuild key results.$q$,$q$Mostly complete, with errors or weak assumptions.$q$,$q$Major pieces missing or unreliable.$q$),
('final_proposal',6,$q$Specific risks and responses, the rules that apply, sources, what you still do not know, and a clear ask or next step.$q$,$q$General or incomplete.$q$,$q$Missing.$q$),
('final_pitch',1,$q$The panel can tell who needs this, why, and what proves it.$q$,$q$The value is clear but the proof is thin.$q$,$q$Value or proof is unclear.$q$),
('final_pitch',2,$q$Believable numbers that agree with your model, with the assumption that matters most and the downside said out loud.$q$,$q$Some gaps or unexplained numbers.$q$,$q$Missing or contradictory.$q$),
('final_pitch',3,$q$Realistic steps with owners, and a response to each of your biggest risks.$q$,$q$The plan or the risks are general.$q$,$q$Missing.$q$),
('final_pitch',4,$q$Clear visuals, smooth handoffs, finished within 12 minutes.$q$,$q$Uneven visuals, handoffs or timing.$q$,$q$Disorganized.$q$),
('final_pitch',5,$q$You own a real section and answer with evidence, briefly and calmly.$q$,$q$Limited delivery or answers.$q$,$q$No meaningful part.$q$),
('hiring',1,$q$Accurate and short; every skill or job duty is tied to real work; no phone, address or personal email.$q$,$q$Generic or incomplete in places. Swap each adjective for something you did or something the hire will do.$q$,$q$Missing or unusable.$q$),
('hiring',2,$q$Candidates bring two work stories and two questions about the company. Founders bring the same core questions for everyone and criteria written in advance.$q$,$q$Some preparation, but incomplete.$q$,$q$No visible preparation.$q$),
('hiring',3,$q$You listen, answer with examples, and judge others on what you heard and wrote down.$q$,$q$Some specific answers or notes, mixed with gut impressions.$q$,$q$Little participation or no evidence used. Getting an offer never affects this score.$q$),
('hiring',4,$q$You name a strength, a gap and one concrete commitment to your team.$q$,$q$General reflection.$q$,$q$Missing.$q$),
('contribution2',1,$q$Specific tasks that were yours, each with proof (file, photo, link, notes).$q$,$q$Some tasks or proof missing.$q$,$q$No record of your own work.$q$),
('contribution2',2,$q$You show promises kept, and for any miss, that you told your team and fixed it.$q$,$q$Follow-through only partly shown.$q$,$q$Not shown.$q$),
('contribution2',3,$q$You explain a decision that was yours, what else you could have done and why you chose.$q$,$q$A decision is named with little reasoning.$q$,$q$Missing.$q$),
('contribution3',1,$q$Specific work you owned, with proof someone else could open.$q$,$q$Some work or proof missing.$q$,$q$No record.$q$),
('contribution3',2,$q$You show how work was coordinated and delivered, and how you repaired anything late.$q$,$q$Partly shown.$q$,$q$Not shown.$q$),
('contribution3',3,$q$You explain your decisions and what feedback changed, or why it did not.$q$,$q$Little reasoning.$q$,$q$Missing.$q$),
('portfolio',1,$q$Your first concept, the evidence you gathered and what Competition I taught you, with a before and after.$q$,$q$Mostly retelling what happened.$q$,$q$Missing.$q$),
('portfolio',2,$q$Hiring materials, roles and contributions with proof, plus one revision that feedback caused.$q$,$q$Some items or proof missing.$q$,$q$Little evidence.$q$),
('portfolio',3,$q$You explain why the business changed and what each change cost you, with one financial tradeoff, one risk and one open question.$q$,$q$Changes are described without much analysis.$q$,$q$No analysis.$q$),
('portfolio',4,$q$You tie a trait to a real moment and name a next step you would take based on evidence.$q$,$q$General reflection or a vague next step.$q$,$q$Missing.$q$)
), b as (select r.key, jsonb_agg(case when n.s is null then e.c else jsonb_set(e.c,'{detail}', to_jsonb(format('Strong (%s): %s Developing (%s): %s Missing or weak (%s): %s', substring(e.c->>'detail' from 'Strong \(([^)]*)\)'), n.s, substring(e.c->>'detail' from 'Developing \(([^)]*)\)'), n.d, substring(e.c->>'detail' from 'Missing or weak \(([^)]*)\)'), n.w))) end order by e.i) c from public.rubrics r cross join lateral jsonb_array_elements(r.criteria) with ordinality e(c,i) left join n on n.key=r.key and n.i=e.i where r.key in (select key from n) group by r.key)
update public.rubrics r set criteria=b.c from b where b.key=r.key returning r.key;

with comp(i,d) as (values
(1,$q$A specific customer with a real need, a clear reason to choose this, and evidence that people want it (actions count more than compliments).$q$),
(2,$q$A believable price, costs, what is kept per sale, break-even, startup and cash needs, and how the venture makes a profit.$q$),
(3,$q$Could this team actually deliver it? Process, resources, staffing, limits and realistic next steps.$q$),
(4,$q$A path to $50,000 annual profit and $1 million annual revenue that people and capacity could really support.$q$),
(5,$q$Credible sources, labeled assumptions, test results including misses, and a plan for the biggest risks, suited to this stage.$q$),
(6,$q$An organized pitch and thoughtful answers that respond to the question asked.$q$)
), c as (select r.key, jsonb_agg(jsonb_set(e.c,'{detail}',to_jsonb(comp.d)) order by e.i) c from public.rubrics r cross join lateral jsonb_array_elements(r.criteria) with ordinality e(c,i) join comp on comp.i=e.i where r.key='competition' group by r.key)
update public.rubrics r set criteria=c.c from c where c.key=r.key returning r.key;

with t(key,tip) as (values
('class_01','Founder''s view: you are not marrying this idea, you are choosing what to learn about first. Teacher''s view: show how you chose, not only what you chose.'),
('class_02','Founder''s view: if the customer would not recognize their own problem in your words, rewrite it.'),
('class_03','Founder''s view: a small market you can reach beats a huge one you cannot. Teacher''s view: "I estimated this because..." is honest and earns credit.'),
('class_04','Founder''s view: your toughest competitor is usually the customer doing nothing.'),
('class_05','Founder''s view: the cost you forget is the one that hurts. Teacher''s view: show the formula so a mistake can be found and fixed.'),
('class_06','Founder''s view: a plan that needs you to work 90 hours a week is not a plan yet.'),
('class_07','Founder''s view: growth costs money before it makes money. An honest loss teaches more than a pretty guess.'),
('class_08','Teacher''s view: the feedback you give counts too. Make it something the presenter can act on.'),
('class_09','Founder''s view: you cannot fix everything. Choosing is the skill.'),
('class_10','Founder''s view: changing your number because you learned something is progress, not failure.'),
('class_14','Founder''s view: people hire proof. Teacher''s view: keep private contact details off the page.'),
('class_16','Founder''s view: agree on how to disagree while everyone still likes each other.'),
('class_17','Teacher''s view: get approval before contacting anyone or taking money. Founder''s view: decide what counts as a miss before you look.'),
('class_18','Founder''s view: if it did not change or confirm a decision, it was a craft project, not a test.'),
('class_19','Founder''s view: "social media" is not a channel plan until it has a number.'),
('class_20','Founder''s view: a sale you cannot deliver is a complaint waiting to happen.'),
('class_21','Founder''s view: put your own pay in the plan. Free founders hide broken models.'),
('class_22','Teacher''s view: this is a class plan, not legal advice. Cite official sources and say what you have not confirmed.'),
('class_23','Founder''s view: trust the number you measured over the one you hoped for.'),
('class_27','Founder''s view: hire for the gap that is costing you, not for a friend.'),
('class_28','Teacher''s view: every person gets a real role with a date on it.'),
('class_29','Founder''s view: new teammates own something on day one, or they never will.'),
('class_30','Founder''s view: if your deck, plan and spreadsheet disagree, a judge will find it.'),
('class_31','Founder''s view: saying what your test cannot show makes people trust the rest.'),
('class_32','Founder''s view: a step with two owners has none.'),
('class_33','Teacher''s view: have someone else redo one result by hand.'),
('class_34','Founder''s view: ask for what gets you to the next proof, not for everything.'),
('class_35','Founder''s view: rank risks by what could end the business, not by what is easy to fix.'),
('class_36','Teacher''s view: a rough complete draft beats a polished half.'),
('class_37','Founder''s view: if a slide needs you to read it aloud, cut words.'),
('class_38','Founder''s view: the question that stung in rehearsal is the one to prepare.'),
('class_41','Founder''s view: you may disagree with a judge. Show your reason.'),
('class_42','Teacher''s view: a moment you can describe beats a trait you claim.'),
('founder_plan','From both of us: we reward honest reasoning over impressive numbers. A plan that shows where it might fail is a strong plan.'),
('prelim_pitch','From both of us: this round is practice. The points are for what you do with what you hear.'),
('comp1_pitch','Founder''s view: judges bet on people who know their weak spots.'),
('comp2_pitch','Teacher''s view: part of this score is yours alone, so learn the whole company.'),
('company_dossier','From both of us: what you learned and changed matters more than whether your first guess was right.'),
('final_proposal','From both of us: write it as one argument, and make every number match your model.'),
('final_pitch','Founder''s view: end with a clear ask. Teacher''s view: rehearse the handoffs on their own.'),
('hiring','Teacher''s view: an offer is not a grade. Founder''s view: how you treat people here is your reputation.'),
('contribution2','Teacher''s view: log weekly. A record rebuilt the night before is thin.'),
('contribution3','Teacher''s view: log weekly. Founder''s view: a miss you owned and fixed reads well.'),
('portfolio','From both of us: show how your judgment changed. Include something that did not work.'),
('competition','Founder''s view: popularity does not count here; evidence does.')
)
update public.rubrics r set note = r.note || ' ' || t.tip from t where t.key=r.key returning r.key;

with t(key,why,cls,hand,tip) as (values
('class_01',$q$Founders rarely get the first idea right. They get good at comparing ideas quickly and learning about one.$q$,$q$Kick off the accelerator. Meet the three growth targets and how competitions and hiring work, then brainstorm, compare and choose your venture.$q$,$q$- Three ideas, each as "I help *who* do *what*," scored on the same questions
- A one-page concept for the one you picked
- One paragraph on why, naming something you can test$q$,$q$**Founder's tip:** start from a problem you have watched happen. You already know who to ask.$q$),
('class_02',$q$Most failed startups built a good answer to a problem nobody cared much about. Get the problem right first.$q$,$q$Tell a problem apart from a solution. Name your target customer, show the problem is real, write your value proposition and list what you are assuming.$q$,$q$- Customer: who, in what situation
- Problem: what goes wrong and what it costs them (no mention of your product)
- Value proposition: the result you give them and why it beats what they do now
- Your assumptions, riskiest first$q$,$q$**Teacher's tip:** read your problem sentence aloud. If your product's name is in it, rewrite it.$q$),
('class_03',$q$Investors stop listening at "if we get just 1% of the market." They lean in when you can count the people you can actually reach.$q$,$q$Size the market you can actually reach. Research customers, what they would pay, trends and demand, and plan how to talk to them ethically.$q$,$q$- A step-by-step estimate from everyone nearby down to likely buyers
- Each number marked sourced or assumed
- A research plan: whom, how many, what you will ask, and how you protect privacy$q$,$q$**Founder's tip:** ask about the last time the problem happened, not whether they would buy.$q$),
('class_04',$q$Your customer already handles this problem somehow. You have to be better than that, including "I just live with it."$q$,$q$Compare direct and indirect alternatives to your idea. Map what makes you different, your business model, your channels and your customer's journey.$q$,$q$- A matrix with direct rivals, other fixes and doing nothing
- Your business model: who pays, what they get, price, how they find you, what you need
- The customer journey, marking where people might drop out$q$,$q$**Founder's tip:** write one line on when a customer *should* pick someone else. It makes the rest believable.$q$),
('class_05',$q$If you do not know what one sale leaves you, you cannot tell whether selling more helps or hurts.$q$,$q$Estimate your startup money, fixed and variable costs, unit economics, price and break-even. Build the first version of your model.$q$,$q$- Costs sorted into startup, fixed and variable
- Price minus variable cost, and why that price
- Break-even, with the formula shown$q$,$q$**Teacher's tip:** contribution = price − variable cost. Break-even = fixed costs ÷ contribution, rounded up.$q$),
('class_06',$q$This is the gut check: can one person earn a real living from this, and what would the week look like?$q$,$q$Work backwards from $50K in annual profit: how much would you need to sell? Test your workload, cash needs and pay.$q$,$q$- Sales needed = ($50,000 + yearly fixed costs) ÷ contribution per sale
- Hours a week in your busiest month
- A case with fewer sales, and what you would do$q$,$q$**Founder's tip:** add travel, messaging and bookkeeping time. They are real hours.$q$),
('class_07',$q$A million dollars in sales is a different company, not the same one with a bigger number. This shows what that company needs.$q$,$q$Model $1M in annual sales as price times volume. Work out staff, capacity, marketing costs and profit, then test a bad year.$q$,$q$- Average sale × number of sales = $1,000,000
- Workers, managers, equipment and marketing to deliver it
- Profit or loss, then a bad-year version$q$,$q$**Founder's tip:** a loss is a finding, not a failure. Say what would have to change.$q$),
('class_08',$q$Your first pitch is a test of your thinking. The goal today is to find the holes while they are cheap to fix.$q$,$q$Preliminary pitches, first group. Give classmates feedback backed by evidence. If you are not pitching today, test your own assumptions.$q$,$q$- Your draft pitch: problem, solution, money
- The specific comments you received
- The feedback you gave: a strength, a gap and a test to try$q$,$q$**Teacher's tip:** comment on the business, never the person.$q$),
('class_09',$q$Good founders listen to everyone and then choose. Changing everything is as risky as changing nothing.$q$,$q$Preliminary pitches, second group. Compare the feedback you got and pick the changes that will matter most.$q$,$q$- Your draft pitch
- Comments grouped by theme
- Your top changes in order, with a reason for each (and for what stays)$q$,$q$**Founder's tip:** fix what affects whether the business works before what affects how slides look.$q$),
('class_10',$q$Showing how your thinking changed is more convincing than pretending you were right all along.$q$,$q$Flexible revision time (late opening). Meet one on one, fix weak spots in your evidence and model, and improve your visuals.$q$,$q$- Before and after for your model or one claim
- What made you change it
- What is still unproven and your next step$q$,$q$**Teacher's tip:** bring your weakest number to your one-on-one.$q$),
('class_14',$q$Your venture becomes a company only if people want to work in it. Candidates and founders both have to show proof, not adjectives.$q$,$q$Careers workshop. Candidates: build a one-page resume, name your strengths and look at the companies. Founders: define the work you need and write a job description and interview questions. Everyone prepares to interview.$q$,$q$- Candidates: a one-page resume and two work stories
- Founders: a job description and interview questions
- Everyone: how your skills fit and one thing you want to improve$q$,$q$**Founder's tip:** "Interviewed 12 parents and changed our price" beats "hard worker."$q$),
('class_16',$q$Teams rarely fail from lack of talent. They fail from unclear ownership and problems nobody raised.$q$,$q$Company kickoff. Share your earlier evidence and feedback, divide up responsibilities, weigh competing assumptions and agree how you will work and by when.$q$,$q$- Team charter: owners, meeting times, how you decide, what happens after a missed task
- Your assumptions ranked, using evidence you already have$q$,$q$**Teacher's tip:** one name per job. "All of us" means no one.$q$),
('class_17',$q$Before you build more, try to prove yourself wrong as cheaply as you can.$q$,$q$Customer discovery. Pick your riskiest assumption, design an interview, survey, observation or experiment to test it, and decide what success looks like.$q$,$q$- The one assumption that would sink you
- Your test and how you will run it safely
- The success line (number and date), and what you will do if you miss$q$,$q$**Teacher's tip:** get approval before contacting people or taking money.$q$),
('class_18',$q$A rough thing people can react to teaches you more than a perfect idea they have to imagine.$q$,$q$Build the smallest useful prototype, mockup, demo or service walkthrough. Use the feedback to change an important decision.$q$,$q$- Your test piece (photo, link or description)
- What happened, with numbers
- The decision it changed or confirmed$q$,$q$**Founder's tip:** if you are a little embarrassed by how simple it is, you built the right amount.$q$),
('class_19',$q$Customers do not appear because the product is good. You need a path to them that you can count.$q$,$q$Map how customers will find you: who you can reach, which channel to test, how many buy and come back, what it costs and your sales targets.$q$,$q$- Who you can reach and the one channel you will test
- A funnel: reached, interested, bought, came back
- Cost to win a customer and a sales target$q$,$q$**Founder's tip:** work backward. How many people must you reach to hit your sales goal?$q$),
('class_20',$q$A forecast you cannot deliver is fiction. Find the step that limits you before a customer does.$q$,$q$Map how you will deliver: operations, suppliers, bottlenecks and capacity. Check your sales forecast against what you can really produce.$q$,$q$- Every step from order to payment, who does it and how long
- Your bottleneck and capacity
- Forecast versus capacity, and what you changed$q$,$q$**Teacher's tip:** time one real run if you can. Otherwise label your time a guess.$q$),
('class_21',$q$People are usually the biggest cost. Planning them shows whether growth actually pays.$q$,$q$Plan your staffing: who does what, schedules, the full cost of payroll and capacity. Decide when to hire and what the founder hands off.$q$,$q$- Roles, duties and schedule
- Cost per person including taxes and benefits
- What triggers a hire and what the founder hands off first$q$,$q$**Founder's tip:** hand off what you can write as a checklist.$q$),
('class_22',$q$One uncovered risk or one empty bank month can end a good business.$q$,$q$Look into funding, cash needs, business structure, liability, ethics and the rules for your industry.$q$,$q$- Cash needed, when, and where it comes from
- Structure, liability, rules and ethics for your industry
- A clear list of what you have not confirmed$q$,$q$**Teacher's tip:** use official sources and open every link yourself.$q$),
('class_23',$q$A model that never changes is a wish. Yours should now reflect what you have actually seen.$q$,$q$Update your projections with new evidence. Compare the $50K and $1M cases, including a bad year, and check your assumptions and math.$q$,$q$- Your updated workbook, with what changed and why
- $50K and $1M side by side, with a downside
- Assumptions listed$q$,$q$**Founder's tip:** when a measured number and a hoped-for number disagree, use the measured one.$q$),
('class_27',$q$You now have real work to show. Hiring round two should be built on what people have actually done.$q$,$q$Get ready to hire again. Finalist companies: review your gaps, staff and goals. Candidates: add your real project work to your resume. Everyone prepares interviews backed by evidence.$q$,$q$- Candidates: an updated resume with results from your project
- Companies: your gaps, a staffing plan and job posting
- Everyone: interview examples or questions that ask for proof$q$,$q$**Founder's tip:** name the gap first, then the job that fills it.$q$),
('class_28',$q$New team, same clock. Clear commitments on day one protect your final pitch.$q$,$q$Hiring Event II. Explore openings, interview, share private preferences and settle into your teacher-approved team.$q$,$q$- Team chart with every person and area
- One dated commitment per person
- A backup for each important job$q$,$q$**Teacher's tip:** rankings stay private. Treat everyone as someone you might work with.$q$),
('class_29',$q$This is your chance to restart smart, with judge feedback and new strengths.$q$,$q$Reset your company plan. Welcome new teammates, act on the judges' feedback, set goals and milestones and divide the work.$q$,$q$- Updated charter and one owner per area
- Judge feedback turned into actions
- Dated, measurable goals$q$,$q$**Founder's tip:** share your files with new teammates today, not next week.$q$),
('class_30',$q$Plans drift. A panel notices when your pitch says one thing and your spreadsheet says another.$q$,$q$Revisit your product, value proposition, business model and edge. Fix anything that does not match between your plan and your model.$q$,$q$- Product, customer, value and revenue, briefly
- Why customers would choose you
- Mismatches you found and fixed$q$,$q$**Teacher's tip:** check price, customer and sales channel first. They drift most.$q$),
('class_31',$q$The final panel will ask "how do you know?" Today you earn better answers.$q$,$q$Strengthen your proof. Do more market validation, improve your prototype or service test, and record both the results and their limits.$q$,$q$- New tests aimed at what is still unproven
- Numbers and feedback
- What the evidence cannot show$q$,$q$**Founder's tip:** one repeat customer says more than ten compliments.$q$),
('class_32',$q$A roadmap turns "we will grow" into work a real person does on a real date.$q$,$q$Build your roadmap: resources, process, hires, how you win customers, timing, dependencies and launch milestones.$q$,$q$- Each step with one owner and a date
- What depends on what
- Resources, hires and customer milestones$q$,$q$**Teacher's tip:** if two steps cannot happen at once, do not schedule them at once.$q$),
('class_33',$q$One broken formula can undo a great pitch. Find it before a judge does.$q$,$q$Audit your numbers: revenue, expenses, unit economics, break-even, capacity and base and bad-year cases. Update your cash needs.$q$,$q$- What you checked and what you fixed
- Base and bad-year results
- Updated cash need$q$,$q$**Founder's tip:** trade workbooks and try to break each other's.$q$),
('class_34',$q$"We need money" is not an ask. A good ask says how much, for what, and what it will prove.$q$,$q$Compare ways to fund your company, what you need, how you would use it and your milestones. Decide on a specific, reasonable ask or next step.$q$,$q$- Funding options and what each costs you
- Itemized use of funds that adds up
- Your ask and the milestone it buys$q$,$q$**Founder's tip:** self-funding or "test first" can be the smartest answer.$q$),
('class_35',$q$Naming your risks calmly is what separates a founder from a fan of their own idea.$q$,$q$Stress-test your company: bottlenecks, competitors, ethics, legal requirements and money risks. Plan how to handle each.$q$,$q$- Risks rated by how likely and how bad
- The ones that matter most, and why
- An action and a watcher for each major risk$q$,$q$**Teacher's tip:** include at least one ethical risk, not only money ones.$q$),
('class_36',$q$A complete rough draft shows you the gaps while there is still time.$q$,$q$Assemble your final business plan. Cross-check forecasts, market proof, growth assumptions and sources.$q$,$q$- A draft with every main section
- A cross-check of claims against your model
- Sources or "assumption" labels$q$,$q$**Teacher's tip:** write the half-page summary last.$q$),
('class_37',$q$The deck supports you; it does not replace you. Each slide should earn its place.$q$,$q$Build your pitch deck: problem, evidence, solution, economics, growth, team, risk and a clear next step.$q$,$q$- A draft deck in that order, one point per slide
- A clear ask or next step at the end$q$,$q$**Founder's tip:** make the number that matters the biggest thing on its slide.$q$),
('class_38',$q$Rehearsal is where you want the hard question to surprise you, not on May 12.$q$,$q$Mock industry panel. Rehearse on the clock, take hard questions, get scored on the final rubric and decide what to change.$q$,$q$- The hard questions and scores
- A few changes, each with an owner
- What worked, what did not, and your time$q$,$q$**Teacher's tip:** assign one teammate to take notes while others present and answer.$q$),
('class_41',$q$What you do after feedback says more about you as a founder than the pitch did.$q$,$q$Go over the panel's feedback, compare what changed across rounds and choose your next test or action. Backup event date if needed.$q$,$q$- Your response to the panel's main points
- What changed across rounds and why
- One next test with a success line$q$,$q$**Founder's tip:** thank people, then decide for yourself.$q$),
('class_42',$q$The portfolio is your proof of how you think. It can follow you into applications and interviews.$q$,$q$Portfolio workshop. Organize the evidence from your work as a founder and in your company.$q$,$q$- Draft portfolio with evidence from both phases
- A short note on why each item is there
- A first try at your reflection$q$,$q$**Teacher's tip:** remove private contact details and other people's information.$q$)
)
update public.deliverables d set instructions = format(E'## Why this matters\n\n%s\n\n## What we do in class\n\n%s\n\n## What to hand in\n\n%s\n\n> %s\n\nWrite it in the notes box or add a link to your work.\n\nThis class hand-in is worth 10 points.', t.why, t.cls, t.hand, t.tip) from t where t.key=d.key returning d.key;

with t(key,body) as (values
('founder_plan',$q$## Why this matters

This is your case that an idea deserves a team. You are answering one question: **could this startup serve customers profitably and grow beyond you?** "Not yet, and here is what would have to be true" is a respectable answer if you show why.

## What to hand in

1. A written plan
2. A financial workbook, or clearly labeled calculation tables
3. Your pitch deck

Clarity matters more than page count. Use headings and purposeful graphics, and include source links and assumptions.

## What the plan covers

- **Opportunity:** problem evidence, target customer, value proposition, differentiation
- **Market:** customer research, competitors and substitutes, demand assumptions and how you will test them
- **Business model:** product or service, price, delivery, customer acquisition, resources
- **Startup viability:** startup costs, funding need, unit economics, recurring costs, break-even
- **Growth model:** separate annual forecasts for $50,000 profit and $1 million revenue, with capacity, staffing, margins and a downside case
- **Risk and responsible action:** biggest assumptions, ethics or constraints, next validation steps, credible sources

## How to get there

You have been building this since Class 1. Gather your class hand-ins, update anything your feedback changed, then make the numbers agree across plan, workbook and deck.

> **From a founder:** lead with what you know, then say what you are still guessing.
>
> **From your teacher:** check each part against the Rubric tab before you submit.$q$),
('prelim_revision',$q$## Why this matters

This is your lowest-risk chance to hear what does not hold up. The skill being practiced is deciding what to do with feedback.

## What happens

Pitch for four minutes, then take two minutes of feedback (Jan 27 or Feb 1).

## What to hand in

A short revision record with the concrete changes you made, or why you decided not to change something. A summary of praise does not count.

| Feedback | Decision (change, keep or test first) | What changed | Why |
|---|---|---|---|

> **From a founder:** "Keep as is" is fine when you can say why.
>
> **From your teacher:** at least one decision should point to a number or a piece of evidence.$q$),
('comp1_pitch',$q$## Why this matters

Judges are not looking for the flashiest idea. They want someone who knows their customer, their numbers and their weak spots.

## Format

- Six minutes to pitch, two minutes of Q&A
- You present Feb 9 or Feb 11
- Your deck is **locked on Feb 5** so both groups are comparable. Only approved logistical edits after that.

## A structure that works

Customer and problem → evidence → solution → why you over what they do now → unit economics → both growth targets → biggest risk and next test

> **From a founder:** answer Q&A in one sentence, give one piece of evidence, then stop.
>
> **From your teacher:** practice aloud, on a timer, at least three times.$q$),
('hiring1',$q$## Why this matters

Founders are choosing who to trust with their company. Candidates are choosing where to spend their semester. Both deserve real information.

## What to prepare

**Candidates:** a one-page resume with real skills and achievements (no private contact details), plus two examples of past work told as situation, action, result.

**Founders:** a short company profile and job description with responsibilities, essential skills, expected work and interview criteria.

**Everyone:** prepare interview answers and questions, and finish with a role-fit reflection.

> **From a founder:** hire for the work you actually need in the first two weeks.
>
> **From your teacher:** an offer is not a grade. No real employment or pay is promised.$q$),
('company_dossier',$q$## Why this matters

A founder has an idea. A company can deliver it again and again. This dossier shows you are becoming the second, and that evidence changed your plan.

## What to hand in

An updated business plan, evidence log, financial workbook and competition deck, with **at least one documented market-validation activity** and **one prototype, service workflow or feasibility test**.

## What it covers

- What changed since Competition I, and the evidence that justified it
- Customer evidence, target market, solution, prototype or test, feedback and revisions
- Sales channels, acquisition assumptions, repeat use and a plausible sales forecast
- Workflow, capacity, suppliers, staffing and costs at both growth thresholds
- Break-even and profit projections, base and downside cases, funding and cash needs
- Biggest risks, regulatory research, ethics, and each person's contribution

## How to get there

Split the work by owner, then meet to make every number match. Have one teammate try to break the model.

> **From a founder:** a test that missed, honestly explained, is worth more than a claim nobody checked.
>
> **From your teacher:** say who did what. It matters for your individual record.$q$),
('comp2_pitch',$q$## Why this matters

This time the question is bigger: can your company deliver its value consistently, with people, processes and a defensible path to growth?

## Format

- Ten minutes to pitch, six minutes of Q&A
- You present Mar 23 or Mar 25
- Every team member contributes to delivery or Q&A

> **From a founder:** show what you tested and what surprised you early. It earns trust for everything after.
>
> **From your teacher:** rehearse the handoffs, and quiz each other on parts you did not write.$q$),
('contrib2',$q$## Why this matters

Team grades cannot show what you did. This record can, and it is the raw material for your next resume.

## What to hand in

Document the work you owned, how you followed through with your team, and the reasoning behind your own decisions.

| Date | What I did | Proof | Decision I made and why |
|---|---|---|---|

> **From a founder:** "I was late, I told my partner, I finished it Friday" is a strong line.
>
> **From your teacher:** say "I" for your work and "we" only for shared work.$q$),
('hiring2',$q$## Why this matters

You have results now. This round is about matching real gaps with real experience.

## What to prepare

**Candidates:** update your resume with real project accomplishments.

**Finalist companies:** post your staffing plan and roles.

**Everyone:** finish with a reflection on professional growth and role fit.

> **From a founder:** say what you learned the hard way. It tells people how you will work.
>
> **From your teacher:** be honest about what you still need to practice.$q$),
('final_proposal',$q$## Why this matters

This is the document you would hand someone who might back you. It should read as **one argument**: customer, problem, solution, proof, numbers, ask.

## What to hand in

One coherent proposal, an editable financial model, a final pitch deck and supporting evidence. Real sales, outside funding and legal formation are not required.

## What it covers

- Executive summary, customer opportunity, demand evidence, competitors, value proposition
- Refined offer, validation results, iteration, and a demonstration or proof of concept
- Business model, price, sales process, acquisition, market size, growth assumptions
- Implementation roadmap: people, resources, timeline, responsibilities, quality, capacity
- Financial projections: startup and recurring costs, the $50,000 profit and $1 million revenue scenarios, break-even, cash, payroll, base and downside cases
- Funding or self-funded path, use of funds and milestones
- Risks, ethics and regulation, sources, remaining unknowns
- Team contribution record, clear charts, and a specific ask or next step

## Before you submit

Trade with another reader. Ask them to find one claim with no support and one number that does not match.

> **From a founder:** start with a half-page summary a busy person could act on.
>
> **From your teacher:** work from the Rubric tab section by section.$q$),
('final_pitch',$q$## Why this matters

Industry professionals will hear you out. Your job is to show that this opportunity merits serious attention, and that you know what you do not know.

## Format

- Twelve minutes to pitch, six minutes of Q&A, in front of industry professionals
- Proposed date May 12 (backup May 14)

## Prepare

- Deck order: problem, evidence, solution, economics, growth, team, risk, next step
- Aim to finish at 11:30
- Agree who takes questions on money, operations, customers and risk
- Save a PDF backup of your deck

> **From a founder:** "I have not tested that. Here is how I would" is a great answer.
>
> **From your teacher:** do not talk over a teammate. Add to their answer after they finish.$q$),
('contrib3',$q$## Why this matters

This closes your record for the final phase. It shows what you owned and how you handled feedback.

## What to hand in

Evidence of your own work and ownership, collaboration and follow-through, and how you responded to feedback.

> **From a founder:** pick one piece of feedback that stung and show what you did with it.
>
> **From your teacher:** link or attach proof for each item.$q$),
('portfolio',$q$## Why this matters

The portfolio shows how your judgment changed this semester. It is not a scrapbook. It is something you can talk through in a college or job interview.

## What to include

- Your original founder concept and what you learned from research, modeling and Competition I
- Professional growth: resume or hiring materials, roles, contributions, decisions, collaboration, and at least one feedback-driven revision
- How the business changed, including one financial tradeoff, one risk and one open question
- What you would do differently, and an evidence-based next step for a future venture

## How to write it

For each item: what it shows, what you decided, what you would do differently.

> **From a founder:** the thing that did not work is often your best story.
>
> **From your teacher:** prove two or three traits with real moments instead of listing all of them.$q$)
)
update public.deliverables d set instructions=t.body from t where t.key=d.key returning d.key;

with t(k,teach,found,turn) as (values
('class_01',$q$The same questions are asked of all three ideas, so the choice can be followed.$q$,$q$"I know families to ask" is the best line here. Access to customers beats a clever idea. A score out of 5 in each column would make the comparison sharper.$q$,$q$Which of your ideas could you test in the next two weeks?$q$),
('class_02',$q$The problem sentence never mentions the service.$q$,$q$The assumptions are good, but star the riskiest. I would bet on number 2, paying $75.$q$,$q$Which of your assumptions would sink you if it were wrong?$q$),
('class_03',$q$Every number carries a label, and the plan covers privacy.$q$,$q$40% and 25% are guesses doing a lot of work. The interviews should try to break them. The plan should also list the exact questions.$q$,$q$Which of your percentages would you least like to defend?$q$),
('class_04',$q$Doing nothing is in the matrix.$q$,$q$Curbside wins every column, which makes me suspicious. Add one where the shop wins, such as big repairs. The model also needs a line on what it takes to deliver.$q$,$q$When should your customer choose someone else?$q$),
('class_05',$q$Costs are sorted and the break-even math is shown.$q$,$q$List what makes up the $100 a month. And breaking even pays you nothing, so do not celebrate yet.$q$,$q$What cost have you not written down?$q$),
('class_06',$q$It works backward from the target and shows a bad case.$q$,$q$"Close to my limit" is the most valuable sentence here. A strong version adds what they would do in the 735-job year.$q$,$q$What does your busiest week look like, hour by hour?$q$),
('class_07',$q$Both cases are shown, including the loss, with a conclusion in words.$q$,$q$The whole company turns on jobs per day. Name your version of that number. The full cost lines are in the venture plan example.$q$,$q$What one number turns your profit into a loss?$q$),
('class_08',$q$The feedback given is specific and tells the classmate what to add.$q$,$q$Write down the hard questions word for word. You will hear them again.$q$,$q$What question did you hope nobody would ask?$q$),
('class_09',$q$Comments are weighed, and one is turned down with a reason.$q$,$q$Counting how many people said it helps, but one sharp comment can outweigh four easy ones.$q$,$q$What are you choosing not to change, and why?$q$),
('class_10',$q$Before and after sit side by side.$q$,$q$Admitting the $100 sale is untested is exactly right.$q$,$q$What did you believe last week that you no longer do?$q$),
('class_14',$q$The job lists real duties and the questions ask for real examples.$q$,$q$Add what a strong answer sounds like before you meet anyone. A candidate version would show a resume and two stories; see the Hiring Event I example.$q$,$q$What proof would convince you about a teammate?$q$),
('class_16',$q$Each area has a named owner, and the disagreement is recorded with how it was settled.$q$,$q$Add one line on how you will break a tie next time.$q$,$q$What would your team fight about, and what is the rule for it?$q$),
('class_17',$q$The success line and the fallback are written before the test.$q$,$q$One change at a time: fix reach first, then price. That way you know what worked.$q$,$q$What number would make you admit you were wrong?$q$),
('class_18',$q$The miss is reported plainly and leads to a decision.$q$,$q$3 against a line of 5 is not a disaster. It is information you got for the price of 40 flyers.$q$,$q$What did your test change?$q$),
('class_19',$q$The funnel has counts and the repeat rate is labeled an assumption.$q$,$q$A stronger version adds cost to win a customer. What did those 40 flyers cost in money and hours?$q$,$q$How many people must you reach to hit your target?$q$),
('class_20',$q$A timed limit is compared with the forecast, and the forecast is changed.$q$,$q$This is the moment that matters: they cut their own number.$q$,$q$Where does your process jam first?$q$),
('class_21',$q$Loaded cost is labeled as an assumption.$q$,$q$Add the trigger for the first mechanic hire, not only booking help. The founder's $60,000 belongs in the plan, and it is there.$q$,$q$What will force your first hire?$q$),
('class_22',$q$What is not yet confirmed is said outright.$q$,$q$Add when cash is lowest and a link for each rule once you find it.$q$,$q$Which of your legal questions have you not answered?$q$),
('class_23',$q$Before and now make the change easy to see, and the capacity is checked.$q$,$q$Profit fell from $61,000 to $8,000 because they used a measured number. Judges respect that.$q$,$q$Which of your numbers is now measured rather than hoped?$q$),
('class_27',$q$Open roles ask for proof, not traits.$q$,$q$Say which goal each open role unblocks.$q$,$q$What is not getting done on your team?$q$),
('class_28',$q$Every person has a role and a commitment.$q$,$q$"Weekly plan" and "Time every job" need dates and a backup to be Strong.$q$,$q$If one teammate is out, who covers?$q$),
('class_29',$q$Milestones have dates and owners, and judge feedback leads to an action.$q$,$q$Good: the answer to "one Saturday is not proof" is more Saturdays, not a better slide.$q$,$q$Which judge comment are you acting on?$q$),
('class_30',$q$It names a mismatch and shows the fix.$q$,$q$The edge is "several bikes at one stop." Say what that does to your cost per job.$q$,$q$Where do your plan and spreadsheet disagree?$q$),
('class_31',$q$Results come with their limits.$q$,$q$Going from 1 test day to 4 is what makes 6.5 believable.$q$,$q$What can your evidence not show?$q$),
('class_32',$q$Each step has one owner and its dependency.$q$,$q$Add what would make you delay the second mechanic.$q$,$q$What has to happen before your next step can start?$q$),
('class_33',$q$Results are recalculated and the fix is recorded.$q$,$q$One old $75 hiding in a sheet is how good pitches die.$q$,$q$Who has redone your math?$q$),
('class_34',$q$Uses add up to the ask and there is a milestone.$q$,$q$Preferring no debt is a reason. Also say what you would do with only half.$q$,$q$What does your ask prove, and by when?$q$),
('class_35',$q$Risks are rated and each has an action.$q$,$q$The rare, severe one is handled by refusing the job. Sometimes that is the best plan. Add who watches each risk.$q$,$q$What could end your business in one day?$q$),
('class_36',$q$Claims are checked against the model and the gap is named.$q$,$q$"4,000 households" still needs a source. Get it before a panelist asks.$q$,$q$Which claim would you struggle to source?$q$),
('class_37',$q$One point per slide, in order, ending on an ask.$q$,$q$Slide 4 is strong: three numbers anyone can check.$q$,$q$Which slide could you cut?$q$),
('class_38',$q$Each comment leads to a change, including the timing.$q$,$q$Add an owner to each change.$q$,$q$What will you practice before the real panel?$q$),
('class_41',$q$It shows change across rounds and sets a success line.$q$,$q$7 to 6 to 6.5 is the story of a founder learning.$q$,$q$What is your next test?$q$),
('class_42',$q$The reflection uses a real moment.$q$,$q$This is the paragraph I would want to hear in an interview.$q$,$q$When did the evidence change your mind?$q$),
('founder_plan',$q$Every part of the plan list is answered, numbers are labeled, and the downside is shown.$q$,$q$The best thing here is that it admits the big company may lose money. It could be stronger with a source for the household count.$q$,$q$Where does your own plan say "this might not work," and what will you do about it?$q$),
('prelim_revision',$q$Each comment gets a decision and a reason, including "keep as is."$q$,$q$"Test first" on price is the grown-up move. Do not change a price because one person said so.$q$,$q$Which feedback will you test before believing?$q$),
('comp1_pitch',$q$It is timed to the second and each answer is short with evidence.$q$,$q$"Nobody has paid me yet" wins trust. Do not dress up a zero.$q$,$q$What is your most honest one-sentence answer?$q$),
('hiring1',$q$Skills come with proof, and no private contact details appear.$q$,$q$A story about an idea that lost money is a strength. It shows judgment.$q$,$q$Which of your failures shows how you think?$q$),
('company_dossier',$q$The "believed, found, changed" table answers the first bullet of the assignment directly, and limits are stated.$q$,$q$An $8,000 profit on $1 million is a warning, and they let it show. I would next ask about price and repeat business.$q$,$q$Fill in one row: we believed, we found, we changed.$q$),
('comp2_pitch',$q$Both people speak, handoffs follow a logic, and it ends on time.$q$,$q$Leading with the missed flyer test is brave and smart.$q$,$q$Which part could you present if your teammate were absent?$q$),
('contrib2',$q$Each item has proof, and a late task is owned and fixed.$q$,$q$Arguing for the worse-looking number is the kind of teammate I would hire.$q$,$q$What proof could you attach today?$q$),
('hiring2',$q$The resume shows results with numbers from real project work.$q$,$q$Zero replies, then six: that shows someone who adjusts. The staffing table would be stronger with a date for each hire.$q$,$q$What result can you now put on your resume?$q$),
('final_proposal',$q$The summary states customer, solution, proof and ask, and limits appear beside the results.$q$,$q$Jobs per day drives everything, and they say so. I would still ask what happens in winter.$q$,$q$Can your summary stand alone for a busy reader?$q$),
('final_pitch',$q$Every speaker has a real part and questions are assigned by topic.$q$,$q$Agreeing the business may be better small is confidence, not surrender.$q$,$q$What tough opinion could you agree with, and still hold your ask?$q$),
('contrib3',$q$Proof is listed, and feedback leads to a change and a follow-up.$q$,$q$They went and asked two managers. That is what separates a founder.$q$,$q$Who could you ask to check your fix?$q$),
('portfolio',$q$It separates the founder's own work and includes what changed their mind.$q$,$q$"I wanted the big company. The evidence favored the small one." That sentence shows real judgment.$q$,$q$What is your version of that sentence?$q$)
)
update public.resources r set body = replace(r.body, $q$**Keep:** the photo-free walkthrough of a lot day.$q$, $q$**Keep:** the step-by-step walkthrough of a lot day.$q$) || format(E'\n\n## Notes in the margin\n\n**From your teacher:** %s\n\n**From a founder:** %s\n\n**Your turn:** %s', t.teach, t.found, t.turn) from t where r.key='example_'||t.k and r.body not like '%Notes in the margin%' returning r.key;

with t(k,found,teach) as (values
('guide_choosing_idea',$q$The idea will change. Pick the customer you can get to, because they will tell you how.$q$,$q$A simple idea you test well earns more than a grand one you can only describe.$q$),
('guide_problem_customer',$q$If you can describe their bad day better than they can, they will listen to your fix.$q$,$q$Write it, then give it to a classmate. If they ask "who?", keep going.$q$),
('guide_market_size',$q$Start with the first 20 customers. Name where you would find them.$q$,$q$An estimate is welcome when you show how you got it.$q$),
('guide_interviews',$q$The most useful thing you can hear is something that disappoints you.$q$,$q$Practice your questions on a partner first, and get approval before talking to anyone outside class.$q$),
('guide_competitors_model',$q$Respect the alternative. Your customer chose it for a reason; find out what it is.$q$,$q$Show where you lose. It is evidence that you looked.$q$),
('guide_break_even',$q$Price is a test, not a verdict. Try it on real people early.$q$,$q$Write each formula next to your numbers so you can find your own mistakes.$q$),
('guide_profit_revenue',$q$Do not be afraid of an ugly growth case. Finding it on paper is the cheapest way to find it.$q$,$q$Label each forecast and keep the two on separate tables.$q$),
('guide_pitching',$q$Judges remember one story and one number. Choose both on purpose.$q$,$q$Nerves are normal. A timed rehearsal is the best cure.$q$),
('guide_feedback',$q$Say thank you, write it down, decide later.$q$,$q$Good feedback is a gift with a specific in it. Give the kind you want to get.$q$),
('guide_evidence_sources',$q$"I don't know yet" costs little. Being caught inventing costs your reputation.$q$,$q$If you cannot open the link, do not cite it.$q$),
('guide_resume_stories',$q$Tell me about the time it went wrong and what you did next.$q$,$q$Ask someone to read your page for 20 seconds and tell you what they remember.$q$),
('guide_hiring_interviews',$q$Hire for how someone follows through, not how well they talk.$q$,$q$Same questions, same scorecard, for everyone. That is what fair looks like.$q$),
('guide_team_charter',$q$Raise a problem the first time it happens, while it is still small.$q$,$q$Five minutes a week on your log saves an hour of guessing later.$q$),
('guide_validation',$q$Ask what result would make you change your mind. Then go look for it.$q$,$q$A failed test, fully recorded, can earn full credit.$q$),
('guide_sales_funnel',$q$Do the first ten sales by hand. You will learn where people hesitate.$q$,$q$Show the division, not only the percentage.$q$),
('guide_capacity',$q$Run the job yourself once with a stopwatch.$q$,$q$State your time per unit and where it came from.$q$),
('guide_staffing',$q$The second hire teaches you whether you have a process or only a habit.$q$,$q$Label payroll multipliers as assumptions.$q$),
('guide_funding_risk',$q$Know the month you run lowest before anyone offers you money.$q$,$q$This is learning, not legal advice. Cite official sources.$q$),
('guide_model_audit',$q$Let a teammate break it. Better them than a panel.$q$,$q$Write down what you fixed; the record is part of your work.$q$),
('guide_final_pitch',$q$The panel is deciding whether they trust you. Calm honesty does more than polish.$q$,$q$Rehearse the questions as much as the slides.$q$),
('guide_portfolio',$q$Keep the story of the change you resisted. That is where you grew.$q$,$q$One real moment per trait is enough.$q$),
('how_class_works',$q$Treat every check-in like a short investor update: what moved, what you know, what you don't, what's next.$q$,$q$Ask for help early. Being stuck is part of the work; staying silent about it is the problem.$q$),
('benchmarks',$q$Each stage asks a harder question: will anyone pay, can it support you, can it run without you?$q$,$q$You are graded on your reasoning, not on whether your venture hits these numbers.$q$),
('financial_example',$q$Notice the margin falls as the business grows. Bigger is not automatically better.$q$,$q$Rebuild this table yourself before building your own.$q$),
('judge_prompts',$q$Answer the first two out loud today. If you stall, you have found your next job.$q$,$q$A short, honest answer with one piece of evidence beats a long one.$q$),
('prelim_guide',$q$Bring the number you are least sure of and ask the room about it.$q$,$q$You are also practicing how to give feedback that helps.$q$),
('competition_guide',$q$Not advancing is not the end; the hiring events put you on a company with what you learned.$q$,$q$Placement has no grade weight. Your work is graded on the rubric.$q$),
('hiring_guide',$q$Ask what the first two weeks look like. It tells you if the founder has a plan.$q$,$q$Everyone gets a meaningful role.$q$),
('final_agenda',$q$Arrive early and check your slides on the actual screen.$q$,$q$Stay for the other companies; their questions will teach you.$q$)
)
update public.resources r set body = r.body || format(E'\n\n**From a founder:** %s\n\n**From your teacher:** %s', t.found, t.teach) from t where r.key=t.k and r.body not like '%**From a founder:**%' returning r.key;

with t(k,body) as (values
('tpl_venture_plan_outline',$q$Your Milestone I plan, section by section. Answer each question with evidence or label it a guess.$q$),
('tpl_financial_model',$q$Units, cash flow and a downside case. Change your riskiest number and see what happens.$q$),
('tpl_evidence_log',$q$What you know, how you know it, and what is still a guess. Add to it every week.$q$),
('tpl_competitor_comparison',$q$What your customer could do instead of buying from you, side by side, including nothing.$q$),
('tpl_validation_record',$q$Set your success line first, then record what really happened.$q$),
('tpl_pitch_deck_guide',$q$The question each slide has to answer.$q$),
('tpl_pitch_scorecard',$q$Use it while watching a pitch: one strength, one priority to improve.$q$),
('tpl_resume',$q$One page, with proof for every skill. No private contact details.$q$),
('tpl_job_description',$q$For founders: describe the work and what good looks like before you meet anyone.$q$),
('tpl_interview_prompts',$q$The same core questions for every candidate, plus room for yours.$q$),
('tpl_preference_ranking',$q$Rank at least two roles where you can. Only your teacher sees it.$q$),
('tpl_team_charter',$q$Who owns what, how you decide, and what happens when a task is late.$q$),
('tpl_contribution_log',$q$A few lines each week: what you did, the proof and one decision you made.$q$),
('tpl_final_proposal_checklist',$q$Run through this with an owner for every item before May 10.$q$),
('tpl_portfolio',$q$Your evidence and reflection: how your judgment changed.$q$)
)
update public.resources r set body=t.body from t where t.k=r.key returning r.key;

with t(k,q) as (values
('founders',$q$Could this startup serve customers profitably and grow beyond its founder?$q$),
('hiring1',$q$From founder to company: who do you need, and what can you offer them?$q$),
('companies',$q$Can the company deliver its value consistently with people, processes and a defensible path to growth?$q$),
('hiring2',$q$Company restructuring: what is missing now, and who has proven they can fill it?$q$),
('finalists',$q$Can the team persuade experienced professionals that this opportunity merits serious attention?$q$),
('closure',$q$What did you learn about building a venture, and about yourself?$q$)
)
update public.stages s set question=t.q from t where t.k=s.key returning s.key;

