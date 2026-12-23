---
id: curvetwocryptooptimized-b961628d-signed-shortcut-lost
format: 2
title: Permit signature path beside a direct approve call
status: confirmed
severity: INFORMATIONAL
justification: permit compares the ecrecover result with the owner; approve is a direct call to the same internal
  approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb961628df82adbf48656addf0438030b80eaa116'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0xb961628df82adbf48656addf0438030b80eaa116#code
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
- id: title-line
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 5
  has: '@title CurveTwocryptoOptimized'
  says: the contract's title line names CurveTwocryptoOptimized
  for:
  - name
- id: permit-head
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: line 1366 declares permit
  for:
  - what
- id: permit-body
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1366
  - 1410
  has: ecrecover(
  says: the body of permit calls ecrecover
  for:
  - justification
  - what
- id: deadline
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit requires the block time not to pass the deadline argument
  for:
  - notes
- id: compare
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit calls the internal approval for the owner argument
  for:
  - justification
  - what
- id: approve-head
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: def approve(
  says: line 1352 declares approve
  for:
  - what
- id: approve-act
  source: '0xb961628df82adbf48656addf0438030b80eaa116'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve calls the internal approval for the caller
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xb961628df82adbf48656addf0438030b80eaa116'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes (the ERC-1271 selector)
  for:
  - what
- id: supply
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: nonce
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  fn: nonces(address)(uint256)
  args:
  - '0xC6cEC2475320162A011A11d32F6244d2023f9532'
  is: '0'
  says: the nonce of the throwaway owner reads 0
  for:
  - notes
- id: valid
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  data: '0xd505accf000000000000000000000000c6cec2475320162a011a11d32f6244d2023f9532000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bb821f612dc7e64f5e45c50762918a4faf24bdeff478a033a18331d0acd01965f1f5bb3d82300a55fa9963b9c28de11fe1210542efa6ef2273c23a0be0be04a02'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit with a valid signature of the throwaway owner returns true
  for:
  - what
- id: changed
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  data: '0xd505accf000000000000000000000000c6cec2475320162a011a11d32f6244d2023f9532000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bb821f612dc7e64f5e45c50762918a4faf24bdeff478a033a18331d0acd01965f1f5bb3d82300a55fa9963b9c28de11fe1210542efa6ef2273c23a0be0be04a02'
  reverts: true
  says: the same call with the value changed after signing reverts
  for:
  - what
- id: stub-bad
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  data: '0xd505accf000000000000000000000000c6cec2475320162a011a11d32f6244d2023f9532000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ceedee2980b90d9614be2879af8cc5c84bffb6281edae3cfb06afa6c7f78fe3d47b2de8af70fe3192d81eee3bb08de64aeb2210834ee0545952141ecf0c155280'
  override:
    '0xc6cec2475320162a011a11d32f6244d2023f9532':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a signature of another key reverts, also when the owner address holds code that returns the ERC-1271 magic
    value
  for:
  - what
- id: nostub-bad
  call: '0xb961628df82adbf48656addf0438030b80eaa116'
  data: '0xd505accf000000000000000000000000c6cec2475320162a011a11d32f6244d2023f9532000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ceedee2980b90d9614be2879af8cc5c84bffb6281edae3cfb06afa6c7f78fe3d47b2de8af70fe3192d81eee3bb08de64aeb2210834ee0545952141ecf0c155280'
  reverts: true
  says: the same call without that code at the owner reverts too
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
- who: r-0xb961628d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares the ecrecover result with the owner; approve is a direct
    call to the same internal approval.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (line 1366-1410) asserts ecrecover(...) == _owner (1406) then _approve(_owner...) (1409); approve (1352) calls _approve(msg.sender...) (1361); no 1626ba7e; valid call returns true at the block."
  claims: "46652a1090a76b7897abc73209a567f907b2f7119623238ef5b4bc2265a9de17"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner argument; approve is the direct call to the same internal approval. Total supply reads 0. A valid signature returns true; a changed value reverts. A signature of another key reverts, also when the owner holds code.

## Evidence

- [permit](https://etherscan.io/address/0xb961628df82adbf48656addf0438030b80eaa116#code) compares the ecrecover result with the owner argument.

## Reviewer notes

### Mechanism

permit-body, deadline and compare show the guards of permit; permit-act and approve-act show both paths reach the internal approval; valid, changed, stub-bad and nostub-bad show permit runs for a valid signature and reverts otherwise with or without code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: nonce reads 0 for the throwaway owner (nonce); the contract's runtime holds no 1626ba7e bytes (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
