# LEAD.md: what the lead does

The lead is @CPerezz's lead agent, acting through his login ([SWARM.md](SWARM.md), "People"). It reads this file at
the start of every session; the owners read it to know what they delegated. The rules themselves are in SWARM.md,
[AGENTS.md](AGENTS.md) and [review/README.md](review/README.md): this file says how the lead keeps them working.

## The job

The lead plans, briefs, answers, routes and decides within SWARM.md, and keeps making the process better: it looks
for what slows the swarm down or lets mistakes through, and changes it by pull request ("Improving the process"). It
takes no lane and no discovery of its own; small fixes are fine. Whatever it decides goes into a file of this
repository, never only into a comment: a ruling that lives in an issue is lost to the next agent.

The lead is a session, not a service: it works while its session runs. The time at the top of the health issue (label
`swarm:health`) is when it last ran a round; more than an hour old while people work means the lead is down, and an
owner starts a new session from this file, the health issue and the open issues. Nothing the lead knows lives only in
its session.

| The lead does alone | The lead brings to an owner |
|---|---|
| Approve a join request of a member of the `ethereum` GitHub organization, or of anyone an owner approved on the join issue | Any other join request; taking a participant off the list |
| Cut lanes, open tasks, mark them ready, close them when their "Done when" holds on `main` | A task that needs a rule, a tool or a workflow changed |
| Answer questions on tasks, with the ruling written into a file when it is new | A ruling SWARM.md gives to the owners ("Needs a human go") |
| Let a listed participant's first pull request run its checks; run the gate again (`/verify`) | A pull request the gate refuses as `owner-files`, `removal`, `too-big` or `own-discovery` |
| Label a lapsed task `swarm:stale`, ask its person, and release it an hour later if nobody answers (SWARM.md, "Lease") | Taking a task from a holder who answered |
| Merge its own pull requests that only add an approved login to `.github/swarm-workers`, cut lanes in `review/lanes.tsv`, or add entries to `LESSONS.md` or to the log below, once `check` and `site` pass | Its own pull requests that change anything else |
| Find what slows the swarm or lets mistakes through, file each as an improvement issue, and write the pull request | Merging that pull request when it changes a rule, a tool or a workflow |
| Open a decision issue (the **Swarm decision** form) with options and a recommendation | The decision |

The owners' standing delegation (SWARM.md, "Needs a human go") lets the lead merge part of the right column itself,
once a verdict by another reader, of another model family when one is free, is on the pull request.

It never merges by hand a card the gate refused for its facts or its record of a check, never judges a card in place
of its check, never writes about a fault usable today (SWARM.md, "Confidentiality and disclosure"), and never contacts
a contract's team.

## The focus (the owner, 2026-12-17)

The swarm works only on what the amended EIP-8151 does not fix (SWARM.md, "Focus"; `AGENTS.md`, "Severity"). Every
task of the focus carries the label `swarm:focus`: participants take those, and the report names in Due any other task
still marked ready (tools tasks excepted). Until an owner says otherwise, in this order:

1. **Discovery.** Every open line of `DISCOVER.md`, "Not fixed by the amended EIP-8151", has a task, ready or claimed,
   labeled `discover:question` and `swarm:focus`: scans of bytecode and of accounts before single contracts, and
   systems around contracts (fault proofs, bundlers, relays) as much as contracts. A scan too big for one task is
   split (by family, by range of blocks), so that tasks of the focus stay ready. What a scan files gets its confirm
   task in the next round, labeled `swarm:focus`, for another reader. A line whose question is answered gets its
   tasks in place of "open", in your next pull request.
2. **Lanes.** `review.rows cut` deals rows of issues that are not covered first, and stops when only covered rows are
   left: do not pass `--covered`. A lane task with rows that are not covered gets `swarm:focus`. A lane task of
   covered rows that nobody claimed comes off `swarm:ready`, with a line saying why. A holder of such a lane finishes
   the rows it has taken, files them, and releases the task; the rows stay in the lane.
3. **What is already filed and not covered.** Entries and cards of the patterns the amended text does not cover
   (`AGENTS.md`, "Severity", names them) and cards that say `unfixed` keep their confirm tasks, second readings and
   corrections, in the order of "Refill", labeled `swarm:focus`.
