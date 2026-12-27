# review/: the open rows of the EIP-8151 study, and how to finish them

Every row is one contract under one root issue that the EIP-8151 study filed in bulk, by rules,
before anyone read the contract. Each row ends as a reviewed format-2 card in `findings/`, a removal, or a question
for the owner. Rows already settled are in `findings/` (format 2) and are not in this queue.

**Since 2026-12-17, what the amended EIP-8151 does not cover comes first** (the owner; SWARM.md, "Focus"). EIP-8151's
December amendments (a vouch from the signer's own account; a warm recovery at today's price) cover most of this
queue's issues (`AGENTS.md`, "Severity"; `patterns.md`, `Fixed by`). Of the issues with open rows, two are not
covered: `7702-own-key-only` and `signature-rechecked`. `review.rows cut` and `take` deal their rows first, and `cut`
stops when only covered rows are left: no new lane of covered rows is cut. If your lane holds covered rows, finish the
rows you have taken, file them, and release the task (SWARM.md, "Stopping early"); the rest stay in the lane. A card
of a covered issue is still written and checked as before. When the amended text does not cover its contract, its
draft says so (`"unfixed"`, with the sentence that shows why: `AUTHOR.md`) and it stays in `findings/`; otherwise it
ends in `fixed/`, by the lead's sweep when nothing is at stake on it, and after a reader's `fixed:` note when it says
funds are locked or lost (`AGENTS.md`, "A finding").

**Returned on 2026-12-07:** the 27,323 rows that the idle rule (an address that held nothing and got no call "has no
finding") had dropped before the hand-over, without review. The owner withdrew the rule ("file everything we find"),
so they are open rows again, from queue position 20,000: 36 the study rated CRITICAL, 453 HIGH, 519 MEDIUM, the rest
LOW. They have no dossier in `data/`: `review.dossier` builds one from the node when a row is first opened, without
the study's scan and use leads, so the shortcut recipe leaves them to readers. Two dropped rows stay with the owner.

## State at the hand-over (2026-11-22)

9,557 rows are open, every one `todo`, ordered CRITICAL first. By issue and by the rating the old registry gave them
(untrusted: reviewers have re-rated many, mostly down):

| Issue | CRITICAL | HIGH | MEDIUM | LOW | other | Total |
|---|---|---|---|---|---|---|
| `signature-rechecked` | 33 |  | 2 | 1 |  | 36 |
| first study (`first/…`), unverified code |  | 4 | 67 | 4 |  | 75 |
| `fixed-gas-recovery` | 3 | 23 | 95 | 3 |  | 124 |
| `fixed-signer` | 1 | 61 | 183 | 63 | 2 | 310 |
| `wallets-fixed-signers` |  | 109 | 6 | 4 |  | 119 |
| `signer-upgrade-only` |  | 51 | 9 | 133 |  | 193 |
| `own-signature-only-exit` |  | 10 | 7 | 3 |  | 20 |
| `rotate-signer-before-migrating` |  | 4 | 9 | 3,884 | 2 | 3,899 |
| `custody-wallets-fixed-signers` |  | 4 |  |  |  | 4 |
| `wallet-owner-keys` |  | 3 |  |  |  | 3 |
| `signed-shortcut-lost` |  |  | 20 | 3,949 |  | 3,969 |
| `sender-gas-limits` |  |  | 5 | 365 | 1 | 371 |
| `7702-own-key-only` |  |  |  | 340 |  | 340 |
| `entry-by-own-signature-only` |  |  |  | 92 |  | 92 |
| `signed-4337-gas-limits` |  |  |  | 2 |  | 2 |
| Total | 37 | 269 | 403 | 8,843 | 5 | 9,557 |

What the review has learned about these rows:

- **Settled before the hand-over:** about 33,000 rows. 5,958 findings are format-2 cards: about 400 written by an
  author agent, checked by a refuter agent and settled by a reader; the rest written by script for notices whose
  shape reviewed cards fixed (token permit and signed delegation, a stored signer that a function replaces, a signer
  fixed at deployment). Each scripted card says in its Reviewer notes that no agent read the contract. The rest were
  dropped as unused (nothing held, nothing called) or removed as not affected. The first study's 457 open rows were
  filed as cards on the owner's word that its findings hold (outcome `trusted`): each restates the study's finding for
  one contract, with checks re-run at the block, and no refuter read it. Those whose code is unverified are back in
  this queue (`review.rows requeue`): their cards stay filed as candidates until the review files them again.
- **The scripts already read every open `rotate-signer-before-migrating`, `fixed-signer`, `signer-upgrade-only` and
  `signed-shortcut-lost` row and could not write it**: no verified source, a comparison a pattern cannot follow, an
  ERC-1271 path, several kinds of signer, a signer nobody can replace, 1,000 USD or more held with the signed path
  off. These rows need a reader's judgment, not another script.
- **Re-ratings so far go mostly down:** of the fixed-signer and wallet rows the old registry rated HIGH, every one
  reviewed became INFORMATIONAL (a key holder must move its account to code before anything breaks). Rated issues
  (`signature-rechecked`, `fixed-gas-recovery`) keep real CRITICAL and HIGH cards: a gas amount
  fixed in code with no update path is CRITICAL whatever the contract holds.
- **Leads are leads.** The study's scanner, its family tables and its rules have been wrong in both directions; the
  dossier's `scan` and `use` blocks say where to look, never what is true.

## What you need

- `uv` (Python 3.12), `cast` (Foundry) for the agents' reads, and internet access (Sourcify and Blockscout serve the
  verified sources).
