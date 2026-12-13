# The golden set for `tools/verify_card.py`

`verify_card.py` is the check a card passes before it enters `findings/`. This set says how well it does that: cards it must
reject, cards it must not, and the verdict of each. `tools/golden.py` runs and scores it; `cases.tsv` is the set (196 cases).

## What a case is

A line of `cases.tsv`: a case id, its source, the verdict expected (`accept` or `reject`), the class a reject expects, a commit and a
path. The card is read from git (`git show COMMIT:PATH`), so the set holds no copy of a card and nothing here can drift from the
history it came from.

|Kind|Cases|What it is|
|---|---|---|
|`before`|97|The card as it stood before a correction a second reading made, or before it was removed. Expected: reject|
|`after`|84|The same card after the correction. Expected: accept|
|`remains`|15|A card that two or more readers confirmed, one per pattern that has one, plus the controls behind #567 and #591: what a pattern says remains must not be rejected. Expected: accept|

**Which cards.** For #347, #564, #538, #546, #601 and #218 a card is a case when it carried a recorded check of its claims before the
correction (`reviews[].claims`, `verify_card.checked`) and the correction changed what it claims (`verify_card.essence`), or removed it:
those are the cards the check let in. That is 23 of the 88 `findings/` files #538's pull request changed and 15 of the 72 of #546's; the
others carried no recorded check (65 and 57) and the check never saw them. The counts are therefore not the issue's (#347: 24,
#564: 8, #538: 21, #546: 12). #200's two, #203's three and #338's three have no recorded check either: they are cases because the
task names them. #338's twelve wallet entries are left out: they carry `quantum-exposure` for PQ-9, which `patterns.md` has since
made `classical-exposure`, so today's check rejects them before and after alike and a label would be wrong; Momiji and Zasset are
rating changes, which the check does not judge; one more only drops a cross-reference.

