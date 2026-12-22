---
id: curvestableswapmetang-5713bf60-signed-shortcut-lost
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
  address: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  name: "CurveStableSwapMetaNG"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 124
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
  source: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  file: CurveStableSwapMetaNG.vy
  line: 1637
  has: "if _owner.is_contract:"
  says: permit first asks whether the holder has code
  for: [what, evidence-1]
- id: erc1271
  source: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  file: CurveStableSwapMetaNG.vy
  line: 1640
  has: "assert ERC1271(_owner).isValidSignature(digest, sig) == ERC1271_MAGIC_VAL"
  says: a holder with code must answer ERC-1271
  for: [what, evidence-1, justification, action]
- id: ecdsa
  source: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  file: CurveStableSwapMetaNG.vy
  line: 1642
  has: "assert ecrecover(digest, convert(_v, uint256), convert(_r, uint256), convert(_s, uint256)) == _owner"
  says: a holder without code is recovered with ecrecover
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: a permit for a code-less holder whose signature recovers anyone else is refused
  for: [what]
- id: approve-src
  source: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  file: CurveStableSwapMetaNG.vy
  line: 1583
  has: "def approve(_spender : address, _value : uint256) -> bool:"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f"
  fn: totalSupply()(uint256)
  is: "249004845286569642690"
  says: 249.0 LP tokens are in circulation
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
  note: "tools/verify_card.py, another model, from --prepare: permit routes a holder with code to ERC-1271 (line 1640) and recovers a code-less one with ecrecover (1642); approve (1583) stays as the direct path."
  claims: "4a6f17a833c83bdfde94225f4ae9e916d3c47031a2ff7c1059752e3661e1475c"
related: []
---

## What happens

This Curve stableswap metapool's LP token has a permit: a holder without code signs with ECDSA, a holder with code must
answer ERC-1271. A holder whose account takes real code that answers no ERC-1271 loses permit; it can still approve
directly.

## Evidence

- [permit](https://etherscan.io/address/0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f#code) asks ERC-1271 of a holder with code and recovers a holder without
  code with ecrecover.
- [The pool](https://etherscan.io/address/0x5713bf60cfff2e7913f03f509a95bcbd56f53a3f#readContract) lets the holder call approve directly; 249.0 LP tokens
  are in circulation.

## Reviewer notes

### Mechanism

permit (lines 1601-1645) builds the EIP-712 digest; for a holder with code it requires ERC-1271's magic value
(line 1640), else ecrecover must return the holder (line 1642). approve (line 1583) sets the caller's allowance
directly. EIP-8151 changes nothing for a code-less holder; a holder whose account takes real code is asked through
ERC-1271, so its permits need code that answers it. Swaps, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 1499 of the post-snapshot rows (#465, task #604), family `0x44d959d1`.
- A permit with a foreign signature for a code-less holder reverts; approve from any address returns true.
- The code is checked before any recovery, so the break follows the holder's migration, as on the registry's other
  code-first permit cards.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