- **An Ethereum mainnet archive node.** Every read is at block 26,438,999 (2026-11-18). A full node cannot answer
  state that old. Methods used: `eth_call`, `eth_getCode`, `eth_getStorageAt`, `eth_getBalance`,
  `eth_getTransactionCount`, `eth_getTransactionByHash`, `eth_getTransactionReceipt`, `eth_getBlockByNumber`, and
  `eth_getLogs` (one address, a narrow block range). No traces.
- Your harness's sub-agents: one for each author and each refuter, each with a fresh context.
- Claude Code and Deno for `tools/verify_card.py`, or another model through its `--prepare` and `--answer`.

## Setup (once)

```
ETH_RPC_URL=https://YOUR-ARCHIVE-NODE python3 review/gateway.py &      # every read goes through it (port 8546)
export R="uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m"
ETH_RPC_URL=http://127.0.0.1:8546/reader-1 uv run tools/new_finding.py --selftest     # known answers: must pass
$R review.rows status                                                  # first run builds review/work/state.db
```

The gateway passes one request at a time to the node, refuses `latest`, traces and wide log scans, and caches every
answer (a read at a past block never changes). Every tool and agent talks to `http://127.0.0.1:8546/<its name>` and to
no other node address; the name is for the gateway's log (`review/work/gateway/log/`). Your own name is your lane's
(`reader-N`, next section). Every name but an agent's (`a-…`, `r-…`) may read one event topic over up to 10,000
blocks, which is how you answer an author's question about logs, and how `tools/verify.py` runs a card's `logs`
checks; agents get 2,000 blocks and the answers you already read.

## Your name and your lane

Every reader has one name, `reader-N`: the lane whose task you claimed with `/claim` (`SWARM.md`). Use it everywhere:
`--who`, the gateway path, commit messages. A name is never given twice, and a lane given up keeps its name and its
rows for its next holder.

`lanes.tsv` gives each lane its queue positions (`ord`), several ranges per lane. The lead cuts a lane from the pool,
the open rows no lane has yet, the first by priority: the study's rating (CRITICAL, HIGH, MEDIUM, LOW), then what the
address holds, then how much it is called; the rows of one address, one code family and one card name always land in
the same lane. Only the lead changes `lanes.tsv` (`$R review.rows cut`, by pull request). A recipe's cards are the one
exception to the order: their rows are drafted and checked before any lane holds them, and `cut --keys FILE` gives a
lane exactly the rows whose cards a check accepted, so that it holds nothing but what will be filed.

