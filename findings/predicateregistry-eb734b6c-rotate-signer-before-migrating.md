---
id: predicateregistry-eb734b6c-rotate-signer-before-migrating
format: 2
title: Predicate attesters must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an attester moves its account to real code; the owner can register a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb734b6cd13790ab2b2fb43400bd6635d9ba0299'
  name: PredicateRegistry
  project: predicate
  code: verified
  code_url: https://etherscan.io/address/0x1f5bc012d9259c4a91e21116eb2e7f089343812a#code
  proxy_of: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc03c7a18eb6803650f8521b5591110213e9f4936'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register a new attester key with registerAttester before an attester's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: src/PredicateRegistry.sol
  line: 266
  has: address recoveredAttester = ECDSA.recover(messageHash, _attestation.signature);
  says: validateAttestation recovers the attester's address from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: src/PredicateRegistry.sol
  lines:
  - 267
  - 271
  has: isAttesterRegistered[recoveredAttester]
  says: the recovered address must match the attester and be registered
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: register
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: src/PredicateRegistry.sol
  lines:
  - 91
  - 98
  has: ) external onlyOwner {
  says: registerAttester lets the owner add an attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deregister
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: src/PredicateRegistry.sol
  lines:
  - 107
  - 124
  has: isAttesterRegistered[_attester] = false;
  says: deregisterAttester lets the owner remove an attester
  for:
  - evidence-2
- id: none
  call: '0xeb734b6cd13790ab2b2fb43400bd6635d9ba0299'
  fn: getRegisteredAttesters()(address[])
  is: []
  says: no attester is registered at the block
  for:
  - what
- id: owner
  call: '0xeb734b6cd13790ab2b2fb43400bd6635d9ba0299'
  fn: owner()(address)
  is: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  says: the registry's owner is the Safe 0x8a3c2193
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - action
  - what
- id: safeowners
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: getOwners()(address[])
  is:
  - '0xa283ad6f064227944061442ba4975aad315985e5'
  - '0x949a718aca94eb060abb4c59b05995e257666f7f'
  - '0xfb37a6bc0dc1c52900a8e50a2d6d1b7a59cea02c'
  - '0x110b66ea6f97c0391eeffdd19cd0cfd73e9871fa'
  says: the owner Safe has 4 owners
  for:
  - what
- id: safenonce
  call: '0x8a3c2193521cf895d77c8dedb290fc5e19126fde'
  fn: nonce()(uint256)
  is: 20
  says: the owner Safe has executed 20 transactions, so it is live
  for:
  - what
- id: team
  source: '0x1f5bc012d9259c4a91e21116eb2e7f089343812a'
  file: src/PredicateRegistry.sol
  line: 11
  has: Predicate Labs, Inc (https://predicate.io)
  says: the verified source names Predicate Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eb734b6c-b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Predicate registry proxy accepts only ECDSA attestations from registered attesters; none registered
    at the block, and the owner 2-of-4 Safe can register one; dormant INFORMATIONAL notice. Correction: the card
    check found the notes'' claim that the Safe can upgrade the proxy wrong (its ProxyAdmin is owned by a second
    ProxyAdmin); the clause was dropped and a fresh refuter agrees'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAttestation (src/PredicateRegistry.sol:266-271) needs ECDSA.recover to return a registered attester; registerAttester is onlyOwner, and the node shows no attesters and a 2-of-4 Safe owner."
  claims: "160d65d4f493ec8fb4a4d9d165df00693ba2a4628bb3125fd2c2be82f7fd7fbd"
related: []
---

## What happens

This registry accepts an attestation only when its ECDSA signature recovers a registered attester. No attester is registered now, so none passes; the owner, a 2-of-4 Safe, can register one. An attester whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [validateAttestation](https://etherscan.io/address/0x1f5bc012d9259c4a91e21116eb2e7f089343812a#code) recovers the signer with ECDSA and requires it to be a registered attester.
- [registerAttester](https://etherscan.io/address/0x1f5bc012d9259c4a91e21116eb2e7f089343812a#code) lets the owner add an attester, and deregisterAttester removes one.

## Reviewer notes

### Mechanism

validateAttestation (PredicateRegistry.sol, lines 247-286) checks expiry and UUID, hashes the statement with msg.sender, recovers the signer with OpenZeppelin ECDSA.recover (which calls the ecrecover precompile, ECDSA.sol line 148), requires it to equal the attestation's attester (line 267) and to be in isAttesterRegistered (lines 268-271), then marks the UUID used. registerAttester and deregisterAttester (lines 91-125) are onlyOwner. At the block getRegisteredAttesters() is empty, so the path is dormant; the owner is the Safe 0x8a3c2193 (v1.3.0, threshold 2 of 4 owners, Safe nonce 20), and it can register attesters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for attesters with code: validateAttestation has none (lines 265-271).
- Ruled out: a direct path without a signature: no other function marks a statement validated.
- Ruled out: the path closed for good: the owner Safe is live (nonce 20) and registerAttester can add an attester.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas forwarded.
- Ruled out: the implementation 0x1f5bc012 itself: not initialized and not in use; this proxy is the address in use (owner set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
