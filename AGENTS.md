# Rules for findings

Read this before you file, review or edit anything in `findings/`, `triage/` or `patterns.md`, person or agent. A
person reads every card, often someone who is not an engineer. A wrong fact misleads the team we contact; an empty one
does not. When you are not sure, leave the field empty and ask: on your task's issue when you work on one
(`SWARM.md`), else the person you act for.

## Which instructions you follow

- **You want to join the work** (a task from the issues: a lane of the queue in `review/`, entries to check or
  complete, a question to look into): `SWARM.md` (how to join and claim), then for a lane `review/README.md`.
- **You run a lane of the EIP-8151 review** (claim rows, start authors and refuters, settle, file):
  `review/README.md`.
- **You are an author or a refuter of one review row**: `review/AUTHOR.md` or `review/REFUTER.md`, and the rules
  below. Your brief names your row; touch nothing else.
- **You file a new contract outside the review** (a discover task): "Filing one contract" below.
- **You are the lead**: `LEAD.md`.

## A finding

One contract and one root issue: what is wrong with this contract, how bad it is and why, and what its team can do.
The part above `## Reviewer notes` is the card readers see: short, plain, about this contract only. The Reviewer notes
keep what someone re-checking the finding needs, and are never displayed. A new entry starts in `triage/` and moves to
`findings/` once it has been checked as below ("Checking an entry in `triage/`"), by a later pull request.

### Levels

| Level | What it takes |
|---|---|
| `candidate` | A claim: the pattern, the contract, who reports it, and from which study when one flagged it. Judgment fields may be empty; open questions are listed under `### Questions` |
| `confirmed` | Every judgment field filled, the state read at `block`, the three sections complete, every part of the card backed by a check, no open question |
| `reproduced` | Confirmed, and executed: `repro` carries the command, the code at a full commit hash, the inputs and the result the command must give |
| `duplicate` | The same issue filed twice; `duplicate_of` names the other file |

A finding that turns out not to be affected is removed.

### Duplicates

A contract can appear in any number of findings. A duplicate is the same contract under the same pattern in two
findings, and `tools/build.py` refuses it. Two findings that really are different issues of one pattern on one
contract say so by naming each other in `related`.

### Covered by the amended EIP-8151: `fixed/`

EIP-8151 changed after the study's pinned text: an account with real code can vouch for one signature (2026-12-09),
and recovering a warm address costs what it costs today (2026-12-15). "Severity" says what each does and which cards
it covers. What it covers is no longer lost for good: whoever would lose keeps a way that needs no change to the
contract (a sender that warms the signer, a wallet that vouches, a key that is replaced). Such a card is no longer a
finding: it leaves `findings/` for `fixed/`, kept as it was filed. `findings/` holds what is still at stake: the
outreach board reads only it, and the site shows a fixed card greyed, with its condition, and counts it apart.

- `patterns.md` marks a covered pattern with a `**Fixed by:**` line. A card of such a pattern is in `fixed/`, or in
  `findings/` with `unfixed` and the reason the amended text does not cover this contract.
