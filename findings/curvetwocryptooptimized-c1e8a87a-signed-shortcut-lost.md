---
id: curvetwocryptooptimized-c1e8a87a-signed-shortcut-lost
format: 2
title: Permit recovers its owner with ecrecover; approve is direct
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the owner with ecrecover and approve is a direct call; nothing is held.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1e8a87a6561848064688090754748f1dff7a017'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xc1e8a87a6561848064688090754748f1dff7a017#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 5
  has: '@title CurveTwocryptoOptimized'
  says: the contract's title line
  for:
  - name
- id: permit-head
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1366
  - 1410
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the whole permit function recovers the signer with ecrecover and compares it with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit approves the spender for the owner
  for:
  - what
- id: permit-owner
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: permit asserts the owner argument is not the zero address
  for:
  - notes
- id: permit-deadline
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit asserts the block timestamp is not past the deadline
  for:
  - notes
- id: approve-head
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: 'def approve(_spender: address, _value: uint256) -> bool:'
  says: the approve function header
  for:
  - justification
  - what
- id: approve-act
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve approves the spender for the caller
  for:
  - what
- id: approve-set
  source: '0xc1e8a87a6561848064688090754748f1dff7a017'
  file: CurveTwocryptoOptimized.vy
  line: 1290
  has: self.allowance[_owner][_spender] = _value
  says: the internal approve sets the allowance
  for:
  - notes
- id: no-1271
  bytecode: '0xc1e8a87a6561848064688090754748f1dff7a017'
  absent: true
  says: the runtime code does not contain the bytes 1626ba7e
  has: 1626ba7e
  for:
  - notes
- id: supply
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - justification
  - what
- id: nonce
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: nonces(address)(uint256)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: '0'
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0x5040067bd2694659189272fec7e46bf5a450640e6859dbd342cf9ed6342641b0'
  - '0x44e958d2c5baf1290dca2f35730813a71611643aac57e0e0595d18e9e19c8e7a'
  is: 'true'
  says: permit with a valid signature from a throwaway key returns true
  for:
  - what
- id: changed
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1001'
  - '18446744073709551615'
  - '28'
  - '0x5040067bd2694659189272fec7e46bf5a450640e6859dbd342cf9ed6342641b0'
  - '0x44e958d2c5baf1290dca2f35730813a71611643aac57e0e0595d18e9e19c8e7a'
  reverts: true
  says: the same call with a changed value reverts
  for:
  - what
- id: changed-stub
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1001'
  - '18446744073709551615'
  - '28'
  - '0x5040067bd2694659189272fec7e46bf5a450640e6859dbd342cf9ed6342641b0'
  - '0x44e958d2c5baf1290dca2f35730813a71611643aac57e0e0595d18e9e19c8e7a'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call reverts with code at the owner that returns the ERC-1271 magic value
  for:
  - what
- id: valid-stub
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0x5040067bd2694659189272fec7e46bf5a450640e6859dbd342cf9ed6342641b0'
  - '0x44e958d2c5baf1290dca2f35730813a71611643aac57e0e0595d18e9e19c8e7a'
  is: 'true'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the valid call returns true with that code at the owner
  for:
  - what
- id: direct
  call: '0xc1e8a87a6561848064688090754748f1dff7a017'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  says: approve called by the owner address returns true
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
- who: r-0xc1e8a87a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the owner with ecrecover and approve is a direct call; nothing
    is held.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (CurveTwocryptoOptimized.vy:1366-1410) recovers with ecrecover == _owner, no ERC-1271; approve (1352, 1361) is the direct twin; valid/changed/direct calls and totalSupply 0 read."
  claims: "f49c2fa69964fd37b646e2f4ca728bba0efd447a1e0933ffb89b8660b363d858"
related: []
---

## What happens

permit recovers the signer with ecrecover, requires it to equal the owner argument, then approves the spender. The approve function approves from the caller. Total supply reads 0; a valid signature returns true, a changed value reverts, also with ERC-1271-answering code at the owner.

## Evidence

- [permit](https://etherscan.io/address/0xc1e8a87a6561848064688090754748f1dff7a017#code) recovers the signer with ecrecover and requires it to equal the owner argument.

## Reviewer notes

### Mechanism

permit-body: permit recovers with ecrecover and compares with the owner argument (permit-cmp); permit-act approves; approve-act approves for the caller. valid/changed show it runs; changed-stub shows a changed call still reverts with ERC-1271-answering code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the runtime code does not contain the selector bytes 1626ba7e.
- Ruled out: permit-owner and permit-deadline: the other guards of permit read in source; nonce reads 0 (nonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
