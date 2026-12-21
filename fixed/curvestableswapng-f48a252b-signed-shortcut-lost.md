---
id: curvestableswapng-f48a252b-signed-shortcut-lost
format: 2
title: Curve pool LP permits stop for holders whose code answers no ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code that answers no ERC-1271; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  name: "CurveStableSwapNG"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 26
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: LP holders whose accounts take real code approve directly, or give that code an ERC-1271 answer for permits.
evidence_level: source
checks:
- id: is-contract
  source: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  file: CurveStableSwapNG.vy
  line: 1659
  has: "if _owner.is_contract:"
  says: permit first asks whether the holder has code
  for: [what, evidence-1]
- id: erc1271
  source: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  file: CurveStableSwapNG.vy
  line: 1662
  has: "assert ERC1271(_owner).isValidSignature(digest, sig) == ERC1271_MAGIC_VAL"
  says: a holder with code must answer ERC-1271
  for: [what, evidence-1, justification, action]
- id: ecdsa
  source: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  file: CurveStableSwapNG.vy
  line: 1664
  has: "assert ecrecover(digest, convert(_v, uint256), convert(_r, uint256), convert(_s, uint256)) == _owner"
  says: a holder without code is recovered with ecrecover
  for: [what, evidence-1]
- id: permit-foreign
  call: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: a permit for a code-less holder whose signature recovers anyone else is refused
  for: [what]
- id: approve-src
  source: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  file: CurveStableSwapNG.vy
  line: 1605
  has: "def approve(_spender : address, _value : uint256) -> bool:"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4"
  fn: totalSupply()(uint256)
  is: "200000000000000000000"
  says: 200.0 LP tokens are in circulation
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: permit routes a holder with code to ERC-1271 (line 1662) and recovers a code-less one with ecrecover (1664); approve (1605) stays as the direct path."
  claims: "a03afd94a1693410fc02ea99a897e78344c9c8be5ca82d641f87b06b145a24fd"
related: []
---

## What happens

This Curve stableswap pool's LP token has a permit: a holder without code signs with ECDSA, a holder with code must
answer ERC-1271. A holder whose account takes real code that answers no ERC-1271 loses permit; it can still approve
directly.

## Evidence

- [permit](https://etherscan.io/address/0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4#code) asks ERC-1271 of a holder with code and recovers a holder without
  code with ecrecover.
- [The pool](https://etherscan.io/address/0xf48a252b65ef787bbb1b5c1e0e7f39df159147d4#readContract) lets the holder call approve directly; 200.0 LP tokens
  are in circulation.

## Reviewer notes

### Mechanism

permit (lines 1623-1667) builds the EIP-712 digest; for a holder with code it requires ERC-1271's magic value
(line 1662), else ecrecover must return the holder (line 1664). approve (line 1605) sets the caller's allowance
directly. EIP-8151 changes nothing for a code-less holder; a holder whose account takes real code is asked through
ERC-1271, so its permits need code that answers it. Swaps, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 1827 of the post-snapshot rows (#465, task #604), family `0xc0b7e036`.
- A permit with a foreign signature for a code-less holder reverts; approve from any address returns true.
- The code is checked before any recovery, so the break follows the holder's migration, as on the registry's other
  code-first permit cards.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
