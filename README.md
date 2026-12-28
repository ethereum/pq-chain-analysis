# pq-chain-analysis

What the move to post-quantum cryptography breaks, exposes or leaves unprotected on Ethereum mainnet: the studies that
looked, and what they found, one file per contract and issue. A fork of
[kevaundray/pq-chain-analysis](https://github.com/kevaundray/pq-chain-analysis), where this work started.

- **Rules for findings:** [AGENTS.md](AGENTS.md), for people and agents
- **Join the work:** [SWARM.md](SWARM.md): register, then claim a task: a lane of the study's queue, discoveries to
  check, or a question nobody has looked into
- **What the work is on now:** what EIP-8151's December amendments (a vouch, and a price that leaves a warm recovery
  at today's cost) do not fix: [SWARM.md](SWARM.md), "Focus". What they fix is in `fixed/`
- **Report:** [REPORT.md](REPORT.md), the census of pre-quantum cryptography in mainnet contracts (November 2026)
- **Check a contract:** <https://ethereum.github.io/pq-chain-analysis/>, the census and every finding of an address

## How it works

```mermaid
flowchart LR
  S["studies/&lt;id&gt;/"] --> Q["the queue: review/ and triage/"]
  D[discoveries] --> Q
  Q -->|"checked by whoever moves it, then a pull request"| G{"check.yml, gate.yml"}
  G -->|merged| F["findings/&lt;id&gt;.md on main"]
  F -->|"the outreach board's server pulls"| B["private outreach board"]
  F -->|pages.yml| P["docs/: the public site"]
  F -->|"covered by the amended EIP-8151"| X["fixed/"]
```

1. A **study** says how something was investigated: goal, setup, procedure, how to reproduce, results, limits. Its
   code lives in another repository, linked at a commit; small result tables sit in its `results/`.
2. **The queue** holds claims nobody has verified yet: `review/` the EIP-8151 study's open rows, `triage/` candidate
   cards for new findings (`tools/find.py` looks an address up, `tools/new_finding.py` writes the facts it reads from
   the chain at one block, and the finder writes the judgment and the `checks` that back it).
3. Whoever moves a claim into `findings/` checks it first, as CI's verifier used to: `tools/build.py` (the format),
   `tools/verify.py` (the facts and checks, re-read on an archive node) and `tools/verify_card.py` (a model applies the
   verifier's rules, and an accepted check is recorded in the card). A finding is one contract and one issue; its card
   is what readers see, its Reviewer notes are never shown. A discovery is confirmed by someone other than its finder.
4. Every pull request and every push to `main` runs `.github/workflows/check.yml`: the rules and their self-test, the
   queue's own check, then every card imported into SQLite (`tools/ingest.py`, checked against the files) and the
   public site's data built from that import. `main` takes only pull requests whose `check` and `site` jobs pass.
5. Then the gate (`gate.yml`, `tools/gate.py`, no model) merges a pull request by itself when its author is an approved
   participant, it changes only cards, the queue and decompiled code, its cards record their check, and their facts
   and checks hold on the project's archive node; merges take turns. Anything else waits for an owner.
   [SWARM.md](SWARM.md) has the rules; `uv run tools/gate.py --local` applies them before a push.
6. After a merge to `main`, `pages.yml` publishes the site with that commit's cards, and the team's private outreach
   board pulls them and rebuilds its database within a minute.
7. A card of a pattern the amended EIP-8151 covers (`patterns.md`, `Fixed by`: a warm signer, or a vouch from the
   signer's own account) leaves `findings/` for `fixed/`, as it was filed: `tools/fixed.py` moves those with nothing
   at stake, and a reader decides each one with funds at stake. One the amended text does not cover stays in
   `findings/` and says why (`unfixed`).

The EIP-8151 study first filed its rows in bulk, by rules, before anyone read the contracts. The rows no one has
reviewed yet are not in `findings/`: they are the open rows of `review/`, each with its old claim, and each leaves the
queue as a card or a removal. A contract that is not in `findings/` is not cleared. A contract whose card is in
`fixed/` was affected by EIP-8151 as first written; the amended text fixes it once a sender warms the signer or the
signer's wallet vouches ([`AGENTS.md`](AGENTS.md), "Severity").

## Layout

| Path | What it holds | Its rules |
|---|---|---|
| `studies/<id>/` | One folder per study | [`studies/README.md`](studies/README.md) |
| `triage/` | The queue of new findings: candidate cards until someone has checked them | [`AGENTS.md`](AGENTS.md) |
| `findings/` | One checked card per contract and issue: the source of truth | [`AGENTS.md`](AGENTS.md) |
| `fixed/` | Cards the amended EIP-8151 covers, as they were filed: no longer findings. The site shows them greyed, with their condition; the outreach board does not | [`AGENTS.md`](AGENTS.md), "A finding" |
| `review/` | The queue of the EIP-8151 study: the rows no one has reviewed yet, their dossiers, its tools and its agents' instructions | [`review/README.md`](review/README.md) |
| `patterns.md` | The patterns (`PQ-n`) findings are grouped by, each with its category and the words a card shows | |
| `code/` | Decompiled code that findings link, for contracts without verified source | [`code/README.md`](code/README.md) |
| `templates/` | Blank forms; `examples/` holds filled ones, which the rules are tested against | |
| `tools/` | `build.py` (the rules and their self-test), `find.py`, `new_finding.py`, `verify.py`, `verify_card.py` (the check whoever files a card runs first, with a model: what CI's verifier did), `golden.py` and `golden/` (the golden set that scores a reader of that check: run it on every change to its rules, briefs, a recipe or a reader's model), `gate.py` (CI's merge gate, no model; `--local` before a push), `fixed.py` (which cards the amended EIP-8151 covers, and the sweep that moves them to `fixed/`), `lead.py` (the lead's report: who waits, what the swarm keeps getting wrong), `ingest.py` (every card in SQLite, checked against the files), `site_data.py` (the site's data), `tokens.json` (the tokens a value counts) | Each file's docstring; `tools/golden/README.md` |
| `docs/` | The public site: `index.html`, and `lookup/`, the census per address (a snapshot built outside this repository); CI adds the cards a reader may see | `tools/site_data.py` |
| `REPORT.md` | The census report | |
| `AGENTS.md` | The rules for findings: levels, the file, checks, severity, filing and reviewing | |
| `SWARM.md`, `LEAD.md`, `LESSONS.md` | How to join and work here, what the lead does and how mistakes become checks, and what was tried | |

## Checking a change

```
uv run tools/build.py --selftest                     # the rules, and proof that they reject what they should
uv run tools/gate.py --selftest && uv run tools/verify_card.py --selftest && uv run tools/lead.py --selftest   # the gate's rules; the recorded checks; the lead's report
uv run tools/golden.py --selftest && uv run tools/golden.py --check --fetch      # the golden set's scoring; its cards, read from git (CI runs both)
uv run --with pyyaml --with eth-abi --with pycryptodome python -m review.rows check   # the queue's files: no row with two holders, a lane's files only about its rows
uv run --with pyyaml python tools/ingest.py . /tmp/registry.db && uv run tools/site_data.py /tmp/registry.db /tmp/site
ETH_RPC_URL=<archive node> uv run tools/verify.py findings/<id>.md       # re-run a card's facts and checks
ETH_RPC_URL=<archive node> uv run tools/verify_card.py --card FILE       # what whoever files a card runs first
```

## Licence

[CC0 1.0](LICENSE).
