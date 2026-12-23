---
id: curvetwocryptooptimized-e717dda3-signed-shortcut-lost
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
  address: "0xe717dda340e11669455cc892522b5428f3eb4996"
  name: "CurveTwocryptoOptimized"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe717dda340e11669455cc892522b5428f3eb4996#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xeda010c47aef0574fe98d02b0de3648f81daf149"
value:
  usd: 29549
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: LP holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit
  source: "0xe717dda340e11669455cc892522b5428f3eb4996"
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: "assert ecrecover(digest, _v, _r, _s) == _owner"
  says: the LP token's permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0xe717dda340e11669455cc892522b5428f3eb4996"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: a permit whose signature recovers anyone but the holder is refused
  for: [what, justification]
- id: no-1271
  bytecode: "0xe717dda340e11669455cc892522b5428f3eb4996"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve-src
  source: "0xe717dda340e11669455cc892522b5428f3eb4996"
  file: CurveTwocryptoOptimized.vy
  line: 1355
  has: "def approve(_spender: address, _value: uint256) -> bool:"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0xe717dda340e11669455cc892522b5428f3eb4996"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0xe717dda340e11669455cc892522b5428f3eb4996"
  fn: totalSupply()(uint256)
  is: "1391495509648682872250"
  says: 1,391.5 LP tokens are in circulation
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a foreign permit signature reverts, approve needs no signature, and the pool's permit has no ERC-1271 branch."
  claims: "a518fb060548289d342f0519462c6b6e2929bf7f87ab2b450bc807d88300f2aa"
related: []
---

## What happens

This Curve two-coin pool's LP token has a permit that lets a holder approve a spender with an ECDSA signature instead
of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xe717dda340e11669455cc892522b5428f3eb4996#code) requires ecrecover to return the holder; the code has no ERC-1271
  check.
- [The pool](https://etherscan.io/address/0xe717dda340e11669455cc892522b5428f3eb4996#readContract) lets the holder call approve directly; 1,391.5 LP tokens
  are in circulation.

## Reviewer notes

### Mechanism

The pool is its own LP token. permit (lines 1369-1412) builds the EIP-712 digest and asserts that ecrecover returns
the holder (line 1409); approve (line 1355) sets the caller's allowance directly. Under EIP-8151 a holder whose account
has real code is not recovered, so only its permits stop. Swaps, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 1751 of the post-snapshot rows (#465, task #600), family `0xa1509a3d`.
- A permit with a foreign signature reverts; approve from any address returns true.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #600).
