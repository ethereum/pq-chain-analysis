---
id: curvetwocryptooptimized-277479ac-signed-shortcut-lost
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
  address: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0x277479aca48c1d82c9779e661e941b4ad1d1291a#code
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
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
- id: lp-token
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  line: 13
  has: AMM contract is also the LP token
  says: the contract is an ERC20 token as well as the pool
  for:
  - what
- id: permit-fn
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code exposes the permit function
  for:
  - what
- id: recover
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-tail
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1394
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: after recovery permit only bumps the nonce and sets the allowance
  for:
  - evidence-1
  - what
- id: guards
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: assert block.timestamp <= _deadline
  says: permit refuses a zero owner and an expired deadline
  for:
  - notes
- id: approve-fn
  source: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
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
- id: approve-sel
  selector: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  fn: approve(address,uint256)
  says: the runtime code exposes the approve function
  for:
  - evidence-2
  - what
- id: supply
  call: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token's total supply is zero, so no holder exists at the block
  for:
  - evidence-3
  - what
- id: bal0
  call: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the pool's recorded balance of its first coin is zero
  for:
  - notes
- id: bal1
  call: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the pool's recorded balance of its second coin is zero
  for:
  - notes
- id: no-1271
  bytecode: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: all-gas
  bytecode: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  has: 60015afa
  says: the call to the signature-recovery precompile forwards all remaining gas
  for:
  - notes
- id: not-proxy
  storage: '0x277479aca48c1d82c9779e661e941b4ad1d1291a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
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
- who: r-277479ac, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized pool at 0x277479aca48c1d82c9779e661e941b4ad1d1291a: a deployed pool instance
    whose own LP token has Vyper permit requiring ecrecover(digest, v, r, s) == _owner (line 1406) and direct approve
    setting the caller''s own allowance (lines 1352-1361); no ERC-1271 selector exists. A valid permit and a direct
    approve succeed at the block. A holder whose account takes real code loses permit, while an EIP-7702 delegation
    keeps working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. totalSupply is 0, both coin
    balances are 0, the pool holds no ETH, the recovery forwards all gas, and the EIP-1967 slot is empty. The refuter
    agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires equality with the owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/balances match the node."
  claims: "0e82cf7cf7b616cad329354e18217f9dfebe8334bbf99d7c071266b22f6a9cfc"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The pool has no LP tokens, so no holder has a permit to lose today. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x277479aca48c1d82c9779e661e941b4ad1d1291a#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x277479aca48c1d82c9779e661e941b4ad1d1291a#code) sets the caller's own allowance without a signature.
- The [pool](https://etherscan.io/address/0x277479aca48c1d82c9779e661e941b4ad1d1291a#code) has no LP tokens outstanding at the block.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) refuses a zero owner (line 1391) and an expired deadline (line 1392), builds the EIP-712 digest with the owner's nonce, and on line 1406 requires ecrecover(digest, v, r, s) to equal the owner before it bumps the nonce (line 1408) and sets the allowance (line 1409). approve (line 1352) sets the caller's own allowance on line 1361 without a signature. Nothing in permit calls the holder's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so line 1406 fails for it; an EIP-7702 delegation still recovers. The pool's totalSupply and recorded coin balances are zero at the block, so no LP holder exists today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature call and neither selector is in the runtime code.
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (line 1406).
- Ruled out: a fixed-gas failure on activation: the runtime code's call to address 0x01 forwards all remaining gas, the source uses Vyper's ecrecover builtin with no gas argument, and the dossier lists no replay for this code.
- Ruled out: a signature checked again after another party relied on it: permit is checked in the same call that sets the allowance, and no other function recovers a signature.
- Ruled out: an unused implementation or proxy: the EIP-1967 implementation slot is empty and the address is the deployed pool itself, with the verified source as its code.
- Ruled out: a paused or closed path: permit has no pause flag, allowlist or code-size gate in the verified source.
- Ruled out: value held at the block: totalSupply and both recorded coin balances are zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
