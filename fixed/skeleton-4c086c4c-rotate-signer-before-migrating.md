---
id: skeleton-4c086c4c-rotate-signer-before-migrating
format: 2
title: Whitelist mint proofs rest on an owner key that must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: The owner key signs the proofs; the owner can hand ownership to another account with transferOwnership.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  name: skeleton
  code: verified
  code_url: https://etherscan.io/address/0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246#code
  copies: 1
  upgradeable: 'no'
  admin: '0x366c05c50f0ee1c4dbfe275911cceae5722d1143'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  file: Skeleton.sol
  line: 16
  has: contract skeleton is Ownable, ERC721A, ReentrancyGuard {
  says: the contract's declaration
  for:
  - name
- id: mintwl
  source: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  file: Skeleton.sol
  lines:
  - 68
  - 72
  has: require(isValidProof(_msgSender(), proof), "User has no valid proof");
  says: mintWhitelist requires a valid proof for the sender
  for:
  - justification
  - what
- id: proof
  source: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  file: Skeleton.sol
  lines:
  - 109
  - 112
  has: return owner() == data.toEthSignedMessageHash().recover(proof);
  says: isValidProof compares owner() with the address recovered from the proof
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  file: Ownable.sol
  lines:
  - 69
  - 72
  has: _transferOwnership(newOwner);
  says: transferOwnership is owner-only and writes the new owner
  for:
  - justification
  - what
- id: owner
  call: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  fn: owner()(address)
  is: '0x366c05c50f0ee1c4dbfe275911cceae5722d1143'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-code
  code: '0x366c05c50f0ee1c4dbfe275911cceae5722d1143'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0x366c05c50f0ee1c4dbfe275911cceae5722d1143'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: supply
  call: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  fn: totalSupply()(uint256)
  is: 97
  says: total supply
  for:
  - what
- id: max
  call: '0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246'
  fn: maxSupply()(uint256)
  is: 3333
  says: max supply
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
- who: r-0x4c086c4c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner key signs the proofs; the owner can hand ownership to another
    account with transferOwnership.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Skeleton.sol:68-72,109-112 mintWhitelist needs a proof recovering to owner(); owner is an EOA with nonce 18; Ownable.sol:69-72 transferOwnership is onlyOwner; supply 97 of 3333 read."
  claims: "4651176d44ffc1efcf0c9aedf51329d16a59841f84e88866d81b827c81f86836"
related: []
---

## What happens

mintWhitelist requires a proof that recovers with ECDSA to the owner. The owner account holds no code and has sent transactions; transferOwnership is owner-only. Total supply reads 97 and max supply reads 3333.

## Evidence

- [isValidProof](https://etherscan.io/address/0x4c086c4c1f3d7805161d0f0bca3a1f47424b4246#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

mintwl and proof show the signed path; owner, owner-code and owner-nonce read the signer account; transfer shows how the signer is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
