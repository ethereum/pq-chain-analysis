---
id: curvetwocryptooptimized-945678c8-signed-shortcut-lost
format: 2
title: LP token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x945678c859e62720584c393b42fdb5c4c940f5e4#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders and integrators to use approve, not permit, for accounts that take real code.
evidence_level: source
checks:
- id: permit-sig
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: 'assert ecrecover(digest, _v, _r, _s) == _owner  # dev: invalid signature'
  says: permit accepts only a signature whose ECDSA-recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1391
  - 1392
  has: 'assert block.timestamp <= _deadline  # dev: permit expired'
  says: 'permit''s only checks before the signature are a nonzero owner and the caller''s own deadline: no pause
    or admin flag'
  for:
  - what
- id: approve-direct
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 1290
  has: self.allowance[_owner][_spender] = _value
  says: _approve, used by both permit and approve, writes the allowance
  for:
  - evidence-2
  - what
- id: lp-mint
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 542
  has: self.mint(receiver, d_token)
  says: add_liquidity mints this contract's own LP token to the depositor's receiver
  for:
  - what
- id: lp-exit
  source: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  file: CurveTwocryptoOptimized.vy
  line: 595
  has: self.burnFrom(msg.sender, _amount)
  says: remove_liquidity burns the caller's LP to pay out its share of the pool
  for:
  - notes
- id: no-1271
  bytecode: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector, so no signer is asked through ERC-1271
  for:
  - evidence-1
  - what
- id: supply-zero
  call: '0x945678c859e62720584c393b42fdb5c4c940f5e4'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no LP tokens exist at the block, so no holder has an allowance to grant yet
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
- who: r-945678c8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Curve two-crypto pool''s LP permit
    checks ECDSA only against the owner; approve does the same directly. Dormant: no LP tokens exist at the block
    until liquidity is added. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover==_owner (1406), no 1271; approve (1361) is the direct twin via _approve (1290); permit has only owner/deadline guards; supply 0 stated"
  claims: "4a1289005d417cc8a0311b6d2d68802d868cb5d8b8dce800e28455ebe9f79eb6"
related: []
---

## What happens

This two-coin pool is also its own LP token, and its permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit has no pause; no LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x945678c859e62720584c393b42fdb5c4c940f5e4#code) requires ecrecover of the signed digest to equal the owner, then sets the allowance; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x945678c859e62720584c393b42fdb5c4c940f5e4#code) sets the same allowance for the caller by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) checks a nonzero owner (1391) and a caller-chosen deadline (1392), builds the EIP-712 digest with the owner's nonce (1394-1405), requires ecrecover(digest) == _owner (1406), bumps the nonce (1408) and calls _approve(_owner, _spender, _value) (1409). _approve (1289-1292) writes allowance[_owner][_spender]. approve (1352-1362) calls _approve(msg.sender, ...) with no signature: the direct twin. No pause, kill or admin flag sits on the path. The pool mints LP to depositors in add_liquidity (542, 556) and burns the caller's LP in remove_liquidity (595). At the block totalSupply() is 0: no LP tokens exist, so permit has no holder to serve until someone deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 1391-1410), and the runtime code holds no 0x1626ba7e.
- Ruled out: a guard that could close permit: its body checks only a nonzero owner, the caller's deadline and the owner's nonce (lines 1391-1408).
- Ruled out: a proxy or clone running this code: none is listed for it in the study's runner table.
- Ruled out: the address being a non-executable blueprint: its runtime code starts 0x60003560 (not 0xfe71) and totalSupply() answers at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
