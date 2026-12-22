---
id: liquiditygaugev6-4b2a6685-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit is the signature path; a holder who moves to real code loses it, and approve by the holder
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4b2a6685bec19bdb28bb0127466809bfe0156114#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the holder's own account before moving that account to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires ecrecover of the digest to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - 1
  from: '0x84B74E8bCB9ae8AcF00d75956B74d0597cfbB01b'
  is: true
  says: a holder approves a spender directly with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: is_killed()(bool)
  args: []
  is: false
  says: the killed flag reads false
  for:
  - what
- id: okperm
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x84B74E8bCB9ae8AcF00d75956B74d0597cfbB01b'
  - '0x00000000000000000000000000000000000000b1'
  - 1
  - 99999999999
  - 28
  - '0xe4472e8ce394eab2d7bda695af7a6f4845ac1297033fd6682299299df1589170'
  - '0x65a354d911656a3af944738432959e70ac1d3c8d7fc7e56dd992d033897e0389'
  says: a valid signature by the owner's key passes permit
  is: true
  for:
  - justification
  - what
- id: badperm
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x84B74E8bCB9ae8AcF00d75956B74d0597cfbB01b'
  - '0x00000000000000000000000000000000000000b1'
  - 2
  - 99999999999
  - 28
  - '0xe4472e8ce394eab2d7bda695af7a6f4845ac1297033fd6682299299df1589170'
  - '0x65a354d911656a3af944738432959e70ac1d3c8d7fc7e56dd992d033897e0389'
  says: the same signature over another value reverts
  reverts: true
  for:
  - what
- id: nocode
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x84B74E8bCB9ae8AcF00d75956B74d0597cfbB01b'
  - '0x00000000000000000000000000000000000000b1'
  - 2
  - 99999999999
  - 28
  - '0xe4472e8ce394eab2d7bda695af7a6f4845ac1297033fd6682299299df1589170'
  - '0x65a354d911656a3af944738432959e70ac1d3c8d7fc7e56dd992d033897e0389'
  says: the same call with no code at the owner reverts
  reverts: true
  for:
  - notes
- id: stubbad
  call: '0x4b2a6685bec19bdb28bb0127466809bfe0156114'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x84B74E8bCB9ae8AcF00d75956B74d0597cfbB01b'
  - '0x00000000000000000000000000000000000000b1'
  - 2
  - 99999999999
  - 28
  - '0xe4472e8ce394eab2d7bda695af7a6f4845ac1297033fd6682299299df1589170'
  - '0x65a354d911656a3af944738432959e70ac1d3c8d7fc7e56dd992d033897e0389'
  says: with owner code that returns the ERC-1271 magic value the same call still reverts
  reverts: true
  override:
    '0x84b74e8bcb9ae8acf00d75956b74d0597cfbb01b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4b2a6685, the row's refuter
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
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) approves only if ecrecover equals owner; stubbad shows an ERC-1271 stub does not pass; approve works from holder; supply 0, killed false read."
  claims: "1331e4e402e65de824e9e8781ed0a073fa01ee42524e19eca373f67ee84a412d"
related: []
---

## What happens

The permit function approves a spender when ecrecover of the signature gives the owner. A holder whose account takes real code is no longer recovered, so permit refuses that holder's signatures; approve by the holder still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4b2a6685bec19bdb28bb0127466809bfe0156114#code) approves only when ecrecover gives the owner; there is no other signature check.

## Reviewer notes

### Mechanism

ecrec shows the recovered address compared with the owner. okperm: a valid signature by a throwaway key passes; badperm: the same signature over another value reverts. stubbad: with an owner whose code returns the ERC-1271 magic value, a signature over another value still reverts, same as nocode; approve shows the direct path works for a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No other signature check in permit: stubbad and nocode both revert for a signature that does not recover to the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
