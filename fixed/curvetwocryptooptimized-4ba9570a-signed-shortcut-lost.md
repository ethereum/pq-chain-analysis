---
id: curvetwocryptooptimized-4ba9570a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and compares with the owner; the direct approve call returns true.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x4ba9570a1f009a80979380b9428f4900dbb12700#code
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
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: '@title CurveTwocryptoOptimized'
  says: the contract declaration names CurveTwocryptoOptimized
  line: 5
  for:
  - name
- id: permit-header
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: def permit(
  says: permit is declared at this line
  line: 1366
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: ecrecover(digest, _v, _r, _s)
  says: the body of permit recovers the signature with ecrecover
  lines:
  - 1366
  - 1409
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit asserts the recovered address equals the owner argument
  line: 1406
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: assert block.timestamp <= _deadline
  says: permit asserts the block time is not after the deadline argument
  line: 1392
  for:
  - notes
- id: act
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: self._approve(_owner, _spender, _value)
  says: permit sets the owner's allowance by the internal approve
  line: 1409
  for:
  - evidence-2
- id: approve-header
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: def approve(
  says: approve is declared at this line
  line: 1352
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  file: CurveTwocryptoOptimized.vy
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance by the same internal approve
  line: 1361
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector bytes are absent from the runtime code
  for:
  - notes
- id: supply
  call: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permit-valid
  call: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xD77f61A635CD2134fD9bfd35f917FfA74a04B27f'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - 28
  - '0x08680db6c3cbe763eeb2e9b86f6dbf944d9fbb563988d8267feeff6d69b9f62d'
  - '0x5d6bf93ff1492a1c5449108d244ffbfd36d62dca30a19db53bdab897ae858849'
  is: true
  says: permit returns true for a signature made by the owner key over the permit digest (nonce 0, far deadline)
  for:
  - notes
- id: stub-without
  call: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - 28
  - '0x08680db6c3cbe763eeb2e9b86f6dbf944d9fbb563988d8267feeff6d69b9f62d'
  - '0x5d6bf93ff1492a1c5449108d244ffbfd36d62dca30a19db53bdab897ae858849'
  reverts: true
  says: permit reverts when the owner argument is an address with no code and the signature is from another key
  for:
  - what
- id: stub-with
  call: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '4102444800'
  - 28
  - '0x08680db6c3cbe763eeb2e9b86f6dbf944d9fbb563988d8267feeff6d69b9f62d'
  - '0x5d6bf93ff1492a1c5449108d244ffbfd36d62dca30a19db53bdab897ae858849'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts when that owner address holds code that returns the ERC-1271 magic value
  for:
  - what
- id: approve-call
  call: '0x4ba9570a1f009a80979380b9428f4900dbb12700'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0xD77f61A635CD2134fD9bfd35f917FfA74a04B27f'
  is: true
  says: approve called from an account returns true
  for:
  - justification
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
- who: r-0x4ba9570a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and compares with the owner; the direct approve
    call returns true.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (CurveTwocryptoOptimized.vy:1366-1409) recovers with ecrecover and asserts == _owner (1406); approve (1352, 1361) does the same _approve act; stub differential and permit-valid back the rest."
  claims: "4259a988e3f15ba40e96df810d51df14d12e2796797563ce099e7ced979b509b"
related: []
---

## What happens

permit recovers the signature with ecrecover and requires the result to equal the owner. With an owner address holding code that returns the ERC-1271 magic value, permit still reverts on another key's signature. approve from an account returns true. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x4ba9570a1f009a80979380b9428f4900dbb12700#code) recovers with ecrecover and requires the result to equal the owner.
- [approve](https://etherscan.io/address/0x4ba9570a1f009a80979380b9428f4900dbb12700#code) sets the caller's allowance by the same internal call as permit.

## Reviewer notes

### Mechanism

permit-header, ecdsa, compare, deadline, act: permit checks the deadline, recovers with ecrecover, requires the owner, then approves. permit-valid shows it returns true for the owner's own signature. stub-without and stub-with differ only in the code at the owner address. approve-header and approve-act: the direct call. no1271 reads the selector bytes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub-with reverts like stub-without, and no1271 finds no selector bytes.
- Ruled out: a guard that blocks permit: permit-valid returns true; deadline is read in the function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
