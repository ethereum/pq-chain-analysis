---
id: liquityproduct-501ace84-rotate-signer-before-migrating
format: 2
title: Claim signing keys must be replaced before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of an authorized signer stop counting once its account takes real code, so it is replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501ace84be589758f88512e02ae9969d490facbc'
  name: LiquityProduct
  code: verified
  code_url: https://etherscan.io/address/0x501ace84be589758f88512e02ae9969d490facbc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the signer key before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x501ace84be589758f88512e02ae9969d490facbc'
  file: contracts/products/BaseProduct.sol
  lines:
  - 313
  - 314
  has: ECDSA.recover(hash, signature)
  says: submitClaim recovers the signer with ECDSA and requires it to be authorized
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x501ace84be589758f88512e02ae9969d490facbc'
  file: contracts/products/BaseProduct.sol
  lines:
  - 445
  - 447
  has: function addSigner(address signer) external onlyGovernance
  says: addSigner is restricted to governance
  for:
  - action
- id: rem
  source: '0x501ace84be589758f88512e02ae9969d490facbc'
  file: contracts/products/BaseProduct.sol
  lines:
  - 456
  - 457
  has: function removeSigner(address signer) external onlyGovernance
  says: removeSigner is restricted to governance
  for:
  - action
- id: gcall
  call: '0x501ace84be589758f88512e02ae9969d490facbc'
  fn: governance()(address)
  is: '0xc47911f768c6fe3a9fe076b95e93a33ed45b7b34'
  says: governance reads this address
  for:
  - notes
- id: gcode
  code: '0xc47911f768c6fe3a9fe076b95e93a33ed45b7b34'
  is: contract
  says: the governance address holds code
  for:
  - notes
- id: log
  logs: '0x501ace84be589758f88512e02ae9969d490facbc'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  topics:
  - '0x000000000000000000000000a32b8838ba639a1a8a70c149a924c8bc07d803a7'
  from: 13463686
  to: 13463686
  count: 1
  says: SignerAdded logged the signer in this block
  for:
  - what
- id: auth
  call: '0x501ace84be589758f88512e02ae9969d490facbc'
  fn: isAuthorizedSigner(address)(bool)
  args:
  - '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: 'true'
  says: that signer is authorized at the block
  for:
  - justification
  - what
- id: scode
  code: '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: claim
  source: '0x501ace84be589758f88512e02ae9969d490facbc'
  file: contracts/products/BaseProduct.sol
  lines:
  - 316
  - 322
  has: _policyManager.burn(policyID);
  says: after the signer check submitClaim burns the policy and sends the claim to the escrow
  for:
  - what
- id: unlocked
  call: '0x501ace84be589758f88512e02ae9969d490facbc'
  fn: governanceIsLocked()(bool)
  is: 'false'
  says: governanceIsLocked reads false at the block
  for:
  - notes
- id: fn
  source: '0x501ace84be589758f88512e02ae9969d490facbc'
  file: contracts/products/BaseProduct.sol
  lines:
  - 296
  - 323
  has: function submitClaim(
  says: 'the whole submitClaim body: it checks the signature with ECDSA.recover and an authorized-signer requirement,
    then burns the policy'
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x501ace84, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card never names the signer address and says ''the signer'' as if sole; the log check
    is filtered to one signer in one block and shows nothing about other authorized signers; say ''a signer (0xa32b...)''
    or show the signer set; action: no check that governance is unlocked (governanceIsLocked() is false at the block)
    and governance is a contract (Safe-style proxy), so who can really call addSigner is not shown; reach belongs
    in Questions; rating: signed approvals issued to policyholders a (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: signed claims need a signature from a signer the contract stores;
    the first refuter''s objections were handled and a reviewer''s rejection (the function named with no check on
    its declaration, no whole-function check of the ECDSA recovery) was fixed by the author afterwards, with who
    reaches addSigner and the held-approval question left in Questions, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim (BaseProduct.sol:313-314) recovers with ECDSA and requires an authorized signer; a signer read at the block is authorized, codeless, nonce 0; Questions list the unread governance reach."
  claims: "42c76ab057a2b386b4108838b9bcc76b0179d97ce174fb3441e0aa8b7ba72a52"
related: []
---

## What happens

submitClaim recovers the signature with ECDSA, requires an authorized signer, then burns the policy. A signer read at the block (named in check log) is authorized, holds no code and has sent no transaction. If a signer's account takes real code, EIP-8151 stops its signatures.

## Evidence

- [submitClaim](https://etherscan.io/address/0x501ace84be589758f88512e02ae9969d490facbc#code) recovers the signature with ECDSA and requires an authorized signer.

## Reviewer notes

### Mechanism

fn shows the whole claim function and recover its recovery line; claim shows the burn; add and rem show the setters; log, auth, scode and snonce read one signer; gcall, gcode and unlocked read governance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn shows the whole submitClaim body: the signature goes to ECDSA.recover and no other signature check appears in it.

### Questions

- Who can call addSigner: governance reads an address that holds code (gcall, gcode); how it reaches addSigner is not read.
- Whether a held signed approval can be submitted after its signer migrates is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