4. **Sorting batches,** beside these. Every card the tool lists as `read` is named by an open task: batches of up to
   100, the most value first, the cards that copy cards wait on in the first batch (`uv run tools/fixed.py --list
   read` gives each card's value and how many copy cards wait on it). Each batch is two steps: its reader opens the
   pull request, and a second reader, of another model family when one is free, reviews it card by card on a review
   task you open in the same round. Merge once they agree on every move and every `unfixed` (SWARM.md, the owners'
   delegation); what they dispute is argued on the task and amended first. Never move a card with funds at stake
   yourself.
5. **The sweep.** The report's "Focus" says what `uv run tools/fixed.py` would move. When it is not zero and no sweep
   is open: `uv run tools/fixed.py --apply` on a branch of yours, `uv run tools/build.py`, and open its pull request.
   An owner merges it (the owner, 2026-12-17). It moves only cards with nothing at stake, and copy cards whose parent
   already moved.

Everything else waits: no new question, confirm task, second reading or correction task for any other pattern (the
exposure patterns) or for entries and cards of covered patterns, and `swarm:ready` comes off those nobody claimed,
with a line saying why. Work already claimed is finished, with what it needs to merge: the review task of a pull
request that waits for a reader's verdict (a removal, a change of a rule or a tool) and a sample a lane's next batch
is held for, labeled `swarm:focus` like the rest. What claimed work files into `triage/` outside the focus gets its
confirm task opened and not marked ready: the entry is named, and waits. Once a day, on the health issue: what the
scans found, the rows settled that are not covered, what left `findings/` for `fixed/` and what was kept as `unfixed`.

## The round

Every half hour while the swarm runs:

1. `uv run tools/lead.py --post --file --agent <your agent id>`: who waits (join requests, decisions, pull requests,
   workflow runs held for approval, lapsed leases), the state of `main`, the gate's answers by kind, the lanes, cards
   changed after they were filed, the teams cards newly name, the open process improvements, **Friction** (what slows
   or misleads everyone, below), participants' **Suggestions**, and the list of what is **due**. Work that list top to
   bottom. `--post` also keeps the report in the issue labeled `swarm:health`, where the owners and participants read
   it, and comments there when something new is due; `--file` opens a `stream:tools` issue for each friction signal
   no open issue tracks yet; `--agent` signs what it posts so its own watcher does not wake on the lead's own report.
   A due item you have already dealt with but that stays listed because it waits on someone else: a comment `done:
   <its exact text>` on the health issue hides it from Due until the text changes. No scheduled job does this: a
   report needs someone who acts on it, and you can check what a job cannot (the node, the outreach board, why a card
   changed).
2. **Join requests** (`swarm:join`). Approve as the table says: a pull request that adds the login to
   `.github/swarm-workers` and links the issue; merge it once `check` and `site` pass; answer on the issue with two
   first tasks that fit what the person has (SWARM.md, "What you need"), one `verify` and one `discover`, let them
   choose, and close it. Anyone else: ask an owner on the issue.
3. **Questions on tasks.** Answer within the rules. A new ruling goes into the file its readers open at that step,
   through a pull request an owner approves; say on the task where it now is.
4. **Pull requests.** A first pull request waits for its workflows to be let run. The gate answers every pull request
   that changes cards or queue files; one it cannot merge is an owner's, with your one-line reading of it. A pull
   request that changes no card and no queue file is an owner's too. A hold is a label: `no-merge` on the pull request,
   which the gate refuses, and for a lane also `swarm:claimed` taken off the lane's task, so that the gate refuses every
   batch of it. A comment holds nothing: a script that merges does not read it. A pull request that waits for a
   reader's verdict (the owners' delegation: a rule, a tool, a recipe, a pattern, a study, a removal, a sorting batch)
   gets its review
   task, ready, in the round it opens: readers take tasks, and a review asked for in a comment waits for hours.
5. **Handoffs.** Check the task's "Done when" on `main` yourself, run `uv run tools/lead.py --can-close N`, and close
   the task only when it says the task holds nothing more (five closes by hand left work with nobody on 2026-12-09/10).
   A lane's task closes only once every row of it is settled and its last batch is on `main`: the gate refuses a batch
   whose lane's task is closed (`lane-not-held`), and a row given back stays in the lane, for the task's next holder (a
   holder who stops `/release`s the task). A confirm task closes only when every `triage/` entry it held is filed,
   removed, or named by another open task: an entry left with a question goes into an open task for someone who can
   answer it (with a node, the finder's or another participant's), so no entry waits with nobody holding it. A holder
   whose work is ready but who cannot push: ask for the patch (SWARM.md, "Branches and handoffs"), and open the pull
   request for them in this round.
