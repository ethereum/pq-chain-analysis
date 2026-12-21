---
id: curvetwocryptooptimized-0bbcc940-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pool's permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0bbcc9401e121bc6f8783002b8db28b757c31eb6#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders that permit stops working once their accounts take real code, and that approve still works.
evidence_level: source
checks:
- id: code
  code: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  is: contract
  bytes: 18355
  says: the address holds the pool's runtime code (18,355 bytes, not a 0xfe71 blueprint)
  for:
  - what
- id: ecdsa
  source: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1406
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: after the recovery check permit sets the owner's allowance
  for:
  - evidence-1
  - what
- id: approve
  source: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  has: 0b135d3f
  absent: true
  says: nor 0x0b135d3f, the constant some compilers shift left one bit to form the ERC-1271 selector
  for:
  - what
- id: permit-selector
  selector: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-1
- id: approve-selector
  selector: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - evidence-2
- id: lp-exit
  source: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 594
  - 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity burns the caller's LP tokens of this contract
  for:
  - what
- id: supply
  call: '0x0bbcc9401e121bc6f8783002b8db28b757c31eb6'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens are outstanding at the block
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
- who: r-0bbcc940, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized pool (deployed pool code, not a blueprint): LP-token permit accepts only
    ecrecover == owner, approve the direct twin, no pause; no LP tokens are issued at the block, and the card says
    so. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness; no project. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner, approve direct; pool runtime code with no ERC-1271 selector; supply 0 stated as none issued"
  claims: "43bc0a6c2c128c2cdf19d06e89d7972fcf22e9b621a1c8cdb595424aafe7f65d"
related: []
---

## What happens

This two-coin AMM pool is its own LP token; none are issued at the block. Its permit sets an allowance when an ECDSA signature recovers the holder, with no ERC-1271 path. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x0bbcc9401e121bc6f8783002b8db28b757c31eb6#code) sets an allowance only when ecrecover of the signed digest equals the owner; no ERC-1271 call is in the code.
- [approve](https://etherscan.io/address/0x0bbcc9401e121bc6f8783002b8db28b757c31eb6#code) sets the same allowance for the caller by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) asserts the owner is not zero and the deadline has not passed (1391-1392), builds the EIP-712 digest with the owner's stored nonce, asserts ecrecover(digest, v, r, s) == _owner (1406), bumps the nonce (1408) and calls _approve(_owner, _spender, _value) (1409). _approve (1289-1292) writes allowance and logs Approval. approve (1352-1362) calls the same _approve for msg.sender. No stored flag, pause, window or cap sits on the permit path: its only guards are the call's own arguments and the owner's nonce, so the path is live at the block, though totalSupply is 0: no holder has LP tokens to permit today. Code at the address is the pool itself (constructor run), not a blueprint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: the code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: A blueprint or unused implementation: the code at the address is runtime code of a deployed pool, not a 0xfe71 blueprint.
- Ruled out: A stored switch on permit: lines 1366-1410 read no pause, kill flag or window; the factory admin's functions (ramp_A_gamma, stop_ramp_A_gamma, apply_new_parameters) do not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
