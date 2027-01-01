---
id: aliordurablemedium-45ce9f08-rotate-signer-before-migrating
format: 2
title: Stored owner key must be rotated before its account takes real code
status: confirmed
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
  family: '6e479259471c247411455dad904ec91d'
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
- id: not-retired
  call: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  fn: upgradedVersion()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no upgraded version is set, so the contract is not retired
  for:
  - what
  - evidence-2
- id: doc-count
  call: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  fn: getDocumentCount()(uint256)
  is: 430
  says: 430 documents are published
  for:
  - evidence-2
- id: last-doc
  call: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  data: '0x3f9b250a00000000000000000000000000000000000000000000000000000000000001ae'
  is: '0x00000000000000000000000000000000000000000000000000000000000001ae00000000000000000000000000000000000000000000000000000000000000e048852c7923d7b704d4294e50dc5cca6d4892777f7ebe44a7fcc9f922d37adfe8000000000000000000000000ab44050cbf84371e978dcc959fbb7acacd418133000000000000000000000000ccea51c37e04c46bf4ab267b9675d7fe2277a637000000000000000000000000000000000000000000000000000000000167d56900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041526567756c616d696e2050726f6d6f636a69202d204b6f6e746f204d65676120204f737a637ac499646e6fc59b63696f776520e280932035322e20656479636a6100000000000000000000000000000000000000000000000000000000000000'
  says: document 430 was published by the stored owner at block 23,582,057 (0x167d569) and is not cancelled
  for:
  - evidence-2
- id: retired-guard
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  lines:
  - 120
  - 121
  has: 'modifier ifNotRetired() { require(upgradedVersion == address(0), "Contract is retired");'
  says: ifNotRetired lets a call through only while no upgraded version is set
  for:
  - what
- id: publish
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  lines:
  - 220
  - 226
  has: 'function addDocument( string memory _fileName, bytes32 _contentHash, bytes memory _signature ) public ifNotRetired ifCorrectlySigned('
  says: publishing a document is a signed call, open while the contract is not retired
  for:
  - what
  - evidence-3
- id: cancel
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  lines:
  - 251
  - 253
  has: 'function cancelDocument(uint _documentId, bytes memory _signature) public ifNotRetired ifCorrectlySignedWithNonce("cancelDocument", abi.encode(_documentId), _signature)'
  says: cancelling a document is a signed call, open while the contract is not retired
  for:
  - what
  - evidence-3
- id: retire
  source: '0x45ce9f08b31e7d05cb648480531cf4c3c929904d'
  file: AliorDurableMedium.sol
  lines:
  - 262
  - 264
  has: 'function retire(address _upgradedVersion, bytes memory _signature) public ifNotRetired ifCorrectlySignedWithNonce("retire", abi.encode(_upgradedVersion), _signature)'
  says: retiring the contract is a signed call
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (AliorDurableMedium.sol:114-116) accepts only the stored owner; addDocument, cancelDocument, retire and transferOwnership all pass it; upgradedVersion() is zero, so they still run."
  claims: "a5bd1ef410d0a0b30061f318549fed135755e40adbb3b52254380b7f099fdb6f"
related: []
---

## What happens

Each signed call recovers its signer with ecrecover and must equal the stored owner, an account with no code. The contract is not retired, so its signed calls still run. Once the owner's account takes real code, publishing and cancelling documents stop, and so do retiring and transferOwnership.

## Evidence

- [verifySignature](https://etherscan.io/address/0x45ce9f08b31e7d05cb648480531cf4c3c929904d#code) compares the recovered address with the stored owner.
- [The contract](https://etherscan.io/address/0x45ce9f08b31e7d05cb648480531cf4c3c929904d#readContract) is not retired and holds 430 documents; the last was published at block 23,582,057.
- [addDocument and cancelDocument](https://etherscan.io/address/0x45ce9f08b31e7d05cb648480531cf4c3c929904d#code) each take the owner's signature and run only while the contract is not retired.

## Reviewer notes

### Mechanism

recover and verify show the recovered address is compared with the stored owner; rotate shows transferOwnership takes the owner's signature; owner, owner-code and owner-nonce read the owner and its account. not-retired, doc-count and last-doc show the contract still in use (no upgraded version, 430 documents, the last signed by the stored owner at block 23,582,057); retired-guard, publish, cancel and retire show which signed calls stop with the owner's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No claim is made about an ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read under the census's ruling on #6162 (8156439433): unfixed third-party: only signatures of the owner's key replace it, and others submit its signed calls.
- 2026-12-31: added that the contract is not retired and its signed calls still run, and what stops (#6856).