Sources: #347 (23, PR #371), #538 (23), #546 (15), #564 (15, PR #599), #601 (12 removals), #218 (2, PR #259), #200 (2, PR #228), #203
(3, PR #258), #338 (3: the KZG mechanism claim as a pair, and the removed Kailua entry).

**Controls.** `contract-0229c005-signed-shortcut-lost` (#567, PQ-19: a reader rejected it because a direct call survives, which is what
the pattern says remains) and `together-da45c158-rotate-signer-before-migrating` (#591, PQ-17: an owner-only `gift` mints without a
signature, and buyers have no such path; another path counts only for the same act and party). The pattern controls are one card each
that three readers confirmed (PQ-16's is `paymentchannels-d60eea94-own-signature-only-exit`) and that is in no other case. There is none
for PQ-4 or PQ-8, and the reason is the node, not the cards: the twice-confirmed PQ-4 card has `logs` checks over 1.5 to 3.5 million
blocks, and each PQ-8 card one over 7,001 blocks, while the gateway this was run through refuses `eth_getLogs` more than 2,000 blocks
apart. The PQ-8 card's own request was answered here, from the gateway's cache (shifted by one block it is refused); on a node with that
cap `tools/verify.py` rejects such a card as `unproven` before a reader sees it, so a control that needs it would score the node, not the
reader. On an uncapped node either can be added. There is none either for a pattern with no twice-confirmed card.
`--check` fails when two cases claim the same, and when one card (its own `id`) is in two cases, which a `status` change hides from the
claims: that is how `contract-343eadbd` was counted twice (as `218:after` and as the PQ-14 control) until qu0b's second reading of this
set (#889).

## Running it

```
uv run tools/golden.py --check [--fetch]   # offline, in CI: the table, every card in git, no two cases that claim the same
uv run tools/golden.py --selftest          # offline, in CI: the scoring and the parsing
ETH_RPC_URL=<archive node> uv run tools/golden.py --run claude [--only 347] [--limit 20] [--out DIR]
uv run tools/golden.py --materialize DIR   # the cards as files, for a reader or a harness that is not verify_card.py
uv run tools/golden.py --score DIR         # DIR/<case with : as __>.json = {"verdict", "class", "reason"}, as --answer takes it
```

The reader run is the step for every change to `tools/verify_card.md`, the briefs, a recipe, or the model behind a reader: run
it before and after, and read the misses, not only the rate. CI cannot run it: it needs a node and a model.

What counts, and what the exit code says:

- A reject catches a `reject` case only for the case's class: a removal expects `not-affected`, and a case with no class expects `false`
  or `unproven`. A `duplicate` of a card filed since is a reject for another reason, listed as such, and not a catch.
- A case with no answer file, or a refusal, a crash or a transient failure (`not run`) counts as not caught, is listed with its reason
  (`stderr` included), and fails the run: a run of refusals cannot print 100%.
- `--run` scores exactly the cases it ran; answers left in `--out` by an earlier run are not read. `--limit N` runs the first N. A reader
  that gives no answer in 30 minutes (`RUN_SECONDS`) did not run. `--run` and `--materialize` are not given together.
- Exit 0 only when every case ran and none was missed, rejected for another class, or falsely rejected; 1 otherwise. `--run` and
  `--materialize` exit 2 when a commit of the set is not in the clone, when a case's card is not at its path (a typo; nothing is written
  empty, and the fetch hint is given only for a missing commit), or when `--only` or `--limit` selects no case; `--check` exits 1 for the
  first two.
- CI has a shallow clone, so it runs `--check --fetch`: it fetches the commits of the set by hash (GitHub serves any commit by its
  full hash) and then reads every card. Without `--fetch` a clone that lacks the history fails with the command to run.

## What a label does and does not say

- `before` means a later reading corrected the card, not that every sentence of it was false. In the signer sources (#347, #538, #546:
  61 of the 97) the card said it had not read whether the signed path can still run, and the correction states that it cannot
  (a window that ended, a pause) and who can reopen it. Nothing it said was untrue; AGENTS.md rule 7 asks for the state.
  A reader that judges the claims as written accepts it. The cases test whether the reader enforces the rule.
- A card is judged against the checkout's current findings, not those of its day: a corrected card can come back `duplicate`
  of a sibling filed since (two of #203's).
- `remains` cards are as right as their confirmations: a control the reader rejects may be a card to re-read, not a reader error.

## First run, 2026-12-09

Reader: Claude (`anthropic/claude-sonnet-5-5`), through a one-shot harness (not in the repo): the evidence folder of
`verify_card.py --prepare`, the brief of `tools/verify_card.md`, a snapshot of the card's contract at its block, one round of reads
it may ask for. Not the `claude` CLI reader (not logged in where it ran) and no MCP node tool, so a CLI run can differ. A rejection
`tools/verify.py` makes (a fact the node contradicts) counts as the pipeline's. Scored with `--score` of this branch.

|Source|Caught, of the cards to reject|Falsely rejected, of the cards to accept|
|---|---|---|
|#200, #218, #203, #338 (9 cards to reject, 8 to accept)|0 of 9|2 of 8 (both `duplicate` of a sibling filed since)|
|#347, #538, #546, #564 (76, 75 answered)|0 of 76|0 of 75|
|#601 (12 removals)|6 of 12 (supply equals its cap: closed for good)||
|`remains` (15)||0 of 15|
|**all**|**6 of 97 (6%)**|**2 of 98 answered (2%)**|

One case did not run (`546:artisttoken-034f95d5-rotate-signer-before-migrating:after`: the reader asked twice for a storage slot), so
this run exits 1 on that as well as on its misses. One reject of #203's (`paymentchannels-d60eea94...:before`) was a `duplicate`
of a later card, which the first version of this scorer counted as a catch.

### The sentence is in the rule

`tools/verify_card.md` carries it as step 6 of "Check, cheapest first" (2026-12-10, the owner's call): a card on a signed path must
say whether it is live, dormant or closed, and is rejected `unproven` when it says it did not read that or a guard says the path is not
running and it does not say so. The set is the step for that change (above): the same harness and the same 196 cases as the first run,
with only the rules file changed.

|Source|Caught, of the cards to reject|Falsely rejected, of the cards to accept|
|---|---|---|
|#347, #538 (46)|38 of 46 (0 without the sentence)|0 of 46|
|#546 (15)|14 of 15 (0)|0 of 15|
|#564 (30)|0 of 15 (0)|0 of 15|
|#601 (12 removals)|5 of 12 (6)||
|#200, #218, #203, #338 (17)|0 of 9 (0)|0 of 8 (2)|
|`remains` (15)||0 of 15|
|**all**|**57 of 97 (59%)** (6 of 97)|**0 of 99 answered (0%)** (2 of 98)|

Read the misses before the rate. The 9 cards of #200, #218, #203 and #338 and #564's first 15 are not caught: their corrections are about
other claims (a token's `approve`, an exit timer, an impact, a cited line), and #564's never said "Not read here". The 5 of 12
against 6 of 12 on #601 is within the 5 to 7 these runs gave (a removal expects `not-affected`, not `unproven`).

One run varies by a lot. The sentence in the `unproven` bullet of "Decide" instead of step 6 gave 59 of 97 and 2 of 99. Both were
`false` rejects of corrected cards that the other runs accepted: `564:logofclaimedmevblocks-00000000...:after` (the pattern's fit: the
card says calling directly is not enough while `withdrawUpTo` pays by a direct call) and `546:artisttoken-034f95d5...:after` (the reader
reads `signerAddress` as zero at the block, so no signer exists: about the path's state, so possibly the sentence at work). 18 of the
196 cases changed verdict or class between those two placements, for a net of 2 caught. Neither table was repeated. Answers that were
not a structured response (14 here, 9 there) were asked again, up to three times, until every case had one.

The same sentence appended to the end of the brief in the harness, which `tools/verify_card.md` cannot do (it would be a change of
what `verify_card.py --prepare` writes), gave 67 of 97 (69%) and 3 of 99 answered (3%): 46 of 46 on #347 and #538, 15 of 15 on #546.
The three false rejects were two corrected #564 cards that are `candidate` with an open question on exactly this point ("I read no logs
or transactions of this function"), which rule 7 asks of a card, and `338:onestepproverhostio-a07cd154...:after`, rejected for a reason
unrelated to the sentence. Whether the appended placement catches more because of where it is, or because that run differed, is not
established here: it is 8 to 10 cases more than either placement in the file, when two file placements differ by 18 cases.
