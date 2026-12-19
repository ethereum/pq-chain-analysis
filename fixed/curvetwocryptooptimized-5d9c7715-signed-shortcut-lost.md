---
id: curvetwocryptooptimized-5d9c7715-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit route is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x5d9c77157ca1f70751746cc0344c8f9a94163119#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; permit then stops working.
evidence_level: source
checks:
- id: ecrec
  source: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA recovery to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's allowance
  for:
  - evidence-2
- id: valid
  call: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4102444800'
  - '28'
  - '0x397935ddffc50ab964d9d4108db6e7b273bb55756879b2a36ceb80f2c54b6d67'
  - '0x11a5ce20808f4bd1bca796283bcaca25ef067386c65b1afd5c12dd7b031e7fcc'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - notes
- id: stub
  call: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000002'
  - '7'
  - '4102444800'
  - '28'
  - '0x397935ddffc50ab964d9d4108db6e7b273bb55756879b2a36ceb80f2c54b6d67'
  - '0x11a5ce20808f4bd1bca796283bcaca25ef067386c65b1afd5c12dd7b031e7fcc'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with code that answers the ERC-1271 magic value at the owner, a signature not made over these arguments
    is refused
  for:
  - justification
  - what
- id: approve
  call: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5d9c77157ca1f70751746cc0344c8f9a94163119'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5d9c7715, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (CurveTwocryptoOptimized.vy:1406); stub reverts with ERC-1271 code at owner; approve (line 1361) works; supply 0 and valid permit read, so live."
  claims: "964f5a9e08728143d3444faaf79e7ba4616bf25f93de9cb6b473e3a610dee5a8"
related: []
---

## What happens

The contract accepts a permit only if ECDSA recovery returns the owner, with no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 at the block, so no one holds a balance yet.

## Evidence

- [permit](https://etherscan.io/address/0x5d9c77157ca1f70751746cc0344c8f9a94163119#code) requires the ECDSA recovery to equal the owner.
- [approve](https://etherscan.io/address/0x5d9c77157ca1f70751746cc0344c8f9a94163119#code) lets the holder set an allowance directly.

## Reviewer notes

### Mechanism

ecrec reads the recovery compared with the owner. valid shows a throwaway key's permit signature is accepted today; stub shows that code answering the ERC-1271 magic value at the owner does not make a signature by another key pass. approve shows the direct call works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows the permit reverts for an owner that has code answering the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