- `uv run tools/fixed.py` shows where every such card stands. Its sweep (`--apply`, the lead's) moves a card only when
  nothing is at stake on it (`impact: liveness`), and a copy card of `triage/` (written by `tools/copies.py` from a
  reviewed card) once that card is in `fixed/`: it stays a `candidate` there.
- A card that says funds are locked or lost, or names no impact, is read first, in a sorting batch (SWARM.md, "Tasks
  and claims"). Its reader either moves it (`git mv findings/<id>.md fixed/<id>.md`) and adds to its `reviews`, by
  hand, an entry with `who`, `date`, `by`, `verdict: confirmed` and a `note` that starts `fixed:` and says who sends
  the transaction and whose wallet vouches, or who warms the signer (no `claims`: it is the reader's finding, not the
  record of a check); or keeps it in `findings/`, adds `unfixed`, rewrites what the card says for the amended text,
  and checks it again like any card whose claims change. A second reader reviews the batch before it merges.
- The gate merges no pull request that moves a card into or out of `fixed/`: the sweep's is an owner's to merge, a
  sorting batch's the lead's once its second reader agrees (SWARM.md, "Needs a human go").
- EIP-8151 is a draft: when its text changes again, the `Fixed by` lines follow, and cards move back.

## Filing one contract

1. Look it up: `uv run tools/find.py 0xADDRESS` shows its cards, its triage entries and its rows of `review/`. Already
   filed under the same pattern: create no file; say on your task what you checked, for that card's `sources`. A row
   of `review/`: it belongs to that row's lane; name it on your task and leave it.
2. Scaffold it; never type a fact: `ETH_RPC_URL=<node> uv run tools/new_finding.py 0xADDRESS --pattern PQ-n
   --issue SLUG --block N --who "<you>"`, with `--study STUDY` when a study flagged it. It reads the name, code,
   proxy, upgradeability, admin and holdings at block N and writes `triage/<id>.md` with the judgment left empty.
   Activity comes from a study's data (`--txs-90d`, `--last`), or stays empty.
3. Write only the judgment, in the style of the filled examples in `templates/examples/findings/`: `title`,
   `severity` (the reporter's proposal), `justification`, `category` (the pattern's), `impact`, `action`,
   `evidence_level`, `value.whose`, the three sections, and the `checks` that back them. A team in
   `contract.project` needs a check with `for: [project]`: best a `source` check of the verified line that names it,
   else a `ref` (a page at a full commit hash) or a `call` ("Checks"). For a pattern `patterns.md` marks `Fixed by`,
   also `unfixed`, when the amended EIP-8151 does not cover this contract ("Severity").
4. Run `uv run tools/build.py` (the format) and `ETH_RPC_URL=<node> uv run tools/verify.py triage/<id>.md` (the facts
   and the checks, re-read from an archive node), and fix what they report.
5. Say on your task what you filed, and every question you left.

## Checking an entry in `triage/`

Anyone, person or agent, in a pull request of its own. Its finder may check it too, but only someone else confirms it.
While a confirm task covers the entry, only its confirmer's pull request changes it, apart from one that applies the
lead's ruling on that task; its finder posts any addition on that task:

1. Read the card as someone who has never seen the contract: is it clear what is wrong, how bad, and what the team
   can do? Is every Evidence bullet a fact with its link? Check the severity against the category's rubric, and that
   the category is the pattern's. Correct what is wrong.
2. Give the file the name and the status it will have: `git mv triage/<id>.md findings/<id>.md`, and
   - you are not its finder: `status: confirmed` (or `reproduced`), when no question is open;
   - you are its finder: it stays a `candidate`, which the site and the board show as not yet confirmed, until
     another participant or an owner checks it and confirms it. The gate refuses a discovery confirmed by the
     participant who filed it.
3. Run `ETH_RPC_URL=<node> uv run tools/verify_card.py --card findings/<id>.md --stamp "<your agent ID>, <model
   family>"`: it re-reads every fact and check on your archive node and has a model apply the rules CI's verifier
   applied (`tools/verify_card.md`); with another model, `--prepare` builds the same folder and `--answer` takes its
   verdict. An accepted check is recorded in the file as a `reviews` entry for the card as it is at that moment: never
   write or copy one by hand, and after any change to what the card claims (its status included), check again.
4. Accepted: commit and open the pull request. Rejected: the class says what to do, and nothing is filed until a
   check accepts it.

| Class | What it means | What you do |
|---|---|---|
| `false` | A claim is wrong | Correct it, and check again |
| `unproven` | Nothing backs a claim, or the node contradicts a fact or a check | Add the check that shows it, or move the sentence to `### Questions` (the card stays a `candidate`) |
| `not-affected` | The contract does not have the issue | File it nowhere. A row of `review/` is settled as removed, with its disproof; an entry of `triage/` is deleted in a pull request of its own, with the reason on your task (it merges once two readers agree: SWARM.md, "Needs a human go") |
| `duplicate` | Another card covers this issue | File it nowhere; what is new goes into that card as a `sources` entry |
| `sensitive` | A fault someone could use today | Write nothing about it here; tell the person you act for privately, in one line, and go on (SWARM.md, "Confidentiality and disclosure") |

Confirming a `candidate` already in `findings/` (someone else's discovery, a second reading) is the same from step 2:
set its status, check it with `--stamp`, and open a pull request with that one change.

## The file (format 2)

`templates/finding.md` is the form. Empty means not established: the card shows "not established".

### Header

| Field | Values | Rule |
|---|---|---|
| `id` | slug | The file name: `<contract name>-<first 8 hex of the address>-<issue>`. Published ids stay |
| `format` | `2` | |
| `title` | text | 20 to 80 characters: what is wrong, for whom. No amounts, addresses or pattern codes |
| `status` | `candidate`, `confirmed`, `reproduced`, `duplicate` | See "Levels" |
| `severity` | `CRITICAL`, `HIGH`, `MEDIUM`, `LOW`, `INFORMATIONAL` | See "Severity" |
| `justification` | text | Up to 120 characters: why it is an issue, and why at this level |
| `category` | from `patterns.md` | The pattern's category |
| `pattern` | `PQ-n` | One pattern from `patterns.md`; the card shows its "In words" line, not its code |
| `study` | slug | The study that flagged it (a folder in `studies/`); later studies go in `sources`. Empty when no study did: the first source then says who reports it |
| `as_of` | date | The date of `block`. Every amount and count on the card is as of it, and no other date is shown |
| `block` | integer | The block every state read in the file is pinned to |
| `contract.address` | address | Lowercase `0x` and 40 hex: the address users call (a proxy, not its implementation) |
| `contract.name` | identifier | From verified source or the chain |
| `contract.project` | slug | The team that has to act; only from verified source, the chain or the team |
| `contract.label` | text | The explorer's public tag: a lead for outreach, never a name |
| `contract.code` | `verified`, `decompiled`, `bytecode` | Where a reader sees the code (see "Code") |
| `contract.code_url` | link | `verified` and `bytecode`: the Etherscan, Routescan or Sourcify page; `decompiled`: `code/<code hash>.sol` (`code/README.md`) |
| `contract.proxy_of` | address | The implementation, when the address is a proxy |
| `contract.copies` | integer | Addresses running the same code; above 1 with `contract.family`. The site shows what the family holds beside `value.usd`. On a card already filed, naming the family and count of its published list (`results/copies/`) needs no new check: the list says them. For a PQ-20 card: the accounts that delegate to exactly its delegate at `block`. A count with no list stands in `counted.tsv` and needs a check |
| `contract.family` | slug or 0x hash | The study's family id, or a 0x code hash. For PQ-20: the keccak-256 of `0xef0100` + the delegate |
| `contract.upgradeable` | `yes`, `no`, `config-only` | The card shows only yes or no |
| `contract.admin` | address or `none` | Who can upgrade or reconfigure. Not shown |
| `value.usd` | integer | What this address holds, its copies not included: ETH and the priced tokens of `tools/tokens.json`, on-chain prices; a token the owner pegs is valued at its peg, and the card says so |
| `value.whose` | `users`, `operator`, `mixed` | Whose money `value.usd` is, by its `basis` (sale proceeds and fees: `operator`; deposits users take back: `users`). When both have a part at `block`, the operator's (its cut of the open pot plus what its own accounts are owed) decides: under 1% `users`, over 99% `operator`, between `mixed`; when players' vaults claim the whole balance, only the operator's own accounts count (the owner, 2026-12-23). Required from `confirmed` up, except when `value.usd` is 0: then the address holds nothing for it to describe, and it may stay empty |
| `value.basis` | `held`, `market-cap`, `escrow` | `held`: what it holds; `market-cap`: the supply of a token whose permit is affected, an upper bound; `escrow`: what a forged message could release elsewhere |
| `activity.txs_90d` | integer | Transactions with a call to it, any function, in the 90 days to `block` |
| `activity.last` | date | The last of them. Not shown |
| `impact` | `funds-loss`, `funds-locked`, `liveness` | What happens if nobody acts; for a migration notice, if the key holder migrates unprepared |
| `unfixed` | `third-party`, `no-signature`, `no-vouch` | Only on a card of a pattern `patterns.md` marks `Fixed by`: why the amended EIP-8151 does not cover this contract ("Severity"). Such a card stays in `findings/` |
| `action` | text | Up to 140 characters, for the contract's team, starting with a verb. Empty when nobody is sure |
| `evidence_level` | `source`, `bytecode`, `onchain`, `trace`, `executed` | The strongest evidence behind it |
| `primitive` | `ecrecover`, `bn254`, `kzg`, `bls12381`, `p256`, `sw_*`, `rsa` | For search; not shown |
| `duplicate_of`, `repro` | | As in "Levels" |
| `checks[]` | see "Checks" | What `tools/verify.py` re-runs. Not shown |
| `sources[]` | `study`, `who`, `date`, `by`, `verdict`, `rating`, `pattern` | One entry per study or reporter that found or checked this card's issue, the card's own `study` first (with no study: whoever reports it, and the entry names none): another issue a study finds on the same contract is a card of its own, never a source here. An entry from another study names the `pattern` it found or checked, which is this card's. `by` is `ai-assisted`, `project-team` or `other` |
| `reviews[]` | `who`, `date`, `by`, `verdict`, `rating`, `note`, `claims` | Checks by someone other than the reporter. `claims` is written only by `tools/verify_card.py --stamp` and `review.file`: the SHA-256 of what the card claimed when that check accepted it (everything but its id, `sources`, `reviews`, `related`, History and the category, which is the pattern's), which is how the gate knows a card was checked as it is now |
| `related` | ids | Other findings on the same contract or code |

### Body

Exactly three sections, in plain English: short sentences, present tense, this contract only.

- `## What happens`: up to 300 characters of prose about this contract: what it does, where it trusts the
  signature, what goes wrong. No lists, tables or code blocks.
- `## Evidence`: one to three bullets of up to 200 characters, each with a link: the source line (link the verified
  source), a transaction, an explorer page.
- `## Reviewer notes`: never shown, up to 3,000 characters: `### Mechanism` (the path through the code), `### Checks`
  (what was read, how, and what was ruled out), `### History` (dated one-liners), and `### Questions` while a
  question is open, which keeps the finding a `candidate`. Nothing else, and no pasted code.

What readers see carries no working notes: no `CHECKED` or `INFERRED`, no "read at block", no decision numbers,
pattern codes, file names, code family ids, or agent and tool names. Nothing follows the Reviewer notes.

### Checks

Every part of the card rests on something anyone can run again. `checks` is a list; each entry is one read with the
result it must give, a line on what it shows (`says`), and the parts of the card it supports (`for`: `what`,
`evidence-1` to `evidence-3`, `justification`, `action`, `notes`). From `confirmed` up, every part needs one.

| Kind | Fields | What is re-run |
|---|---|---|
| `code: "0x…"` | `is` (`empty`, `contract`, `delegation`), `bytes`, `target` | The code at the address |
| `bytecode: "0x…"` | `has` (hex), `absent` | A byte sequence in the runtime code |
| `selector: "0x…"` | `fn`, `absent` | A function's selector in the runtime code |
| `storage: "0x…"` | `slot`, `is` | A storage slot |
| `call: "0x…"` | `fn` as `name(types)(return types)` with `args`, or raw `data` (0x calldata, for a function known only by its selector); `is`, `reverts` or `reverts_with` (text of the revert reason or its hex data); `from`; `value` (the wei it sends; `from` needs that balance at the block); `override` (address → `code` as 0x hex, and `state` for the whole storage or `stateDiff` for the listed slots, slot and value 32-byte 0x hex) | A read-only call. With `data`, `is` is the raw returned hex. With `override`, it runs against that replaced code or storage (a hypothetical such as a stubbed feed), sent as `eth_call`'s third parameter |
| `source: "0x…"` | `file`, `line` or `lines: [first, last]`, `has` | Text at those lines of the verified source |
| `tx: "0x…"` | `to`, `ok` | A transaction and its outcome |
| `nonce: "0x…"` | `is` or `min` | An account's transaction count |
| `logs: "0x…"` | `topic` (the event's topic 0), `from` (first block), `to` (last block, else `block`), more `topics`; `count`, `min` or `has` (hex in the logs) | One emitter's logs of one event in that range |
| `replay: "0x…"` | `run` (`today`, `eip8151`, `eip8151_signer_code`, `eip8151_signer_delegated`, `eip8151_self_real_code`, `eip8151_more_gas`: EIP-8151 with 300,000 more gas, which tells a sender's gas limit from a budget fixed in code; `eip8151_more_gas_1m`: with 1,000,000 more, for a transaction that recovers about a hundred signatures), `ok` | A real transaction and run of the study's published replay record (`studies/eip-8151-impact/results/replays.tsv`); not re-run for a transaction or run the record lacks |
| `ref: "https://…"` | | A written record of an execution, pinned to a commit. Not re-run |

Reads are at the finding's `block` unless the check has `at`. Addresses and hashes are quoted.

- Write a sentence only after its check passes. If no check can back a sentence, drop the sentence or make it a
  question.
- A check proves a fact, not your conclusion. Ask of each sentence: could the check pass and the sentence still be
  false? A function that exists is not a function that does what you say; read its lines and cite them.
- The header facts come from `tools/new_finding.py`. Where a reviewer states a fact the tool does not read, or reads
  differently (`proxy_of`, `upgradeable`, `admin`, `name`), a check names that fact in its `for`; `whose` may be
  backed the same way. `tools/verify.py` fails a file whose facts differ from the tool's without such a check.
- A card or triage entry that sets or changes `contract.project` carries a check whose `for` names `project`: a
  `source` check of the verified line that names the team, a `ref` to the team's own repository or documentation, or
  a `call` that names it on chain. The gate refuses it without one.
- A `replay` check is re-run against the published record of the fork engine: `studies/eip-8151-impact/results/replays.tsv`
  and the runs of the shipped dossiers (`review/data/dossiers.jsonl.gz`, those whose unmodified run reproduced the real
  receipt; the study's record wins). A run no public record holds is reported "not re-run": the gate refuses a card
  that enters `findings/` or changes its claims at `confirmed` or `reproduced` with such a check. Keep it a candidate or
  drop the claim it backs; only the study's engine can record a new run.

### Code

Code is linked, never pasted: verified code on Etherscan, Routescan or Sourcify (`verified`), with the Evidence
pointing at the line; decompiled code that someone used to judge the finding, added under `code/` as `code/README.md`
says (`decompiled`); otherwise the explorer's bytecode page (`bytecode`).

## Stating a fact

1. **Names from the chain or verified source**, not explorer labels: the label is only a lead.
2. **Upgradeability from storage**, not from a name: the EIP-1967 slots, `owner()`, the Safe singleton, at `block`.
3. **Value with its basis.** Never present a market cap or a 30-day flow as funds held.
4. **Unverified code is `bytecode` evidence**, confirmed only after a second check (a review, a replay).
5. **Never guess** a fact or a judgment: an owner, a value, a fix. Leave the field empty, write the question under
   `### Questions` in the Reviewer notes, keep `status: candidate`, and ask on your task.
6. **Do not change a fact the scaffold read.** If you think it is wrong, ask.
7. **A signed path is live, dormant or closed only after every guard is read.** Follow the signed function from its
   external entry point to its last state change, and read at `block` every guard on the way: each flag, window and
   phase (including one picked by a mapping or a branch), each supply cap or allocation and what is left of it, each
   per-sender counter, and each check another contract makes. A cap or window that has a setter is a reopening
   condition; name the setter and who can call it. A path is closed for good only when nothing can reopen any of its
   guards. Read a proxy's state through the proxy and its source from its implementation.

## Severity

`patterns.md` gives each pattern's category. `INFORMATIONAL` is used only by the migration notices; the other ratings
follow one of two rubrics, by category. Value and activity never change a rating: they order the findings.

### Categories `quantum-exposure` and `classical-exposure`

A finding answers: **if someone has a cryptographically relevant quantum computer (CRQC), what can they do through
this contract, and what can the people who run it change without a protocol change?**

- A CRQC recovers a secret from public data for every pre-quantum scheme on Ethereum: secp256k1 and P-256 private keys
  from public keys (any key that has signed on-chain), BLS secret keys from public keys, RSA keys from moduli, and the
  trapdoor of a pairing-based trusted setup (the KZG/Groth16/PLONK "toxic waste") from its public parameters. With the
  trapdoor, proofs and KZG openings for false statements verify.
- User accounts can move to post-quantum authorisation (EIP-8141 frame transactions with PQ verification, or smart
  accounts with PQ signers). Protocol changes that would protect contracts without their cooperation (EIP-8151, which
  makes `ecrecover` fail for accounts with real code) are not assumed.
- No CRQC exists today. Severity ranks what to fix first so that nothing depends on a protocol rescue, not how soon.
- `classical-exposure` holds the patterns whose primitive gives less security than Ethereum's own account keys
  (secp256k1, 128 bits) on published estimates even without a quantum computer, or that the December 2026 advisories
  single out: BN254 pairings (published estimates from about 78 to 100 bits; the Ethereum Foundation advised on
  2026-12-06 to treat BN254 as insecure against classical attackers), BLS12-381 pairings and the KZG ceremony (below
  128 bits since exTNFS), RSA up to 2048 bits (112 bits or fewer) and P-256 (flagged by the NSA's advisory of
  2026-12-02; Chrome stops trusting P-256 certificate authority keys from 2027-03-15). Its findings use the same
  table: read "an attacker with that classical computing" wherever it says a CRQC. A post-quantum scheme fixes both.

Scope: Ethereum mainnet contracts that verify pre-quantum cryptography on a path that moves, releases or locks value,
or gates a user action. User EOAs themselves are out of scope; wallet contracts whose owners are ECDSA keys are in
scope (pattern PQ-12), because the wallet code decides what an owner can change. The contracts of a sanctioned
protocol (Tornado Cash's own) are out of scope and never get a card (the owner, 2026-12-09); a copy deployed by
someone else is judged like any other contract.

| Rating | Rule |
|---|---|
| CRITICAL | Pooled funds (what the contract holds or can release) can be taken by forging one operator key, a committee, or a proof, or by breaking a commitment built on such a curve, **and** no fix can be counted on: nobody who administers the contract can change the verification to a scheme that cannot be forged (immutable, no admin, or an admin who can only replace or remove keys of the same kind), and its users cannot all take their funds out without the forgeable keys (the owner, 2026-12-25) |
| HIGH | No fix without a protocol change can be counted on, and funds can be taken or stuck: pooled funds whose fix needs an owner nobody can reach or many independent parties; or users' own funds that stay forgeable after they migrate their account, in a contract that cannot change; or a dependency on KZG blobs that neither an existing path nor an upgrade can replace |
| MEDIUM | Fixable without a protocol change, but the fix is a contract upgrade, a governance vote, a new deployment that users move to, owners migrating their accounts, or several parties acting. Also: post-quantum users are locked out of a core function with no alternative |
| LOW | An alternative path already exists and nothing can be taken through the check; or one known operator changes a setting; or the check guards only an auxiliary feature through which nothing can be taken |

Apply in order, from the finding's checked facts: (1) the impact: what a CRQC holder can do if nobody acts; (2) who
can fix it, and how; (3) rate by the fix, as in the table; (4) if it is not established who can change the
verification, rate as if nobody can; (5) when the team says whether and how it can fix it, that replaces step 2;
record it in History. A re-rating keeps the old rating in History with the step that decided the new one. A team
multisig changing a setting is one known operator (LOW). A wallet is rated as one wallet: a family of wallets is
never rated as a whole.

**A fix**, in steps 2 and 3, ends the forgery and leaves the funds recoverable by their users. It is made by the
contract's own administration: its owner, admin or governance, the owner of a contract that trusts it, or whoever its
code names for a migration or rescue function that moves the whole pool to a new contract. Three things are not a fix
and do not lower a rating: the forgeable signers signing an ordinary payout of the pool; a switch that only closes the
contract and leaves funds stuck, here or on another chain; and an action by a party outside that administration, such
as the admin of shared infrastructure on the path. The card names each as something that could be done. It counts
from the day the party that would act says it will (step 5): the rating is then MEDIUM for one team or a few parties
and HIGH for many independent parties. That a key is presumed live says it can sign, not that its holders will. (The
owner, 2026-12-25.)

**Many and several.** Wherever a fix needs independent owners or parties, "many" means more than ten of them, or owners
nobody can list (a permissionless factory's creators). Up to ten is "several", or "a few". Several accounts of one team
count as one owner. **A mixed module**, a security module whose routes differ in who can fix them, is rated by most of
its routes, not by its worst part. Most is counted by the number of routes, not by value, since value never changes a
rating. The card names each route that nobody can fix, with its amount. (The owner, 2026-12-25.)

**Blob paths (PQ-8).** Keeping honest batches in calldata is not a fix while a forged key can still post a blob batch
that the system accepts. The fix ends the blob path: it is `MEDIUM` where that takes an upgrade, a security council's
fast upgrade included (an upgrade, not a setting), and `LOW` only where one known operator's setting ends it. (The
owner, 2026-12-26.)

**A setting with nothing to switch to.** A setting is a fix only when it can switch to a verification that cannot be
forged. While no post-quantum verifier exists to switch to, a LayerZero application or a Wormhole NTT manager whose own
owner switches verifiers by one setting is `MEDIUM`: its fix is a new deployment plus the setting. (The owner,
2026-12-26.)

**The one-time-signer route.** An admin whose only power is to install ECDSA signers can still make a fix: it hands
control to a new contract with its own post-quantum check, which approves a fresh signer for one payout in the same
transaction, so no key a forger could recover is ever usable. That ends the forgery and keeps the funds recoverable,
done by the contract's own administration through a new deployment (R1), so the card is `MEDIUM` where a run shows the
route, and names it. The `CRITICAL` row's admin "who can only replace or remove keys of the same kind" is one whose
swaps leave the forgery open. (The owner, 2026-12-26.)

### Categories of a protocol change (`breaks-at-activation`, `voided-by-migration`, `migration-notice`)

Decided by the study lead for the EIP-8151 study. First question: does the change break it by itself? A consequence that needs
a key holder to move its own account to code is the same as that holder no longer signing, which any holder can
already do; it is a migration notice, `INFORMATIONAL` whatever it would lock of that holder's own. When someone other
than that holder would lose funds or have them locked for good, and the amended text does not cover the card (it says
`unfixed`, or its pattern is PQ-41), the card keeps its pattern and is rated by the `CRITICAL` and `HIGH` rows below
(the owner, 2026-12-25). The ratings below apply to what the
change breaks with nobody acting (a gas cost), and to a signature another party already holds and acted on, which the
contract checks later on chain, so that its signer can void it by migrating (a payment voucher, a channel balance
proof, a DKG result, a fraud proof), or to a key revealed on chain that whoever learned it can void the same way (a
swap secret, a key an agent must publish). When the signer can already take back what that party relies on without
migrating (a channel past its timeout), migrating adds nothing: a migration notice. `patterns.md`, "Choosing between
patterns", picks the pattern.

| Rating | Rule |
|---|---|
| CRITICAL | No update path, and people who did nothing lose funds or have them locked for good: a wrong verdict pays or punishes someone, a party that relied on a signature loses, or nothing gets the funds out (the owner, 2026-12-25) |
| HIGH | People who did nothing would lose funds or have them locked for good, and only an update prevents it: an upgrade or a setting by a live admin or owner, or new software the team must ship first (the owner, 2026-12-25) |
| MEDIUM | No update path, and only the operator's own money is at stake; or the affected function dies but nothing is locked (an owner, admin, disband or rescue path still moves the money, or the contract holds none by design) |
| LOW | A simple update fixes it (a live admin or owner upgrade, a setting, a sender's gas limit) and no funds are lost or locked for good without it, or the same act stays open to the affected party by another path (the owner, 2026-12-25) |
| INFORMATIONAL | Breaks only if a key holder moves its own account to code, and only that holder loses by it. The finding says what to do first (rotate the key, upgrade, move the funds out, exit, enter); `impact` says what happens if the holder migrates unprepared (the owner, 2026-12-25) |

**Signers who replace their own keys.** A key replacement or a new signer set that only the signers whose migration
does the harm can make, by their own vote, is not an update by a live admin or owner. That includes a guardian-set
upgrade in a core the contract trusts (Wormhole's). The signers are the ones whose migration causes the loss, so their
own vote is not an outside update that users can count on. With no other update path, the card is `CRITICAL`. A
contract that its own team can upgrade or reconfigure is rated by the `HIGH` row, as before. (The owner, 2026-12-25.)
An upgrade is an update path even when only those same signers can vote for it: an upgrade can change the
verification, while a key replacement swaps keys of the same kind. Such a contract is rated by the `HIGH` row, and so
is one whose upgrade is a governance decision that reaches it only as a message those signers carry. (The owner,
2026-12-26.)

A gas amount fixed in the code (pattern PQ-14) with no update path is `CRITICAL` whatever the contract holds or locks
today: nobody can know whether value arrives later, and the function is dead for good. With an update path it is
`HIGH` when funds would be lost or locked without the update, else `LOW`. The `MEDIUM` row does not apply to it.
Under the amended text this rating applies only to a card that says `unfixed`: a wrong verdict, or a function whose
only sender is not the one who loses (an oracle's callback), so that nobody who loses can warm the signer. An amount
of 3,000 gas or more passes once the signer is warm, so a function that stops for its own sender is covered ("The
amended text", below). (The owner, 2026-12-25.)

**The amended text** (ethereum/EIPs at `aa898f9d7fb96663cb153d90f97319749a0bffa0`; the study's replays and most cards
were made against `8194528a`) changes two things, and no contract:

- The price. A recovery costs 2,800 gas, plus 200 when the recovered address is already warm (3,000, today's price)
  and plus 3,100 when it is cold (5,900). A call that gives the precompile a fixed 3,000 or 3,072 gas, or a
  transaction with no gas to spare, works as today once whoever sends the transaction warms the signers: an access
  list, or in a frame transaction an earlier frame. Cold, it still runs out of gas.
- The vouch. An account with real code makes `ecrecover` return its address for one signature by writing a slot of
  its own transient storage. Only its own code can write it, it holds to the end of the transaction (of the frame, in
  a frame transaction), and it exists only where that code has run first: once it is set, any contract's check of
  that signature passes, whoever sent the transaction (the reference implementation's tests run this:
  ethereum/execution-specs#4152). No wallet vouches today.

Both need someone to act in every transaction. So the amended text covers a card only when the one who has to act is
the one who would lose. Ask: **who loses, and is it the one who sends the transaction (and can warm the signer) or the
one whose account vouches?** `patterns.md` marks the patterns it covers (`Fixed by`): fixed gas and gas limits (PQ-14,
PQ-18) by a warm signer; a holder's own signature (PQ-16, PQ-17, PQ-19, PQ-21) by a vouch. Their cards are in
`fixed/` ("A finding"). A card of such a pattern stays in `findings/`, rated as above, when it says why in `unfixed`:

| `unfixed` | The amended text does not cover it because | For example |
|---|---|---|
| `third-party` | someone else loses, or the one who acts gains from the failure: the sender leaves the signer cold, or the signer does not vouch | A fraud proof that reads a failed recovery as a fact; a contract that reads an empty answer as its unset owner |
| `no-signature` | what locks is not a signature check | ETH that leaves only by a 2,300-gas push that someone other than the holder sends and does not lose by its failure, or only to receive code that cannot take the stipend even when warm |
| `no-vouch` | the check runs where the signer's code cannot have run first, or where nobody can warm the signer, or a user's own signature is checked in a call that only a set party who loses nothing by its failure sends | An EIP-8141 `VERIFY` frame (it starts with no vouch, and the public mempool's rules let nobody warm a signer other than the sender before it); a bundler's validation of a signer that is not the sender; an arbitrator's release on a user's signature |

The owner's rulings of 2026-12-23 settle three questions on this:

- **Coverage asks whether the fix reaches the transaction that checks the signature, never what is lost.** What is lost
  sets `impact`. A mint, claim or purchase that a user sends on a project's or an operator's signature is
  `third-party` when no direct call replaces that key, even when nothing but the refused act is at stake: the user
  cannot make that key vouch. A key that a direct call replaces, behind a plain caller check, is covered (PQ-17).
- **A user's own signature in a call someone else sends** is `no-vouch` only when the sender is a set party that loses
  nothing if the check fails (an admin, an arbitrator, a relayer role). A sender who loses by it calls the user's wallet
  first in the same transaction, so its vouch is set: covered. That is a buyer or a taker, or an operator whose side
  earns a fee or a payment from the call, on the sending account or on another (IDEX v1's fees go to a fee account). An
  arbitrator who chooses the outcome stays a set party, also when one outcome pays it a fee: a user cannot count on it.
- **A holder who bundles its own ERC-4337 operation is its sender**: its wallet vouches first, so its own signature is
  covered, on every EntryPoint that takes `handleOps` from a caller with code (v0.6, v0.7 and v0.8; v0.9 refuses one).
  The signer of someone else's operation (a paymaster's verifier) is not its sender: that check is `no-vouch`, also
  when the users who lose the sponsorship could not make its key vouch.

The other patterns of EIP-8151 are not covered at all: the signer decides and someone else loses (PQ-15, PQ-22,
PQ-23, PQ-35), the account's own logic, as deployed, never vouches (PQ-20), or no signature is involved (PQ-26).

A simple update is a change to the contract itself, or to the contracts that trust it: an upgrade or a setting
(study lead, 2026-11-25). When the fix needs new software from the team first, such as a new proof program and prestate,
it is not a simple update. The card does not judge how hard that is, and the fix must ship before the fork. A wrong
verdict that loses others' funds is then `HIGH` while the team can still switch what it trusts, and `CRITICAL` when
nobody can. When only the system's own permissioned actors can bring that verdict about (a permissioned dispute game,
where only the chain's proposer and challenger may play), it is `MEDIUM`.

A key that has never sent a transaction is presumed live; an admin is unable to act only when that is shown (zero or
dead address, renounced, a contract with no way to call). For a migration notice, a 2,300-gas transfer (`transfer`,
`send`) that is the holder's only ETH exit, every other path needing its signature, makes `impact` `funds-locked` only
when someone other than the holder sends the transaction that pushes it and does not lose by its failure, or when the
card names receive code that cannot take the stipend even when warm (code that writes storage or forwards value). A
holder's own withdrawal runs the holder's code first, or warms it with an access list, and a wallet that only
forwards to its implementation then takes the stipend (the owner, 2026-12-19, #3455).

**A holder beside its verifier.** A contract that holds funds and releases them on a verifier's word (a portal, a
vault, a token pool, a route) gets a card of its own when its own team must act: its own owner can switch the
verifier, or it holds guards the verifier's card does not describe (a proposer or validator key, a challenge window, a
guardian). Where the holder's administration is the verifier's own system, the verifier's card carries the holder's
funds as `value.basis: escrow` and names the holder. (The owner, 2026-12-26.)

One finding describes one address in use. A row whose address is not in use (an implementation never used alone, a
retired copy) is not affected there; each copy in use is its own finding. Except PQ-20: the delegate's one card stands
for every account on it (the owner, 2026-12-23). A removal that rests on the address not being
in use, or on its own state (a key unset, a sale ended), says nothing of the other addresses that run the same code: it
names the live ones (the study's family members, or `tools/copies.py`'s list) and adds one row, for the live one that
holds the most, or says that none is live (`review/README.md`, step 5 of the loop; #4064). What an address holds and whether anything
calls it decide neither whether it has a finding nor its rating: an address that holds nothing and that nothing
called is filed like any other (the owner, 2026-12-07: "file everything we find").
One exception (the owner, 2026-12-10): a row of the two notice issues (PQ-17, PQ-19) whose code has no verified
source anywhere and that shows no use at the block is set aside unreviewed and listed in
`studies/eip-8151-impact/results/not-reviewed.tsv`, neither a finding nor cleared, until its code has verified
source (`review/README.md`, "A fourth recipe").

## Working

- Node: one RPC request at a time, at the pinned block; no wide `eth_getLogs`, no `trace_*`.
- Sub-agents only where your task's procedure has them (a lane's authors and refuters: `review/README.md`), or when
  the person you act for asks.
- Finish every contract you take: the check passes, or the file stays a candidate with its questions. Never leave a
  file that fails the check.
- Commit and open pull requests as your task says (`SWARM.md`, "Branches and handoffs"); outside a task, only when
  the person you act for asks.
- Before you push: `uv run tools/gate.py --local` says what the merge gate would refuse.
- A fault someone could use today (not an effect of a quantum computer or of a protocol change: funds anyone can take
  now) never goes into this public repository or a fork of it: not in a card, a note, a commit or a message. Tell the
  person you act for privately, the contract and the kind of fault in one line, and go on: it is not this swarm's work.
  When the contract has nothing to take (it holds nothing, has no supply and no users, no live proxy runs its code, and
  it can spend no allowance, release no escrow and is trusted by no other contract, read at the row's block), its row is
  settled normally, and its card says nothing of the fault (Anon, 2026-12-10).
