# The scripts behind the CCIP pool cards (`ccip-commit-signers`)

Written on 25 and 26 December 2026 by parithosh:01a257b2-46d3 for #5421, and published as they ran for #6611. They read block 26,700,000. Their work folders are gone, so they don't run unchanged: `/tmp/t10` and `/tmp/dv` stand for the files in `inputs/`. `gpn.py` skips to other local files for the 171 pools it was last run on (`/tmp/rt/p171.json`, `:8547`, `tab.py`), which are not published; take those lines out.

| Step | Script | What it does |
|---|---|---|
| 1 | `p1.py` | Reads every pool in CCIP's token registry: type and version, token, owner, router, chains, limits, balance (`inputs/pools.json`) |
| 2 | `p2.py`, `p3.py`, `p4.py` | Calls `releaseOrMint` as each off-ramp the router lists, for each source chain, and finds the largest amount that passes (`inputs/pools4.json`) |
| 3 | `box.py`, `box2.py`, `box3.py` | Finds the lock boxes of version 2.0 pools |
| 4 | `tools/new_finding.py` | Scaffolds `triage/<name>-ccip-commit-signers.md` |
| 5 | `gpn.py WORKTREE POOL...` | Fills the scaffold in: title, front, action, checks, notes |

The rules for the text and the checks are all in `gpn.py`, in `gen(p)`. To write one card by hand, follow the order of its `c(...)` calls: payout line, router, off-ramp listed, `ecrecover`, quorum, signers, token, registry, balance or lock box, limit, the release that passes, each other chain's limit, the same call refused for a stranger, owner, who the owner is, `setRouter`, limit admin.

It doesn't cover a token contract that is not a pool, and it stops with `NEEDHAND` when the owner is a contract it doesn't know.
