---
id: verifyquest-8ed9a998-rotate-signer-before-migrating
format: 2
title: Quest verifier must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier moves to real code; the owner can replace the key first. The path is
  dormant now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  name: VerifyQuest
  code: verified
  code_url: https://etherscan.io/address/0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117#code
  copies: 3
  family: b492576721262dbfd85b6f6b74c71feb
  upgradeable: 'no'
  admin: '0xdab2ffe554fe42d8ab1aee38cb17e93c41b59ccf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier key with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  file: contracts/VerifyQuest.sol
  lines:
  - 54
  - 61
  has: require(signer == verifier, "invalid signature");
  says: verify recovers the signer with ECDSA, requires the stored verifier, then adds the caller as a verified
    user
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  file: contracts/VerifyQuest.sol
  lines:
  - 47
  - 49
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier key
  for:
  - action
  - evidence-2
  - justification
- id: verifier
  call: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  fn: verifier()(address)
  is: '0x22e6e0cf7966892e24b5764cc603a03801df1ffd'
  says: the stored verifier key at the block
  for:
  - what
- id: verifieroa
  code: '0x22e6e0cf7966892e24b5764cc603a03801df1ffd'
  is: empty
  says: the verifier account has no code at the block
  for:
  - what
- id: vqowner
  call: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  fn: owner()(address)
  is: '0xdab2ffe554fe42d8ab1aee38cb17e93c41b59ccf'
  says: the owner who can call setVerifier
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xdab2ffe554fe42d8ab1aee38cb17e93c41b59ccf'
  min: 703
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: role
  call: '0xa2642df0139faebb1d45526a46d5c54b805be02c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa029d34f4788cf44bc1a02ff78e93b02dd18e538043436a28f4c96606b8b50ca'
  - '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  is: false
  says: the Opening Ceremony does not give this contract the role to add verified users
  for:
  - justification
  - what
- id: addreverts
  call: '0xa2642df0139faebb1d45526a46d5c54b805be02c'
  fn: addVerifiedUser(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  reverts_with: Caller cannot add verified user
  says: the ceremony refuses this contract's call to add a verified user
  for:
  - what
- id: paused
  call: '0xa2642df0139faebb1d45526a46d5c54b805be02c'
  fn: paused()(bool)
  is: true
  says: the Opening Ceremony is paused at the block
  for:
  - what
- id: ocowner
  call: '0xa2642df0139faebb1d45526a46d5c54b805be02c'
  fn: owner()(address)
  is: '0x4d6175d58c5aceef30f546c0d5a557effa53a950'
  says: the ceremony's owner, a Safe
  for:
  - what
- id: grant
  call: '0xa2642df0139faebb1d45526a46d5c54b805be02c'
  data: '0x9000b3d60000000000000000000000008ed9a9980e4c7e87edf8da13fc2ba53802bba117'
  from: '0x4d6175d58c5aceef30f546c0d5a557effa53a950'
  is: 0x
  says: addVerifier(this contract) succeeds when the ceremony's owner calls it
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
- who: r-8ed9a998, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: VerifyQuest verify checks a plain ECDSA signature against the stored verifier
    key (no ERC-1271); the owner, a live account with no code, can replace it with setVerifier. Dormant: the contract
    lacks the ceremony''s role, which the ceremony''s 2-of-4 Safe can grant. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ECDSA.recover == verifier (VerifyQuest.sol:54-61), owner can setVerifier (47-49); node shows role missing, ceremony paused, Safe owner can addVerifier"
  claims: "6cfa41eae700335ef0af40790d1c40fb7fca01fb16e393cc12d2ab3c20a0b533"
related: []
---

## What happens

verify marks a user verified in the Opening Ceremony when one stored verifier key signs, checked with ECDSA. If that account takes real code, verify refuses everyone; an EIP-7702 delegation still works. Dormant now: the paused ceremony denies this contract its role; its owner can grant it.

## Evidence

- [verify](https://etherscan.io/address/0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117#code) recovers the signer with ECDSA and requires it to equal the stored verifier.
- [setVerifier](https://etherscan.io/address/0x8ed9a9980e4c7e87edf8da13fc2ba53802bba117#code) lets the owner replace the verifier key.

## Reviewer notes

### Mechanism

verify (VerifyQuest.sol lines 54-62) hashes Verify(msg.sender, nonce) under EIP-712, recovers the signer with OpenZeppelin ECDSA.recover(digest, v, r, s) and requires it to equal the stored verifier, then calls openingCeremony.addVerifiedUser(msg.sender). The verifier at the block is an account with no code. setVerifier (lines 47-49, onlyOwner) replaces it; the owner is an account with 703 transactions. At the block the Opening Ceremony (0xa2642df0139faebb1d45526a46d5c54b805be02c) does not grant this contract CAN_ADD_VERIFIED_USER, so addVerifiedUser reverts for it, and the ceremony is paused. Its owner, a 2-of-4 Safe (0x4d6175d58c5aceef30f546c0d5a557effa53a950), holds the admin role and can call addVerifier for this contract, which reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verify only calls ECDSA.recover and compares (lines 54-62).
- Ruled out: path closed for good: the ceremony's owner Safe can grant the role again with addVerifier (call from the Safe does not revert), and the ceremony owner can unpause.
- Ruled out: a rated issue: no fixed gas amount; ECDSA.recover uses the precompile through Solidity's ecrecover with all gas.
- Ruled out: holdings: the address holds no ETH and no priced tokens; it is not built to hold funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
