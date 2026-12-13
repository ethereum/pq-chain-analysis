---
id: predicateregistry-e15a8ca5-rotate-signer-before-migrating
format: 2
title: Predicate attester keys must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an attester moves its account to real code; the owner can register a new attester
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe15a8ca5bd8464283818088c1760d8f23b6a216e'
  name: PredicateRegistry
  project: predicate
  code: verified
  code_url: https://etherscan.io/address/0x76fe371cce9da65818f17131a1cffbc52652994c#code
  proxy_of: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa4e71b06fbc61dda23e48208f310ef0042cc265d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new attester key with registerAttester and deregister the old one before an attester moves its
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  line: 266
  has: address recoveredAttester = ECDSA.recover(messageHash, _attestation.signature);
  says: the attester is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  lines:
  - 267
  - 271
  has: isAttesterRegistered[recoveredAttester]
  says: the recovered address must equal the named attester and be registered
  for:
  - evidence-1
  - what
- id: reg
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  lines:
  - 91
  - 97
  has: isAttesterRegistered[_attester] = true;
  says: registerAttester adds a new attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: regowner
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  line: 93
  has: ) external onlyOwner {
  says: only the owner can register an attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dereg
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  lines:
  - 107
  - 123
  has: isAttesterRegistered[_attester] = false;
  says: the owner-only deregisterAttester removes an attester
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xe15a8ca5bd8464283818088c1760d8f23b6a216e'
  fn: owner()(address)
  is: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  says: the owner that can replace attesters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 owner signatures
  for:
  - evidence-2
  - what
- id: att0
  call: '0xe15a8ca5bd8464283818088c1760d8f23b6a216e'
  fn: registeredAttesters(uint256)(address)
  args:
  - 0
  is: '0x7f3b43c77d47ff77ac0f8c16bdc11523ec6aa1e7'
  says: the first registered attester
  for:
  - what
- id: att1
  call: '0xe15a8ca5bd8464283818088c1760d8f23b6a216e'
  fn: registeredAttesters(uint256)(address)
  args:
  - 1
  is: '0x1b4c8450cdca95970f54b9418c6c6820913beeb6'
  says: the second registered attester
  for:
  - what
- id: nomore
  call: '0xe15a8ca5bd8464283818088c1760d8f23b6a216e'
  fn: registeredAttesters(uint256)(address)
  args:
  - 2
  reverts: true
  says: there is no third attester
  for:
  - what
- id: code0
  code: '0x7f3b43c77d47ff77ac0f8c16bdc11523ec6aa1e7'
  is: empty
  says: the first attester's account has no code
  for:
  - notes
- id: code1
  code: '0x1b4c8450cdca95970f54b9418c6c6820913beeb6'
  is: empty
  says: the second attester's account has no code
  for:
  - notes
- id: team
  source: '0x76fe371cce9da65818f17131a1cffbc52652994c'
  file: src/PredicateRegistry.sol
  line: 11
  has: '@author Predicate Labs, Inc (https://predicate.io)'
  says: the verified source names Predicate Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e15a8ca5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Predicate PredicateRegistry proxy (implementation 0x76fe371c): attestations recovered with plain
    ecrecover, no ERC-1271; the owner, a 2-of-4 Safe, can register a new attester and deregister the old one before
    an attester migrates. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAttestation trusts only ECDSA.recover of a registered attester (PredicateRegistry.sol:266-271); onlyOwner register/deregister (91-123); owner Safe threshold 2 read on node"
  claims: "206d2fc11b773019e7428e97ff391a2d0c9be58d562146981f84c3858a1f08c6"
related: []
---

## What happens

This registry approves a client contract's call when one of its two registered attesters signs it with ECDSA. An attester whose account moves to real code is no longer accepted; an EIP-7702 delegation keeps working. The owner, a 2-signature Safe, can replace attesters.

## Evidence

- [validateAttestation](https://etherscan.io/address/0x76fe371cce9da65818f17131a1cffbc52652994c#code) recovers the attester with ECDSA and requires it to be registered.
- The [owner](https://etherscan.io/address/0x8a3c2193521cf895d77c8dedb290fc5e19126fde), a Safe that needs two owner signatures, can register and deregister attesters.

## Reviewer notes

### Mechanism

The proxy runs PredicateRegistry. validateAttestation (lines 247-286) checks expiry and UUID, hashes the statement with the calling contract as target (hashStatementSafe, line 221), recovers the signer with OpenZeppelin ECDSA.recover (line 266), requires it to equal the attestation's attester (line 267) and to be registered (lines 268-271), then marks the UUID spent. Under EIP-8151 ecrecover returns nothing for an attester whose account has real code, so ECDSA.recover reverts and every attestation from that attester fails. registerAttester (lines 91-99) and deregisterAttester (lines 107-125) are onlyOwner; the owner at the block is a Safe 1.3.0 proxy with threshold 2 (four owners).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for attesters with code: validateAttestation only calls ECDSA.recover (lines 265-271).
- Ruled out: a direct path without a signature: no function marks a statement valid other than validateAttestation.
- Ruled out: attesters already with code: both registered attesters have empty code at the block, so nothing breaks today.
- Ruled out: a dead owner: owner() is a live Safe with threshold 2; pendingOwner is zero. The proxy is also upgradeable through its ProxyAdmin.
- Ruled out: the implementation 0x76fe371cce9da65818f17131a1cffbc52652994c is its own row; this card covers the proxy in use with its own owner and attesters.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