`take` and the recipes claim only `todo` rows of your lane, and rows you added in review once the pull request that
adds them is merged and you have run `review.rows sync` (main keeps the first addition of a row and names its reader;
two readers who add the same row claim neither before that). A row another reader holds stays theirs in every clone,
and only a row's holder settles, releases, files, reopens or requeues it. Your clone writes only your lane's files
(`state/<lane>.tsv`, `ledger/<lane>.tsv`, `added/<lane>.jsonl`, and `held/` for your rows), CI refuses a lane file that
speaks for another lane's row, and the gate refuses a pull request that changes the files of a lane its author does
not hold. So no row is ever claimed by two readers, in one clone or in many, as long as no two sessions share a name;
`review.rows sync` stops when main holds steps under your name that your clone never took: stop and say so on your
task (`sync --adopt` only when the lead tells you to). `$R review.rows lanes` shows every lane and the state of its
rows; when yours has no open row left and your last pull request is merged, hand off on your task.

In a fresh clone, rows held under your lane's name come back as yours without their folders (your own from an earlier
clone, or the previous holder's): `$R review.rows status` lists them. Give back each one that has no folder here
with `$R review.rows release 'KEY' --who reader-N`: it returns to your lane.

## Roles

- **Reader** (you, the session that runs this file): claims rows, starts the agents, reads every sheet, settles,
  files, commits. You never write a card from scratch; you correct one when a refuter shows it wrong.
- **Author**: one sub-agent per row. Brief below; instructions in `AUTHOR.md`. Ends when `review.submit` prints
  `ACCEPTED`.
- **Refuter**: a fresh sub-agent per row, after the author. Brief below; instructions in `REFUTER.md`. It never sees
  the author's reasoning. Ends when `review.refute` prints `ACCEPTED`.

## The loop

```
$R review.rows take --who reader-1 --n 5          # your lane's next rows: by the study's rating, then value held, then calls
$R review.dossier 'KEY'                           # unpack the row's dossier and fetch its sources (prints the folder)
```

The examples in this file say `reader-1`: write your own name.

For each row you hold:

1. **Author**: start one sub-agent with the AUTHOR brief. It writes `review/work/out/<address>-<issue>/draft.json`
   and stops at `ACCEPTED`. If it stops without `ACCEPTED`, with questions only you can answer (event logs, a
   decision), answer them in `feedback.md` in the row's folder with a check it can cite, and start a fresh author.
   Questions left in an accepted candidate you answer yourself when you settle, as a correction (step 4).
2. **Refuter**: start one sub-agent with the REFUTER brief. It writes `refute.json` and stops at `ACCEPTED`.
3. **A removal** (`not-affected`) whose refuter agrees gets a second refuter: move the first answer aside, then start a
   fresh refuter on the same row:
   ```
   mkdir -p review/work/refute1/DIR && mv review/work/out/DIR/refute.json review/work/out/DIR/refute_results.json review/work/refute1/DIR/
   ```
   Cards get one refuter; only removals get two (two refuters who answered the same card disagreed only on removals).
