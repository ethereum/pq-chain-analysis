---
id: apolloxexchangetreasury-b40eed68-rotate-signer-before-migrating
format: 2
title: Aster treasury claim signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  name: ApolloxExchangeTreasury
  project: aster
  code: verified
  code_url: https://etherscan.io/address/0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7c0a5829ab078c219f2f751a2ab46ab911bbec'
value:
  usd: 110119
  basis: held
activity: {}
impact: liveness
action: Set a new truthHolder with _changeTruthHolder before moving the signer's account to real code.
evidence_level: source
checks:
- id: c1
  source: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  file: /Users/user/workspace/cloud-protocol-eth/contracts/ApolloxExchangeTreasury.sol
  line: 89
  has: return ECDSA.recover(hash, signature);
  says: source recovers the signer with ECDSA
  for:
  - what
- id: c2
  source: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: claim-check
  source: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  file: /Users/user/workspace/cloud-protocol-eth/contracts/ApolloxExchangeTreasury.sol
  has: require(signer == truthHolder, "only accept truthHolder signed message");
  line: 75
  says: claim requires the truthHolder signature
  for:
  - evidence-1
  - what
- id: claim-transfer
  source: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  file: /Users/user/workspace/cloud-protocol-eth/contracts/ApolloxExchangeTreasury.sol
  has: _transfer(to, isETH, currency, amount);
  line: 83
  says: claim pays the signed amount to the signed recipient
  for:
  - evidence-1
  - what
- id: change-th
  source: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  file: /Users/user/workspace/cloud-protocol-eth/contracts/ApolloxExchangeTreasury.sol
  has: function _changeTruthHolder(address newTruthHolder) external onlyOwner {
  line: 102
  says: only the owner can change the signer, to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: th
  call: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  fn: truthHolder()(address)
  is: '0x39194a2ff26bfa1e16f0d4b8a213555be4767d78'
  says: the current signer
  for:
  - what
- id: th-eoa
  code: '0x39194a2ff26bfa1e16f0d4b8a213555be4767d78'
  is: empty
  says: the signer has no code today
  for:
  - justification
- id: owner
  call: '0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786'
  fn: owner()(address)
  is: '0x9b7c0a5829ab078c219f2f751a2ab46ab911bbec'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-safe
  call: '0x9b7c0a5829ab078c219f2f751a2ab46ab911bbec'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe needing three signatures
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b40eed68, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aster treasury claim signer must be replaced before moving to real code. Aster''s treasury pays
    a claim only when its one truthHolder key signs it with ECDSA. If that key''s account moves to real code, claims
    stop until the owner, a 3-of-N Safe, sets a new truthHolder. An EIP-7702 delegation keeps working. Set a new
    truthHolder with _changeTruthHolder before moving the signer''s account to real code. INFORMATIONAL PQ-17 (confirmed),
    re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

Aster's treasury pays a claim only when its one truthHolder key signs it with ECDSA. If that key's account moves to real code, claims stop until the owner, a 3-of-N Safe, sets a new truthHolder. An EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786#code) requires the recovered signer to equal truthHolder and pays the signed amount.
- [_changeTruthHolder](https://etherscan.io/address/0xb40eed68d7d6b3b6d6f4e93de6239b7c53efc786#code) lets the owner set a new signer.

## Reviewer notes

### Mechanism

claim (line 73) recovers the signer of the message with ECDSA (line 89, ecrecover at ECDSA.sol line 169), requires it to equal truthHolder (line 75) and transfers the signed amount (line 83). truthHolder is 0x39194a2f, an account with no code. _changeTruthHolder (line 102, onlyOwner) replaces it; the owner 0x9b7c0a58 is a Safe with threshold 3. The contract holds about $110k.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim checks ECDSA only (lines 75, 89).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
