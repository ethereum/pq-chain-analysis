---
id: curvetwocryptooptimized-cd288cdb-signed-shortcut-lost
format: 2
title: LP holders lose the signed permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder moves its account to real code, and approve still works then.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xcd288cdbac7973481611aa4cfa79410726a1b804#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell LP holders to grant allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts only an ECDSA signature that recovers the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: permit's only other checks are a non-zero owner and the caller's own deadline
  for:
  - what
- id: permit-nonce
  source: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1408
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: after the signature check permit bumps the nonce and sets the allowance
  for:
  - what
- id: approve
  source: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lp-burn
  source: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity pays out the pool's coins to LP holders who burn their tokens, so what the pool holds is
    its users'
  for:
  - notes
- id: permit-sel
  selector: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: approve-sel
  selector: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: no-1271
  bytecode: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  has: 1626ba7e
  absent: true
  says: the deployed code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: code
  code: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  is: contract
  bytes: 18355
  says: the pool's code is deployed at the block
  for:
  - what
- id: supply
  call: '0xcd288cdbac7973481611aa4cfa79410726a1b804'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the pool answers at its own address, and no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd288cdb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): LP holders lose the signed permit once
    their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner with no ERC-1271 (line 1406, 1626ba7e absent); approve (1361) keeps the same act; permit guards are only owner and deadline; totalSupply 0 is stated"
  claims: "db76d0854e20ab15b2e47ce2c5e9c0bc26bb06aea525ae65ce965720e773c066"
related: []
---

## What happens

This pool's LP token grants allowances by an ECDSA-signed permit or by approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit checks only owner, deadline, nonce and signature, so it is live, but no LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xcd288cdbac7973481611aa4cfa79410726a1b804#code) requires ecrecover(digest, v, r, s) == owner, with no ERC-1271 branch; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) asserts the owner is not zero and the deadline has not passed (1391-1392), builds the EIP-712 digest with the owner's nonce (1394-1405), asserts ecrecover(digest, v, r, s) == _owner (1406), bumps the nonce and sets the allowance through _approve (1408-1409). approve (1351-1362) sets the caller's allowance through the same _approve, with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit fails; approve from that account still works. Nothing in permit reads a pause, a phase or an admin setting; the factory admin's functions (assert at 1779, 1824, 1859) only change pool parameters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (line 1406), and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: a fixed gas amount on the recovery: the only recovery is Vyper's built-in ecrecover at line 1406, with no gas argument in the source.
- Ruled out: an unused implementation: the constructor (lines 211-230) sets this pool's own coins, name and factory, so the address is a deployed pool, not a template; its calls answer at the block.
- Ruled out: PQ-17 or PQ-16: the recovered address is compared with the owner named in the call, and the same act stays open by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
