---
id: contract-13bb74fc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit needs an ECDSA signature by the owner; a holder whose account takes real code loses it, and
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: total supply is not 0
  for:
  - what
- id: selector
  selector: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - evidence-1
- id: permitok
  call: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '27'
  - '0x1baa11fa940da9f301aff35ac4990085c3da25ade0267bed85912f3f6c37e9b2'
  - '0x6233fb9d3aac89bd3cd9b93d3357116e07e217a8291388baf16d4a804f6ab058'
  says: a valid ECDSA signature by the owner is accepted
  is: ''
  for:
  - justification
  - what
- id: permitbad
  call: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000001'
  - '6'
  - '99999999999'
  - '27'
  - '0x1baa11fa940da9f301aff35ac4990085c3da25ade0267bed85912f3f6c37e9b2'
  - '0x6233fb9d3aac89bd3cd9b93d3357116e07e217a8291388baf16d4a804f6ab058'
  reverts_with: '0x4b800e460000000000000000000000009a8027dd91d4ba8461d01846aa2376258256a96f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: the same signature for another value is refused
  for:
  - justification
  - what
- id: permitstub
  call: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000001'
  - '6'
  - '99999999999'
  - '27'
  - '0x1baa11fa940da9f301aff35ac4990085c3da25ade0267bed85912f3f6c37e9b2'
  - '0x6233fb9d3aac89bd3cd9b93d3357116e07e217a8291388baf16d4a804f6ab058'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000009a8027dd91d4ba8461d01846aa2376258256a96f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with ERC-1271-answering code at the owner the refused call is still refused
  for:
  - justification
  - what
- id: stubans
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xbc36789e7a1e281436464229828f817d6612f7b477d66591ff96a9e064bcc98a'
  - 0x
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code returns the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '6'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 'true'
  says: the holder's own approve succeeds
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts only the
    owner''s ECDSA signature, approve works; live (supply nonzero); the refuter was unsure only because the code
    has delegatecalls it did not trace.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok accepts a valid owner signature, permitbad reverts, permitstub with ERC-1271 stub code at the owner reverts the same, and approve from the holder returns true."
  claims: "757fd06d004ebff3674dcf50b23eaddb865e5c8bff52659865a8ac0cafb0418c"
related: []
---

## What happens

The token's permit accepts only a valid ECDSA signature by the owner; owner code that answers ERC-1271 does not change that. A holder whose account takes real code loses permit but can still call approve itself. Total supply is not 0 and a valid signature is accepted.

## Evidence

- [Contract code](https://etherscan.io/address/0x13bb74fc5efe8e3c7b027a7c0a64ad5d69eb08b2#code) holds a permit entry point.

## Reviewer notes

### Mechanism

permitok: a valid owner signature passes. permitbad: a signature that does not match the arguments reverts. permitstub: the same call as permitbad with ERC-1271-answering code at the owner (stubans) reverts the same way. approve: the holder's direct call returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permitstub reverts like permitbad, so none is reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
