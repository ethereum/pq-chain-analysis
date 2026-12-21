---
id: offchainresolver-77fef66b-rotate-signer-before-migrating
format: 2
title: 'Cloaked name resolver: set a new signer before the signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once the signer's account takes real code; the owner can set another signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x77fef66b77d6a44aeccccf911f9864c7b7ca392c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfc622f06efdd0e830d82f30679a3c9302bc7940'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  file: src/OffchainResolver.sol
  has: address signed = ECDSA.recover(hash, sig);
  says: the response is recovered with ECDSA
  line: 87
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  file: src/OffchainResolver.sol
  has: if (signed != signer) {
  says: it must be the stored signer
  line: 88
  for:
  - evidence-1
  - what
- id: set
  source: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  file: src/OffchainResolver.sol
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner sets the signer
  lines:
  - 40
  - 41
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  fn: signer()(address)
  is: '0xdfc622f06efdd0e830d82f30679a3c9302bc7940'
  says: the signer
  for:
  - what
- id: owner
  call: '0x77fef66b77d6a44aeccccf911f9864c7b7ca392c'
  fn: owner()(address)
  is: '0xdfc622f06efdd0e830d82f30679a3c9302bc7940'
  says: the owner is the same account
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0xdfc622f06efdd0e830d82f30679a3c9302bc7940'
  is: empty
  says: it has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77fef66b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Cloaked name resolver: set a new signer before the signer takes real code''. This resolver returns
    a name''s off-chain answer only when the gateway''s response is signed with ECDSA by the stored signer. If the
    signer''s account takes real code, every lookup fails; an EIP-7702 delegation keeps working. The signer is also
    the owner and has no code. Set a new signer with setSigner before moving the signer''s account to real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This resolver returns a name's off-chain answer only when the gateway's response is signed with ECDSA by the stored signer. If the signer's account takes real code, every lookup fails; an EIP-7702 delegation keeps working. The signer is also the owner and has no code.

## Evidence

- [resolveCallback](https://etherscan.io/address/0x77fef66b77d6a44aeccccf911f9864c7b7ca392c#code) recovers the response signer with ECDSA and requires the stored signer; setSigner (owner) replaces it.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; resolveCallback calls _verifyResponse (lines 77-92), which recovers the signer of the response with ECDSA.recover and reverts unless it equals signer. setSigner (40-42, onlyOwner) replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
