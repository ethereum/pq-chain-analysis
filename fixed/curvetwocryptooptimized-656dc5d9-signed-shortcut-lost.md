---
id: curvetwocryptooptimized-656dc5d9-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x656dc5d968b899476bee3445584cde5dd123305f'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x656dc5d968b899476bee3445584cde5dd123305f#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x656dc5d968b899476bee3445584cde5dd123305f'
  file: CurveTwocryptoOptimized.vy
  line: 1478
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovers the owner named in the call; there is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x656dc5d968b899476bee3445584cde5dd123305f'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1480
  - 1481
  has: self._approve(_owner, _spender, _value)
  says: after the recovery, permit bumps the nonce and sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x656dc5d968b899476bee3445584cde5dd123305f'
  file: CurveTwocryptoOptimized.vy
  line: 1433
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller by a plain call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guards
  source: '0x656dc5d968b899476bee3445584cde5dd123305f'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1463
  - 1466
  has: assert block.timestamp <= _deadline
  says: permit's only guards are a non-zero owner, the caller's deadline and the owner's nonce; no pause or phase
  for:
  - what
- id: lp-token
  source: '0x656dc5d968b899476bee3445584cde5dd123305f'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: 'implements: ERC20'
  says: the pool contract is itself the LP token
  for:
  - what
- id: code
  code: '0x656dc5d968b899476bee3445584cde5dd123305f'
  is: contract
  says: the pool's code is in place at the block, so permit can run
  for:
  - what
- id: supply
  call: '0x656dc5d968b899476bee3445584cde5dd123305f'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-656dc5d9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP permit
    accepts only an ECDSA signature from the holder; approve sets the same allowance. Live, though no LP tokens
    exist at the block. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner with no ERC-1271 path (vy:1478) and approve sets the same allowance for msg.sender (vy:1433); only guards are owner, deadline, nonce; supply 0 read"
  claims: "98c59a2f8ec48a0a811d4f83d3af5f49191783db3483c25bae7cf9e29a65579d"
related: []
---

## What happens

This pool is also its own LP token, and permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Nothing pauses permit: it is live, with no LP tokens yet.

## Evidence

- [permit](https://etherscan.io/address/0x656dc5d968b899476bee3445584cde5dd123305f#code) requires ecrecover(digest, v, r, s) == owner and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x656dc5d968b899476bee3445584cde5dd123305f#code) sets the caller's allowance by a plain call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1437-1482) checks owner is not zero (1463) and the deadline argument (1464), reads nonces[owner] (1466), builds the EIP-712 digest with the in-contract domain separator (1467-1477), requires ecrecover(digest, v, r, s) == owner (1478), then bumps the nonce (1480) and calls _approve(owner, spender, value) (1481), which writes allowance (1362). approve (1423-1434) does the same write for msg.sender (1433). The admin functions (ramp_A_gamma, stop_ramp_A_gamma, apply_new_parameters; factory.admin() only, lines 1886, 1931, 1968) change curve and fee parameters, not permit, nonces or allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the file has no isValidSignature and permit has none (lines 1463-1482).
- Ruled out: a pause, kill flag, window or cap on permit: its only guards are the owner argument, the deadline argument and the holder's nonce (lines 1463-1466).
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the owner named in the call, and approve does the same act by a direct call, so it is PQ-19.
- Ruled out: holdings: the pool has issued no LP tokens at the block (totalSupply is 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
