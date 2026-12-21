---
id: maple-3605cdc6-rotate-signer-before-migrating
format: 2
title: Swap router's signed requests stop verifying if the coin-list key takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the coin-list signer's account takes real code, and the owner re-keys it without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  name: Maple
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new coinList address before the coin-list key's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  file: Maple.sol
  line: 20
  has: contract Maple is IMaple, IPreview, Swap
  says: the verified contract names itself Maple, a swap router over the CoinList verification module
  for: [name]
- id: recover
  source: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  file: Swap.sol
  line: 123
  has: ECDSA.recover(digest, r, vs) == coinList
  says: every swap request needs a signature over the request that recovers to the stored coinList address
  for: [what, evidence-1]
- id: rekey
  source: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  file: Swap.sol
  lines: [84, 92]
  has: coinList = addr
  says: the owner alone replaces the coin-list address
  for: [action, justification]
- id: coinlist
  call: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  fn: coinList()(address)
  is: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  says: the stored coin-list signer at the block, a plain key
  for: [what, evidence-2]
- id: coinlist-code
  code: "0x07dda92f3e581073c17bd310880c2e36bb7f5372"
  is: empty
  says: the coin-list signer's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L437
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: stopped
  call: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  fn: stopped()(bool)
  is: false
  says: the router is not stopped at the block
  for: [what, notes]
- id: paused
  call: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  fn: paused()(uint32)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no pause level is set at the block
  for: [what, notes]
- id: authorized
  call: "0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9"
  fn: authorized()(bool)
  is: true
  says: the lender authorization buys need has run, so buys are open
  for: [what, notes]
- id: owner-code
  code: "0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d"
  is: contract
  says: the owner is a contract wallet that calls setCoinListAddress directly
  for: [justification, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ECDSA.recover == coinList (Swap.sol:123); stopped false, paused 0, authorized true at the block; setCoinListAddress is owner-only"
  claims: "6dd4ca43b1ea3934bdff12ab0b1e37096cdbe6236d187a0854fdff343b40a34d"
related: []
---

## What happens

A verified Maple swap router lets anyone buy only with a CoinList signature over the request that must recover to the stored coinList address, a plain key. Buys are open at the block. If that key's account takes real code, swaps fail until the owner sets a new address.

## Evidence

- The [verified code](https://etherscan.io/address/0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9#code) requires `ECDSA.recover(digest, r, vs) == coinList` with an expiry guard; only the owner's setCoinListAddress re-keys it.
- `coinList()` reads 0x07dda92f…5372, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x3605cdc658c20ae1c07e5e9e27ebc32b4a0704c9)).

## Reviewer notes

### Mechanism

swap (Swap.sol lines 48-64) runs only while the router is neither stopped nor paused at the swap level, verifies a CoinList request over side, payment token, sender, attribution, nonce, expiry and amount with solady ECDSA (line 123), and requires the stored `coinList`. buy then needs `authorized` (Maple.sol line 120); sell always reverts Disabled (lines 161-167). setCoinListAddress (Swap.sol lines 84-92) is owner-only. The coin-list key has no direct swap function, and the owner's one-time authorize is the lender deposit, a different act.

### Checks

- coinList and its code (empty), stopped (false), paused (0), authorized (true) and the owner's code (171 bytes) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
