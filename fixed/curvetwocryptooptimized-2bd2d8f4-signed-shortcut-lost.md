---
id: curvetwocryptooptimized-2bd2d8f4-signed-shortcut-lost
format: 2
title: Curve pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: author
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: permit
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: owner-nonzero
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: permit refuses a zero owner
  for:
  - notes
- id: deadline
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit refuses an expired deadline
  for:
  - notes
- id: recover
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - notes
- id: no-1271
  bytecode: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: gas-forward
  bytecode: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  has: 60015afa
  says: the code pushes address 0x01, GAS and STATICCALL, forwarding all remaining gas
  for:
  - notes
- id: supply
  call: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token's total supply is zero, so no holder exists at the block
  for:
  - what
- id: symbol
  call: '0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc'
  fn: symbol()(string)
  is: stTEST
  says: the LP token's symbol is stTEST
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2bd2d8f4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized pool at 0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc: deployed pool whose
    own LP token (Test/stTEST) has permit requiring ecrecover(digest, v, r, s) == _owner (line 1406) and direct
    approve setting the caller''s allowance (lines 1352-1362); no ERC-1271 selector exists and the ecrecover staticcall
    is given GAS. totalSupply is 0, coin and ETH balances are 0, and the address is not a proxy. A holder whose
    account takes real code loses permit, while an EIP-7702 delegation keeps working and direct approve still works.
    LOW -> INFORMATIONAL PQ-19, liveness; project curve is named in the verified source. The refuter agreed with
    no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires equality with the owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/balances match the node."
  claims: "14992cfe9a558a1d22db1dbf91678ad11c0bffe5883434c710b17bf4d20ccdf8"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The LP token's total supply is zero, so no holder has a permit to lose today. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2bd2d8f4f770135ac20ab789a8621c468a5cdfbc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) asserts a non-zero owner (line 1391) and an unexpired deadline (line 1392), builds the EIP-712 digest from the owner's nonce and the permit fields (lines 1394-1405), and on line 1406 requires ecrecover(digest, v, r, s) to equal the owner before it bumps the nonce (line 1408) and sets the allowance (line 1409). No pause flag, cap or other guard sits on this path. approve (line 1352) sets the caller's own allowance on line 1361 without a signature, so the same act stays open by a direct call. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the verified source contains no isValidSignature, and neither ERC-1271 selector is in the runtime code.
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a fixed gas amount on the recovery: the runtime code pushes address 0x01, GAS and STATICCALL, and the source sets no gas; the dossier lists no replay for this code.
- Ruled out: a closed signed path: permit has no pause or owner gate; its only guards are a non-zero owner (line 1391) and an unexpired deadline (line 1392), which any holder's own call meets.
- Ruled out: an unused implementation: this address is a deployed pool with its own LP token state (symbol stTEST), not a proxy implementation; its LP supply is zero at the block, but permit and approve are live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
