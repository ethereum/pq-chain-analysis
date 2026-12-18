---
id: curvetwocryptooptimized-e689585a-signed-shortcut-lost
format: 2
title: Curve pool LP permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  name: "CurveTwocryptoOptimized"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe689585a8663a3dfcd28bfb274284610e6cca038#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xeda010c47aef0574fe98d02b0de3648f81daf149"
value:
  usd: 924
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: LP holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit
  source: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: "assert ecrecover(digest, _v, _r, _s) == _owner"
  says: the LP token's permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: a permit whose signature recovers anyone but the holder is refused
  for: [what, justification]
- id: no-1271
  bytecode: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve-src
  source: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: "def approve(_spender: address, _value: uint256) -> bool:"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0xe689585a8663a3dfcd28bfb274284610e6cca038"
  fn: totalSupply()(uint256)
  is: "10246848295939586125351"
  says: 10,246.8 LP tokens are in circulation
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover returns the holder (line 1406) with no 1626ba7e in the code; approve (1352) stays as the direct path."
  claims: "adb42fa5ec670955c8673048c1fdb5ab799e13ab3609ef72243f0db72fbe2bb2"
related: []
---

## What happens

This Curve two-coin pool's LP token has a permit that lets a holder approve a spender with an ECDSA signature instead
of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xe689585a8663a3dfcd28bfb274284610e6cca038#code) requires ecrecover to return the holder; the code has no ERC-1271
  check.
- [The pool](https://etherscan.io/address/0xe689585a8663a3dfcd28bfb274284610e6cca038#readContract) lets the holder call approve directly; 10,246.8 LP tokens
  are in circulation.

## Reviewer notes

### Mechanism

The pool is its own LP token. permit (lines 1366-1409) builds the EIP-712 digest and asserts that ecrecover returns
the holder (line 1406); approve (line 1352) sets the caller's allowance directly. Under EIP-8151 a holder whose account
has real code is not recovered, so only its permits stop. Swaps, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 1519 of the post-snapshot rows (#465, task #604), family `0x49ba7fc7`.
- A permit with a foreign signature reverts; approve from any address returns true.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