4. **Read the sheet** (`$R review.sheet show 'KEY'`) and check what the two disagree on against the code and the chain
   yourself. Then settle:
   ```
   $R review.sheet settle 'KEY' --as kept|re-rated|moved|removed|question|covered --who reader-1 --note "..."
   ```
   - The note is one paragraph: what the contract does, the rating and pattern with the reason, the fix, and every
     correction you made, so that the next reader can tell your words from the author's.
   - **A refuter objects, or an agent fails: you settle it.** Keep the refuter's answer
     (`mv refute.json refute-before-edit.json` in the row's folder), correct `draft.json` yourself, run
     `$R review.submit 'KEY' --who reader-1 --correct` until `ACCEPTED`, and settle with `--note` saying how each objection was
     resolved. Never start a second agent for the same objection: it costs a full round and the evidence shows the
     reader resolves these.
   - `question`: you cannot settle it with a check. It stays open for the owner and is never filed.
   - `covered`: another row of the same address carries the card (`--by KEY`).
   - `redo`: only when the draft is beyond correcting; the next author reads `feedback.md`.
   - **Check it as CI used to**, before filing: `ETH_RPC_URL=http://127.0.0.1:8546/reader-1 uv run
     tools/verify_card.py --card review/work/out/DIR/finding.md --save review/work/out/DIR/verify.json` (through the
     gateway, like every read of a lane: it refuses traces, which the check then does without; SWARM.md,
     `tools/verify_card.md`). A rejection is yours to resolve, by its class: `false` or `unproven`, correct
     `draft.json`, run `$R review.submit 'KEY' --who reader-1 --correct` until `ACCEPTED` again (it rewrites `finding.md`), and check again;
     `not-affected` or `duplicate`, settle `redo` with the verdict in `feedback.md` (a removal needs an author's
     disproof), or `covered --by` the row that carries the card; `sensitive`, settle `question` with a note that says
     nothing of the fault, and report it as SWARM.md says. `review.file` refuses to write a card with no accepted
     verdict for its current text, and records the accepted check in the card it files, which the gate asks for. It
     also never replaces a card your row did not file that is already confirmed or read at a later block: settle the
     row `covered --by` that card's id, or correct that card in a pull request of its own.
5. **Copies in use.** A removal that rests on this address not being in use (an implementation, an idle or retired
   copy) or on its own state (a key unset, a sale ended, a path closed) says nothing of the other addresses that run
   its code: their state is their own (#4064: 286 code families were named only by such removals). Its draft says so
   (`rests_on`, `AUTHOR.md`) and names the live ones in `copies_in_use` (the dossier's `copies`, the study's family
   members in `data/runs.tsv.gz`, or `tools/copies.py`'s list), or `[]` when none is live; `review.sheet settle --as
   removed` refuses it until one address it names has a row that is not settled `removed` or `moved`, or a card. When other addresses running its code are live,
   settle this one `removed` and add one row for the copy in use that holds the most, counting priced tokens as
   `value.usd` does (`$R review.rows add 'ISSUE|0xADDRESS' --from 'KEY' --who reader-1 --note "..."`). Its card is the
   family's. List the other copies on your task, each with what runs there read at the block (its implementation slot
   or code hash), so that `tools/copies.py` writes their cards from that card; add no row for each of them (a family
   of 57 or 1,076 proxies is one card and its copies). A copy that already has a row keeps it. Add a row the same way
   for a second issue an author finds on an address.

Run at most as many agents at once as your budget allows (the previous reader ran five). One row per agent; agents
never start agents and never open another row's folder.

**Copies of filed cards** (the owner's rule of 2026-11-24). A copy that holds over $1,000 and has no card or row of
its own gets a card written by one author, with no refuter; Safes, EIP-7702 accounts and the pairs of Uniswap V2 and
its forks never do (the site's lookup shows them their family's card). The lead adds a row per copy and card from
`data/copies.tsv.gz` (`$R review.rows copies`, the lead's command: it reads every filed card), in wave 5, the wave of
copies; they reach the lanes through `cut` like any open row. `take` leaves wave 5 alone unless asked: `$R
review.rows take --who reader-1 --n 5 --wave 5`. Start one author per row with the AUTHOR brief (it reads the card
named in `copy_of` first), read the sheet, and settle `trusted` with a note, or `removed` on the author's disproof, or
`question` with a note when the author's draft cannot settle it (a copy has no refuter to wait for).
Each such card is checked with `tools/verify_card.py` like any other before it is filed.

## Filing and committing

After every batch of settled rows (up to 100 cards), one pull request from your fork against `main` of
`ethereum/pq-chain-analysis`, each card checked first (step 4 of the loop; SWARM.md, "Acceptance rules"). CI runs no
model: the `check` job runs the format rules and the queue's own check, and the gate re-reads every card's facts and
checks on the project's node and merges your pull request by itself (SWARM.md, "The gate", lists what it asks and
what to do when it refuses). When it does not merge, its comment says why: fix the card and push (or comment
`/verify` once the cause is gone), or settle the row otherwise.

```
git fetch upstream && git switch -c work/<issue number>-batch-N upstream/main    # every batch on a new branch from main as it is now
$R review.rows sync --who reader-1                # the other readers' rows and steps from main; yours as they are here
$R review.file --who reader-1                     # writes findings/, and your own queue files and held/
uv run tools/build.py
git add -A findings code review                   # review/work is ignored
git commit -m "review: N rows settled (kept K, re-rated R, moved M, removed X)"
uv run tools/gate.py --local                      # what the gate would refuse, before you push
git push -u origin HEAD                           # origin: your fork (gh repo fork ethereum/pq-chain-analysis --clone)
gh pr create --repo ethereum/pq-chain-analysis --base main --head <your login>:work/<issue number>-batch-N --fill
```

- **A PQ-14 card with copies above 1 should have its family's list of copies** (`studies/<study>/results/copies/<family>.txt`, the
  addresses that run the code at the card's block). Building one needs the study's alive table, which the lead holds, so `check`
  only reports a missing list (and fails a wrong one); you need not make it. Say on your task that the card has copies, and
  the lead publishes the list.
- **A PQ-20 family's list holds at most 10,000 accounts, as policy.** Above that, no list is published; `counted.tsv` beside the
  lists pins the count instead.
- **One open pull request at a time.** Start the next batch's branch after the previous one is merged. Keep reviewing
  meanwhile; only filing waits.
- **Merge main, then `review.rows sync`, before `review.file` and `review.rows save`.** `sync` refuses a clone that
  has not merged main (`git merge upstream/main`; never rebase), and `save` refuses while your tree holds steps under
  your name that your database never read. Your clone writes only your own lane's files, so nothing you save can
  change another reader's rows; what you do not sync you simply do not see.
- **Pull requests of different readers never conflict, and nobody rebases**: a reader writes its state, steps and
  additions to its own files (`state/<lane>.tsv`, `ledger/<lane>.tsv`, `added/<lane>.jsonl`). `queue.tsv`,
  `ledger.tsv` and `added.jsonl` keep everything done before the swarm (and the lead's own steps); a lane never
  changes them. The only queue files that can still conflict are your own, across two pull requests of yours open at
  once; the rule above already rules that out.
- **A batch that deletes a card without a new one for its contract waits** for an owner, or under the owners'
  delegation for two readers who agree (SWARM.md, "Needs a human go"): the removal of a row whose old card is still
  filed, a reopened row not filed again yet. The gate's comment names the cards; say on your task why each goes. Rows
  that never had a card are removed without that wait.
- Commit the queue's files and `held/` with every filing: they are the queue's state (`held/` keeps the
  work of rows settled but not filed yet, such as a removal waiting for its second refuter), and a fresh clone
  continues from them.
  Run `$R review.rows save --who reader-1` before any other commit. Never commit `review/work/` (it is ignored): it
  holds the database, the dossiers in use, the agents' folders and the caches.
- `review.sheet reopen 'KEY' --who reader-1 --note "..."` takes back a row settled in this review whose card turns
  out wrong (CI's rejection you agree with, or your own finding): its card leaves `findings/`, and the row
  comes back to you with its folder as it was. Correct `draft.json` (keep the refuter's answer as
  `refute-before-edit.json`), run `$R review.submit` until `ACCEPTED`, settle with a note, and file again; settle
  `--as redo` instead to send it to a fresh author. A card filed before the hand-over that you believe wrong: do not
  edit it; list it for the owner.

## Rules that are not in the briefs

- **Severity** follows `AGENTS.md`. A key holder that must move its own account to code before anything
  breaks is a migration notice (INFORMATIONAL), whatever it would lock; value and activity never change a rating.
- **Every row gets a review, whatever it holds** (the owner, 2026-12-07: "file everything we find"). An address that
  holds nothing and that nothing called is reviewed and filed like any other; value and activity decide neither
  whether a row gets a card nor its rating. Only an address not in use (an implementation never used alone, a retired
  copy) is not affected there: its copies in use get the cards (step 5 of the loop). One exception (the owner,
  2026-12-10): a row whose code no one can read and that shows no use is set aside unreviewed, below.
- **A recipe writes the cards of one reviewed shape.** `$R review.recipes shortcut --dry --who reader-1` reads every
  open `signed-shortcut-lost` row and says which would be written; without `--dry` it writes each one's draft,
  `review.submit` re-runs every check, and the row is settled as `trusted` with `stamped.json` naming the recipe.
  It writes a token with a supply at this address whose verified source recovers the holder's ECDSA signature in
  permit or delegateBySig, beside a direct approve or delegate, with no ERC-1271 path and no other function that
  recovers a signature; anything else stays for a reader. What the token holds and whether anything called it do not
  matter; whether it is a token used on its own goes to a reader when the recipe cannot tell: code that proxies run,
  upgradeable code at its own address that something else also runs (it declares an initializer, which a beacon or a
  proxy may run), vault shares (ERC-4626), an idle copy of code other addresses run (it may be a retired copy) unless
  its other copies are only other deployers' own deployments, and a token whose whole supply sits at the zero address
  (a pair whose liquidity left). So does a token with more than one `approve` or `delegate` body in its source: a card
  cites the function that runs, the most derived override (#200). What else runs a row's code comes from the study's scan at the block
  (`data/runs.tsv.gz`). Back-tested against every settled row of the issue: it writes no card where reviewers removed,
  moved, re-rated or held the row. It claims only rows of your lane, and every card it writes is checked like any other
  (`tools/verify_card.py`) before it is filed.
- **A second recipe reads a stored signer.** `signer` (`review/signer.py`, ported from the study's `review2/signer.py`) reads every open
  `rotate-signer-before-migrating` row the same way: a contract whose verified source recovers an ECDSA signature and
  compares it with exactly one kind of stored signer (one address, a list, a set, a role or the owner), with a
  callable function that replaces it and no ERC-1271 path. A fixed signer no function replaces, more than one kind of
  signer compared, a require elsewhere in the function that compares a stored counter or status flag with a fixed
  value (a sale that ended, a cap reached), and the same in-use questions as `shortcut` (code proxies run, upgradeable
  code at its own address that something else runs, an idle copy that may be a retired one, a name that says
  implementation, template, master, proxy or logic) go to a
  reader; so does a signed function left off (no signer set, or the signer is a contract) that holds 1,000 USD or
  more, or nothing and no call in 90 days. Back-tested the same way.
- **A third recipe removes locked implementations** (the owner's go of 2026-12-10, for narrow mechanical shapes).
  `locked` (`review/recipes.py`) reads every open `rotate-signer-before-migrating` and `signed-shortcut-lost` row. It
  takes code with verified source that declares an initializer and whose OpenZeppelin initializers are disabled at
  the address (Initializable 5's namespaced slot at its highest version, or Initializable 4's version 255 beside a
  `_disableInitializers()` call), where nothing is held, no owner is set, no token exists and no signature recovery
  is on record. Such code can never be set up at its own address, so it is not in use there. The row is settled
  `removed` on the recipe's disproof, with no refuter, and the proxy on record that runs it and holds the most gets a
  row of its own (step 5). A removal that names no proxy says so, and its lane's task lists it for a copy hunt
  (`Upgraded` logs, as readers found them). It is back-tested against every row readers settled: it removes none they
  kept, re-rated, moved, covered or left as a question. Anything else stays for a reader.
- **A fourth recipe sets aside what no one can read** (the owner, 2026-12-10). `unreviewed` (`review/recipes.py`)
  reads every open `rotate-signer-before-migrating` and `signed-shortcut-lost` row of your lane and sets aside one
  whose code (the implementation, for a proxy) has no verified source at Sourcify, Blockscout or, with
  `ETHERSCAN_API_KEY` set, Etherscan, each answering clearly (an outage or a rate limit is never read as no source;
  Etherscan's Similar Match is another address's source, so it does not count), and that shows no use at the block:
  nothing held (no ETH, no token, priced or not), no call in the 90 days, no signature recovery on record, no proxy
  or clone running its code, no card, triage entry or list of copies that names the address or the code it runs
  anywhere (a proxy's card names its logic, a pair's card its tokens: #1301), no other address of its code family in
  use, carded or listed as a copy, and not a row a reader added as the account in use. Such a row is neither a finding
  nor a removal: it is settled `unreviewed` with no reader and listed in
  `studies/eip-8151-impact/results/not-reviewed.tsv` (flagged by the study, not reviewed, not cleared). Readers
  filed cards for about 7 in 10 of the rows of this shape they settled and removed about 1 in 4; no rule a script can
  apply told the two apart. After an import of sources (from Etherscan, say), or once cards name more contracts, the
  lane's holder runs `$R review.recipes unreviewed --recheck --who reader-N` (three workers at most hit no rate limit;
  `--recheck` runs one): every row the recipe would set aside no more goes back to todo in its lane, without the
  recipe's stamp, for a reader, and the list follows. Only a card recipe's stamp (`review.sheet.CARDERS`) settles a
  row `trusted`.
- **A recipe qualifies before it files** (the owners, 2026-12-09). The cards of a new recipe, or of a change to one that
  changes which rows it writes or what its cards say, are filed for a lane only after two results, both in the pull
  request that brings it: a back-test against the rows readers settled and the verdicts readers of another model family
  gave on its earlier cards (rows settled `trusted` are not labels, because the recipe wrote them), and about 60 of the
  cards it would write, drawn across guard shapes and code families, read by another model family, of which at most 2
  are wrong (`LEAD.md`, "Audit", says what counts as wrong). For a recipe that removes rows, about 60 of its removals
  are read the same way. The copy tool's cards (`tools/copies.py`) stay in
  `triage/` until the tool passes the second; they are confirmed by family, not by one confirm task per card. Its
  guardian recipe (`--guardians`, for the guardian-recovery cards of PQ-12) writes each wallet's card from that wallet's
  own guardians, and only where the guardians whose key has sent a transaction meet its recovery majority; its
  back-test is `--guardian-backtest` over the families' reviewed cards.
- **Faults usable today** (anyone could take funds now, a signature that replays across wallets) are not this
  review's output. Write nothing about how they work in any file, card, commit or message of this repository or your
  fork; do not investigate them further: tell the person you act for privately, the contract and the kind of fault in
  one line (SWARM.md, "Confidentiality and disclosure"), and settle the row as a question whose note, in place of the
  paragraph of step 4, is only "Not settled here; released unsettled.", then go on. Everywhere else in public (your
  lane's status, a batch list, a verdict line) it is one of your question rows, with no reason beyond "a check cannot
  settle it".
  A row whose contract has nothing to take is settled normally instead (Anon, 2026-12-10): it holds nothing, has no
  supply and no users, no live proxy runs its code, and it can spend no allowance, release no escrow and is trusted by no
  other contract, each read at the row's block; its card or removal still says nothing of the fault.
- **Facts come from the tools.** An agent never types an address, an owner or an amount it did not read through the
  gateway; `review.submit` re-runs every check and refuses what does not hold.

## Briefs

Replace ROOT (the absolute path of the clone you work in: sub-agents may start in another folder), ISSUE, 0xADDRESS
and ADDR8 (the address's first 8 hex digits). DIR is `0xADDRESS-ISSUE`, with a `/` in the issue written as `_`
(`first/safe-owner-ecdsa-keys` gives `0xADDRESS-first_safe-owner-ecdsa-keys`).

### AUTHOR

```
# Goal
Review ONE contract of this registry: find out what is true for it, back every sentence with a check that can be re-run, and never guess. Earlier findings were filed in bulk and many are wrong; a wrong card is worse than no card.

# Contract
- Read `review/AUTHOR.md` and follow it exactly, start to end. It names every file you need. Work in ROOT, the registry's root, and open nothing outside it.
- Node reads only through the gateway: `export ETH_RPC_URL=http://127.0.0.1:8546/a-ADDR8`, and every read names the block: `--block 26438999`. No other node address, no traces, no wide log scans.
- One row only. Start no other agents. Write only inside `review/work/out/DIR/`. Do not edit the registry, the dossier or any tool. Do not open any other row's folder.
- When you are not sure of a fact or a judgment: do not guess; say so the way `review/AUTHOR.md` tells you to.
- Stop the moment the acceptance command prints `ACCEPTED`. Final message: at most 6 lines.

# Target
Row KEY = `ISSUE|0xADDRESS`. Your name: `a-ADDR8`. Role: AUTHOR.
Dossier: `review/work/dossier/DIR/`. Your draft: `review/work/out/DIR/draft.json`.

# Acceptance
`uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m review.submit 'ISSUE|0xADDRESS' --who a-ADDR8` prints `ACCEPTED`. Your last message: that line, your verdict in one sentence, and at most three points the reader must look at.
```

### REFUTER (a second refuter of a removal is `r-ADDR8-2`)

```
# Goal
Try to prove ONE card of this registry wrong. Earlier findings were filed in bulk and many are wrong; a wrong card that you let through is the failure.

# Contract
- Read `review/REFUTER.md` and follow it exactly, start to end. Work in ROOT, the registry's root, and open nothing outside it.
- Node reads only through the gateway: `export ETH_RPC_URL=http://127.0.0.1:8546/r-ADDR8`, and every read names the block: `--block 26438999`. No other node address, no traces, no wide log scans.
- One row only. Start no other agents. Write only `review/work/out/DIR/refute.json`. From that folder read only `refuter_input.md`. Do not open any other row's folder.
- Never guess: an attempt you could not make is `could-not-check`.
- Stop the moment the acceptance command prints `ACCEPTED`. Final message: at most 6 lines.

# Target
Row KEY = `ISSUE|0xADDRESS`. Your name: `r-ADDR8`. Role: REFUTER.
What you refute: `review/work/out/DIR/refuter_input.md`. Dossier: `review/work/dossier/DIR/`. Your answer: `review/work/out/DIR/refute.json`.

# Acceptance
`uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m review.refute 'ISSUE|0xADDRESS' --who r-ADDR8` prints `ACCEPTED`. Your last message: that line, your verdict, and each objection in one line.
```

## Files

| Path | What | Committed |
|---|---|---|
| `AUTHOR.md`, `REFUTER.md` | The two agents' instructions | yes |
| `data/rows.jsonl.gz` | The open rows at the hand-over, and from position 20,000 the rows returned on 2026-12-07: each row's old claim (untrusted), old rating, value, family | yes |
| `data/dossiers.jsonl.gz`, `data/decompiled.jsonl.gz` | Their dossiers, built from the study's tables at block 26,438,999, and decompiled code by code hash | yes |
| `data/copies.tsv.gz` | The copies that get a card of their own (`review.rows copies`): address, code family, USD held on 2026-11-20 (`board/value.py export`) | yes |
| `data/runs.tsv.gz` | For every row address of both reviews, what else runs its code at block 26,438,999, from the study's scan (`scan.join` tables and the creations table): proxies pointing at it; of its code family, the other direct copies and those its own deployer made, and the proxies, clones and EIP-7702 accounts that run it; whether its deployer is known. The recipes' in-use questions read it (`review.recipes.run_by`) | yes |
| `data/copies_at_block.tsv.gz` | For the row addresses of the two notice issues, the accounts that run each one's code at block 26,438,999, from the study's scan (`scan.join`'s `proxy_impl`, `const_edges` and `alive`): a proxy and the slot that names the address, or an account whose code delegates to it, with its ETH balance. The `locked` recipe reads it (`review.recipes.runners`) and confirms each at the block | yes |
| `lanes.tsv` | Each lane's queue positions (`who`, `first`, `last`: one inclusive `ord` range per line, several lines per lane). The open rows in no lane are the pool; the lead cuts lanes from it by priority (`review.rows cut`), one per lane task (SWARM.md) | yes |
| `queue.tsv`, `ledger.tsv`, `added.jsonl` | Everything done before the swarm (2026-12-08), and the work of anyone without a lane: the state of every row that left `todo`, every step taken, the rows added in review | yes |
| `state/`, `ledger/`, `added/` | The same for each reader with a lane, one file per lane (`<lane>.tsv`, `<lane>.jsonl`), written only by that lane's reader (`review.rows check`, in CI, refuses anything else) | yes |
| `held/` | The work of rows settled but not filed yet (written by `review.file` and `review.rows save`, each reader for its own rows) | yes |
| `work/` | `state.db`, `dossier/`, `out/` (each row's draft, card, refutation, results), `refute1/`, `sources/`, `gateway/` | no |
| `*.py` | `rows` (the queue), `dossier`, `submit` (author), `refute` (refuter), `sheet` (reader), `file` (filer), `gateway` | yes |

A row's states: `todo`, `taken`, `authored` (the author's draft is accepted), `refuted`, `settled`. The outcomes of
a settled row: `kept`, `re-rated`, `moved`, `removed`, `covered`, `trusted` (a first-study row the owner
took as valid, or a copy of a filed card, without a refuter), `question`.
