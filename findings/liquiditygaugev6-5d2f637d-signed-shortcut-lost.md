---
id: liquiditygaugev6-5d2f637d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5d2f637d00491d9faa1fe2a597c5416c964b4889#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: ecrec
  source: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature check of the signed approval is a recovery compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 18446744073709551615
  - 27
  - '0xd1ac11276315dec196a932ee77adac11d2a5648e6adcf870ccfa8c1fcee5b1e7'
  - '0x268cb703677c0fb893eb67a34123cecb7063658288be0fd738e32a9569ae40ea'
  is: true
  says: the signed approval is accepted for a valid signature by the owner's key
  for:
  - evidence-1
- id: nostub
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 18446744073709551615
  - 27
  - '0xd1ac11276315dec196a932ee77adac11d2a5648e6adcf870ccfa8c1fcee5b1e7'
  - '0x268cb703677c0fb893eb67a34123cecb7063658288be0fd738e32a9569ae40ea'
  reverts: true
  says: the same call with the owner at an address with no code is refused
  for:
  - what
- id: stub
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 18446744073709551615
  - 27
  - '0xd1ac11276315dec196a932ee77adac11d2a5648e6adcf870ccfa8c1fcee5b1e7'
  - '0x268cb703677c0fb893eb67a34123cecb7063658288be0fd738e32a9569ae40ea'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with the owner given code that answers the ERC-1271 magic value is refused the same way
  for:
  - what
- id: direct
  call: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's own approve call is accepted
  for:
  - action
  - justification
  - what
- id: directsrc
  source: '0x5d2f637d00491d9faa1fe2a597c5416c964b4889'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5d2f637d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit ends in assert ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub/nostub reverts, direct approve (line 527) works; supply 0 and is_killed false stated from reads"
  claims: "157f048915c25a6fa241b8399899d6c08025c77d3a77193772bb2fee74268ed9"
related: []
---

## What happens

The signed approval accepts a signature only if its recovery equals the owner; an owner with code is not asked. A holder whose account takes real code can no longer use it, but approve by direct call still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x5d2f637d00491d9faa1fe2a597c5416c964b4889#code) compares the recovered signer with the owner.

## Reviewer notes

### Mechanism

ecrec shows the signed approval ends in a recovery compared with the owner. live shows a valid signature is accepted; nostub and stub show the same refusal with and without ERC-1271-answering code at the owner. direct and directsrc show approve by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: giving the owner code that answers the magic value does not change the refusal, so no ERC-1271 path asked for owners with code in this call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