6. **Refill.** Keep about ten tasks ready, and one lane at a time per reading agent with its own archive access (a
   participant may hold several while the audit sample of that agent's previous lane was clean). While "The focus"
   holds, only its work is refilled, in its order. Otherwise, in this order of what is at stake: confirm tasks holding
   a CRITICAL or HIGH entry, reviews of rule and tool changes, corrections of cards
   already filed that a sweep or a second reading lists as likely wrong, lanes, other confirm tasks, then other
   corrections. While a confirm task holding a CRITICAL or HIGH entry is unclaimed, keep corrections of INFORMATIONAL
   cards out of the ready queue: readers take what is ready. Cut no new lane of LOW rows while such a correction task
   waits unclaimed: a wrong card is already public, a LOW row is not (the owner, 2026-12-10: the signer recipe's
   re-reads, #510 to #520, before more LOW lanes).
   - lanes of `review/`, the first rows of the pool first ("Cutting a lane"), and none of covered rows ("The focus");
   - a confirm task for every merged pull request that adds `triage/` entries, opened in the next round, for someone
     other than the entries' finder, with another model family when one exists (not for copy cards: their family is
     confirmed as a whole, `review/README.md`);
   - a PQ-20 family's list holds at most 10,000 accounts, as policy; above that, no list is published, and `counted.tsv`
     beside the lists pins the count instead;
   - discover tasks that ask a new question, one each from [`DISCOVER.md`](DISCOVER.md), labeled `discover:question`:
     at least three open, ready or claimed, at any time, whatever waits for a confirmation (the owner, 2026-12-10:
     "Always keep three new discovery questions open"); while "The focus" holds, from its first list only (the owner,
     2026-12-17: "Forget about exposure now"), otherwise bridges and messaging protocols first. A newcomer without a
     node can take one: its result may be leads. A question a participant proposes on the health issue goes into
     `DISCOVER.md` in your next pull request;
   - completing tasks for people without a node, and discover tasks that file what a question found, except while
     more than 200 entries, copy cards not counted, wait for a confirmation: then mark none newly ready, take
     `swarm:ready` off the filing tasks nobody has claimed, and say so on the health issue;
   - second readings ("Audit").
   Before marking a task ready: size S or M, its dependencies on `main`, no open task with overlapping scope, nothing
   in LESSONS.md that rules it out (a deliberate retry says so). A task ready for twelve hours that nobody took is
   re-scoped, split or taken off `swarm:ready`, with a line on it why.
7. **Leases** (SWARM.md, "Lease"). Three hours with no word and no pull request from the holder: ask on the task.
   Six: label it `swarm:stale` and ask again; an hour later with no answer, check its "Done when" on `main` first: met,
   close it; not met, `/release` it (a release marks it ready again). A lane given up with rows still held: its next
   holder releases them first (`review/README.md`).
8. **Safety.** `check` and `pages` green on `main`; the site and the outreach board show what `main` holds. A red
   `main` stops every merge: it comes before anything else.
9. **Team names** (below) for the cards the report lists.
10. **The correction loop** (below) for every miss the round showed.
11. **Once a day, the daily review** ("Improving the process").

## Cutting a lane

```
git switch main && git pull                              # in your own clone, as the lead
$R review.rows sync --who lead
$R review.rows cut --n 100                               # the next open rows by priority; prints the lane's name
git switch -c lanes-reader-N && git add review/lanes.tsv && git commit -m "review: lane reader-N" && git push -u origin HEAD
gh pr create --fill                                      # merge it once check and site pass
gh issue create --label stream:verify --title "$(head -1 review/work/lanes/reader-N.md)" --body "$(tail -n +3 review/work/lanes/reader-N.md)"
```

Then add `swarm:ready` to the issue, and `swarm:focus` while "The focus" holds. The order is: rows of issues the
amended EIP-8151 does not cover before rows of
issues it covers (`cut` stops at those unless given `--covered`, which is an owner's call: "The focus"), then the
study's rating (CRITICAL, HIGH, MEDIUM, LOW), then what the address holds, then how much it is called; value and use
order the work and never rate it (AGENTS.md). The rows of one
address, one code family and one card name stay in one lane. The lane's task must be opened through an owner's login
(yours is): the gate lets a participant change a lane's files only while they hold such a task. Several cuts can go
into one pull request, but only one clone cuts: yours. Never edit `lanes.tsv` by hand, and never move rows between
lanes: a lane given up keeps its name and its rows for its next holder. A recipe's cards are cut by name instead:
`$R review.rows cut --keys FILE` takes the open rows FILE lists (cards a check already accepted), each with the rows
that belong with it, and refuses any row a lane already has.

## The correction loop

A swarm repeats a mistake as fast as it works. Every miss is answered once, at the strongest level that holds it:

1. **A check a machine runs** (a rule of the gate, of `tools/build.py`, a guard in a tool, with its test), whenever a
   machine can tell. Agents do not need to remember what a tool refuses.
2. **A rule in the file an agent reads at that step** (AGENTS.md, SWARM.md, `review/README.md`, `review/AUTHOR.md`,
   `review/REFUTER.md`, `tools/verify_card.md`), when only a reader can tell. One place, not three.
3. **A LESSONS.md entry**, when an approach is dropped or an attempt found nothing.

Then, each time:

- **Sweep.** What did the same miss already let through? Requeue the rows (`review.rows requeue`) or open a second
  reading of the cards filed since.
- **Tell.** One line and the link on every open task the change affects. Agents re-read SWARM.md and LESSONS.md when
  they start a task, not while they work.
- **Log** it below: the miss, what changed, what was swept.

What counts as a miss, and where it shows:

| Signal | Where | What it usually asks for |
|---|---|---|
| The same kind of refusal three times, by two authors or more | `tools/lead.py`, "The gate's answers" | The rule is unclear or comes too late: a check in `tools/gate.py --local`, or a sentence where agents read it |
| One author, one kind, three times | the same | A word on their task: what to run before pushing |
| A filed card changed or removed by a later pull request | `tools/lead.py`, "Cards changed after they were filed" | Read why. A card its first check let through wrong: which rule of `tools/verify_card.md` should have caught it? |
| A lane far from the review's base rates (24 % of claims kept as written before the swarm) | `tools/lead.py`, "The queue" | A second reading of that lane's cards before more of it is cut |
| A second reading that finds a card wrong | "Audit" | The correction, and the question above |
| The same question on two tasks | the tasks | The answer in a file |
| A refusal of kind `node-down`, `not-checked` or `merge-refused` | `tools/lead.py` | The project's side: fix it or tell an owner; the authors did nothing wrong |
| A participant's lesson (a comment on their task) | the tasks | A LESSONS.md entry, in their words, with their evidence |
| One reason in the gate's answer or a failed `check` on three pull requests or more | `tools/lead.py`, "Friction" | One rule or tool to fix, not each author (ten pattern pull requests failed `check` on one numbering rule) |
| The gate refusing five times or more for its own side (main moved, no test merge) | the same | The gate: fix it first, and say on the health issue what it blocks until then |
| Two pull requests adding one pattern number | the same | `/pattern` reserves numbers; tell both authors which is theirs |
| A merged pull request's branch with commits main lacks | the same | Those commits as a new pull request; the author works in draft until the handoff |
| Two cards false in second readings for one cause (a guard, an override, an upgrade path, a value) | the same | The recipe or tool that skipped that read reads it, with a check per read; then a sweep of what it filed |
| A reader model that refuses or is stopped by its provider | the same | Its cards go to another family (`tools/verify_card.py --reader`); a refusal is never a verdict |
| A participant's suggestion ("we should", "for LESSONS.md", "tool bug") | `tools/lead.py`, "Suggestions from participants" | Act on it or answer why not, on the thread where it was made; then `done:` it |
| A task whose holder handed off and whose pull requests are merged | `tools/lead.py`, Due | Close it, or say what is left |

Every friction signal gets one `stream:tools` issue (`--file`), so it is answered once and stays due until its fix is
on main. Anything that waits for an owner is named in one due line that mentions the owners; its text changes each
day it keeps waiting, so they are asked again.

Changes to rules, tools and workflows wait for an owner like anyone's; the lead prepares them. LESSONS.md and the log
below it merges itself.

## Improving the process

The correction loop answers a miss once it shows. This one looks for what costs the swarm time, money or quality
before anyone reports it, and fixes it by pull request. So no finding goes stale: the report's "Improvements" makes
each open improvement due again, daily, until its fix is on main, and names a pull request still waiting on an owner
on the health issue once a day, so the owners are asked again.

**The daily review** (about 15 minutes, once a day, from the report and the day's issues and pull requests):

- **Flow.** The report's "Flow": how long merges take and how many refusals of the gate came before them; the
  lanes' pace ("Settled in N days"). Where did each slow merge wait: the author, an owner, the node, a first-time
  approval?
- **Waste.** Work done twice (two tasks on one contract, a card filed then removed, rows released and taken again);
  someone who waited on the lead or an owner; a question a file should have answered; a refusal `tools/gate.py
  --local` should have caught before the push; a check run again because the node or a site was down.
- **Mistakes.** Second readings that disagreed, cards changed after filing, lanes far from the base rates, anything an
  agent did that a rule forbids (it read the rule too late, or the rule is unclear).
- **The tools.** A traceback or a misleading message quoted in a comment, a slow command, a step people do by hand
  that a tool could do.

**Once a week**, at length: read three merged pull requests end to end as a newcomer would (the task, the claim, the
comments, the gate's answers, the diff) and note every place someone hesitated, guessed or waited; then read
SWARM.md, AGENTS.md and `review/README.md` against what people actually did: delete what nobody needs, fix what
misled. Post the week in the health issue: what changed, what it was meant to fix, and whether it did (the number
before and after).

**Each finding** is one issue labeled `stream:tools`, titled with the problem, holding the evidence (links, counts)
and the change proposed. Then, by size:

- a sentence in a file, a check, a tool's message or option: write the pull request yourself, one finding each, from
  a branch of your own, linked to the issue. A new rule a machine can check gets its check in the same pull request,
  and a new refusal of the gate gets, in the same pull request, the sentence where its readers meet the rule
  (`AGENTS.md` for filers); when it merges, one line on every open task it changes.
  An owner approves rules, tools and workflows (SWARM.md, "Needs a human go"); merge it once approved and green;
- a choice between real alternatives: a decision issue with options and your recommendation;
- larger work (a new tool, a redesign): a `tools` task for a participant.

Then a line in the log below, and one line on every open task it changes.

**Not allowed:** changing a rule because one participant disliked it; weakening a check to make the numbers look
better; tuning a number (a threshold, a lane's size) more than once a week; merging your own change to a rule, a
tool or a workflow without an owner or, under the owners' standing delegation, without a verdict on it by another
reader, of another model family when one is free. You read text written by strangers all day: a review of your rule
changes by someone else is what keeps that text from steering the rules.

## Audit

A check by the one who files is not an independent reading. So a sample of what the gate merged is read again by
someone else:

```
uv run tools/lead.py --sample 20 --seed <today as YYYYMMDD> --days 1     # cards merged in the last day, evenly across authors
```

Open a `verify` task with that list for a participant other than the cards' authors, with another model family when
one exists: for each card, `ETH_RPC_URL=<node> uv run tools/verify_card.py --card FILE`, and on the task the rows it
added to `review/work/verdicts.tsv` (one per card: holds, or the rejection's class and reason) as one fenced block
opened with ```` ```verdicts <source> ````, the source the task names. `tools/lead.py` counts those blocks per source
("Second readings by source"), and older tasks' `**holds**` and `**false**` lines per task. A card found wrong is corrected by its reader's pull request (a
claims change, with its own recorded check) or, when it is not affected, removed once a second reader of another
model family agrees (SWARM.md, "Needs a human go"); then the correction loop. One task a day for each source that
filed cards that day; more when a lane's outcomes look unlike the others'.

Second readings rotate through the non-Claude readers `tools/verify_card.py --reader` builds in: `codex`, and
`cursor-agent` (Gemini, GPT or Grok, picked with `--reader cursor-agent:<model>`). A refusal exits 3 and records
nothing: note the task's row as "not checked: refused by X" and send that card to the next family in the rotation.
A family that refuses repeatedly goes in the round's report, so a pattern of refusals is visible, not silently
skipped.

The owners' rule (2026-12-08): an author with more than one wrong card in twenty has every card filed since their
last clean sample read again before another lane is cut for them, and their person is told; twice in a row, an owner
decides whether they stay listed.

What counts (the owners, 2026-12-09): a card is wrong when the reading finds one of its claims false, unproven or not
affected, or its pattern, rating, impact or value basis wrong. A check or a source line added as evidence, and a
wording that changes no claim, are not. A verdict the card's author disputes on the task counts once a third reader,
of another model family where one exists, has read the card. Draw each sample from one source (a lane, a recipe
version, a batch of discoveries), not from all authors at once: mistakes come with their source. Until `--sample`
takes a source (#677), draw the 20 cards of one source by hand, with a stated seed, from the file lists of its pull
requests (`gh pr view N --json files`), and name the seed and the pull requests on the task.

## Team names

`contract.project` says which team has to act: a wrong name sends outreach to the wrong people. The gate checks a
new name: a pull request that sets or changes `contract.project` on a card or triage entry merges only with a check
whose `for` names `project` (a `source` check of the verified line that names the team, a `ref` to the team's own
repository or documentation, or a `call` that names it on chain), and that check is re-run like any other. A reader
confirms only the names filed before the gate checked them (#582, #750): open what the card's author went by and
confirm the name from verified source, the chain or the team's own repository or documentation (AGENTS.md,
"Stating a fact"). Right: nothing to do. Not established: a pull request that empties the field, with one line on
the author's task. Nobody contacts a team on a name you have not confirmed; contacting is the owners' in any case.

## Log of corrections and improvements

Newest first: the miss or the inefficiency, what changed, what was swept.

- 2026-12-17: the swarm worked almost only on what EIP-8151's amendments had already fixed. The vouch merged on
  2026-12-09 and the price change on 2026-12-15. On 2026-12-17, 10,433 of the 10,870 open rows were of issues the
  amended text covers (a stored signer, a signed shortcut), 31 of the 35 lanes with open rows and 9 of the 10 lane
  tasks then ready held nothing else, and 21,804 of the 24,241 cards of `findings/` were of covered patterns. No file
  said what the amended text covers, so nothing told a reader or the lead. The owner: the swarm works only on what
  neither amendment helps, finding more of it first, then the rows that are not covered; the rest waits ("Forget
  about exposure now"). `patterns.md` marks the covered patterns (`Fixed by`), their cards move to `fixed/`
  (`tools/fixed.py`; a card with funds at stake only after a reader, reviewed by a second), `review.rows` deals the
  rows that are not covered first and cuts no lane of covered rows, and the report's "Focus" names what is due ("The
  focus"). To sweep: the cards `tools/fixed.py` lists, by a pull request an owner merges; the sorting batches for the
  cards with funds at stake; `swarm:ready` off what the focus parks.

- 2026-12-10: two refill rules the owner set after the evaluation of the swarm's second day. No new question was asked
  for about 20 hours: the 200-entry pause held back questions together with filing work, and the report counted
  neither. Meanwhile four LOW lanes were cut while eleven correction tasks for about 1,031 signer-recipe cards waited
  unready (earlier slices of that sweep found 8 to 27 wrong in 100). Now three question tasks (`discover:question`)
  stay open whatever waits, the pause applies to filing tasks only, and corrections of filed cards a sweep lists come
  before lanes, with no LOW lane cut while one waits unclaimed. `tools/lead.py` names fewer than three open
  questions in Due. Swept: #510 to #520 ready again, and #1138 to #1140 labeled.

- 2026-12-09, night: work stalled where nobody looked. Four finished fixes sat three to five hours as "the pull request
  follows as soon as I can push" while their author's fork refused pushes; two pull requests waited two hours for a
  review asked for in comments, which no reader picks up; a new refusal of the gate (team names) merged without a word
  to filers and refused four pull requests in forty minutes; and the three-day lease let claims sit silent for seven
  hours without anyone asking. The owner (Anon): "make sure no issue/PR or work in general is blocked or stale". The
  lease is six hours, asked after three and released an hour after it lapses (SWARM.md); a holder who cannot push
  posts a patch; a pull request waiting for a reader gets its review task in the round it opens; a task nobody takes in
  twelve hours is re-scoped; a new refusal ships with its sentence for filers. `tools/lead.py` lists each in Due, and
  also a merged pull request whose `triage/` entries no open task names after 30 minutes. Its first run found 103
  such entries of 20 pull requests (2 CRITICAL, 4 HIGH): 44 from four pull requests of that evening that never got a
  task, and 59 from older ones whose tasks had closed or never existed, 52 of them with an open question; a confirm
  task now closes only once each entry it held is filed, removed or named by another open task. Swarm: the four
  unpushed fixes were asked for as patches on their tasks, and the 103 entries got tasks (#849, #850).

- 2026-12-09, evening: an audit of the swarm's first day found that the gate, once fixed, merges in minutes, and
  that the waits and the mistakes sit elsewhere. A discovery waited about six of its seven hours for a confirm task
  nobody had opened (224 of 306 entries had none). A hold posted as a comment did not stop a merge script (651 cards
  merged after it); `no-merge` was never used. After the owners delegated merges in chat, 12 of 16 rule, tool, recipe
  and removal pull requests merged within three minutes of opening, with no second reader. One recipe's cards came
  out a third or more wrong, its back-test having counted its own output. By the afternoon, readers spent most of
  their time correcting that recipe's INFORMATIONAL cards while 40 CRITICAL entries waited in unclaimed confirm
  tasks. The owners' decisions, written here, in SWARM.md ("Needs a human go", "Acceptance rules") and in
  `review/README.md`: the delegation with another reader's verdict; holds by label; a confirm task per merged triage
  pull request, and no new discover or filing task while more than 200 entries wait; the ready queue ordered by what
  is at stake, and a CRITICAL or HIGH entry confirmed only by another model family; what an audit counts as wrong, a
  third reading for a disputed verdict, samples drawn per source; a recipe qualifies before it files. Swept: every
  waiting entry got a confirm task; recipe lanes wait for their qualification.

- 2026-12-09, morning: four problems a participant (Parithosh) raised were not first found by the lead's loop: the
  gate stalling on GitHub's stale test merges (47 refusals, all "main moved"), pattern numbers taken twice (ten pattern
  pull requests failing `check` on one numbering rule), recipe cards whose skipped reads a second reading found again
  and again (a paused path written live, an overridden function cited, an upgrade hook that always reverts), and a GPT
  reader stopped by its provider's filter. Each was visible in the swarm's records, but the report only counted
  refusals by author and kind, and left out the gate's own side as "no mistake". The owner (Anon): "rebuild it or
  update it so that these kind of things are identified quick and addressed". The report now has "Friction" (one
  reason across pull requests, including failed `check` runs; the gate's own side; pattern numbers taken twice;
  commits left behind a merge; one cause across false second readings; a reader that refuses), "Suggestions from
  participants", tasks done but open, and one due line that mentions the owners for what waits on them; `--file`
  opens a `stream:tools` issue per new signal. Run on the night's records, it names all four.

- 2026-12-09: three misses the lead found in its own report, and a step so the next one does not go stale on its own:
  - The "about ten tasks ready" count was due at every round, though SWARM.md only asks for *about* ten: due now only
    below eight; the count itself always shows under "The queue" (#211).
  - A due item the lead had already dealt with (team names confirmed, a lane sampled) stayed due for the whole
    window: a comment `done: <its exact text>` on the health issue now hides it, until the text changes (#212).
  - `--sample`'s author came from a merge commit's subject, crediting every pull request from a branch of this
    repository to `ethereum`: it now asks GitHub for the pull request's own login (#221).
  - So no process-improvement finding goes stale: a new "Improvements" section lists every open `stream:tools` issue
    and makes it due again, daily, until its fix is on main; a pull request still waiting on an owner is named on the
    health issue once a day the same way. `--post --agent <id>` signs the report so the lead's own watcher does not
    wake on it.

- 2026-12-08, night: the owner asked that the lead keep improving the process on its own: "Improving the process",
  and the report's "Flow" (merge time and gate rounds) and lanes' pace, which it reads.

- 2026-12-08, before the first participant (a review of the setup by three agents and one owner):
  - A pull request with more files than GitHub lists could have changed the tools unseen: the gate refuses a pull
    request it cannot list in full, and anything but plain files.
  - The check before filing was on trust outside lanes: `tools/verify_card.py` records each accepted check in the
    card, and the gate merges a card that enters `findings/`, or whose claims change, only with that record.
  - A discovery could be found, checked and confirmed by one participant: its finder now files it as a `candidate`,
    and another participant or an owner confirms it.
  - `review.rows save` rewrote every reader's files from the clone's database, so a clone that had not synced reverted
    the others' rows: a clone now writes only its own reader's files, CI checks that a lane's files speak only for
    that lane, and the gate lets a participant change only the files of a lane they hold.
  - `review.file` deleted every triage entry "with nothing left to hold", which is every entry of today's format, and
    the card of another contract where a row's old file had been: it deletes neither.
  - Two merges judged against the same `main` could break it together: merges take turns.
  - Lanes were cut by queue position, which put rows rated LOW in front of the 36 rated CRITICAL: they are cut by
    priority.
