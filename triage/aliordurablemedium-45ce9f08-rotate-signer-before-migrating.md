---
id: aliordurablemedium-45ce9f08-rotate-signer-before-migrating
format: 2
title: Stored owner key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner moves to real code; a signed transferOwnership call can replace the owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  name: AliorDurableMedium
  code: verified
  code_url: https://etherscan.io/address/0x45ce9f08b31e7d05cb648480531cf4c3c929904d#code
  copies: 2
  family: 6e479259471c247411455dad904ec91d
  upgradeable: 'no'
  admin: '0xab44050cbf84371e978dcc959fbb7acacd418133'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the owner with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  line: 73
  has: contract AliorDurableMedium {
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  line: 114
  has: ECDSA.recover(ethSignedMessageHash, signature)
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  line: 116
  has: require(recoveredAddress == owner,
  says: the recovered address must equal owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  lines:
  - 210
  - 214
  has: function transferOwnership(address _newOwner, bytes memory _signature)
  says: transferOwnership is a signed call
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  fn: owner()(address)
  is: '0xab44050cbf84371e978dcc959fbb7acacd418133'
  says: the stored owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0xab44050cbf84371e978dcc959fbb7acacd418133'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0xab44050cbf84371e978dcc959fbb7acacd418133'
  is: 0
  says: the owner account has sent no transaction
  for:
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
- who: r-0x45ce9f08, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the owner moves to real code; a signed transferOwnership call
    can replace the owner first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (AliorDurableMedium.sol:114-116) requires ECDSA recovery == owner; owner has no code, nonce 0; transferOwnership (210-214) is signed by owner and has no ifNotRetired guard."
  claims: "6d6117065375084271ba92b12cdef71453c1a56927365cada6c65788516c43c4"
related: []
---

## What happens

Each signed call recovers its signer with ecrecover and must equal the stored owner. The owner account holds no code and has sent no transaction at the block. A transferOwnership call signed by the current owner replaces it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x45ce9f08b31e7d05cb648480531cf4c3c929904d#code) compares the recovered address with the stored owner.

## Reviewer notes

### Mechanism

recover and verify show the recovered address is compared with the stored owner; rotate shows transferOwnership takes the owner's signature; owner, owner-code and owner-nonce read the owner and its account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No claim is made about an ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read under the census's ruling on #6162 (8156439433): unfixed third-party: only signatures of the owner's key replace it, and others submit its signed calls.
