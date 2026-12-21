---
id: positionmanager-c86289e5-rotate-signer-before-migrating
format: 2
title: The signing key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures count when they recover to the stored key, which that key can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  name: PositionManager
  code: verified
  code_url: https://etherscan.io/address/0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61#code
  copies: 3
  family: 7afdbdc52f7751623e850f211cc6d9aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signing key with setNewRebalanceManager before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  file: contracts/swap/PositionManager.sol
  line: 12
  has: contract PositionManager is
  says: the contract is declared PositionManager
  for:
  - name
- id: entry
  source: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  file: contracts/swap/PositionManager.sol
  lines:
  - 142
  - 149
  has: function withdrawFromPositionManager(
  says: the withdrawal function calls _validateSig with the caller and the signature
  for:
  - what
- id: recover
  source: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  file: contracts/swap/PositionManager.sol
  lines:
  - 159
  - 184
  has: require(signer == rebalanceManager, "invalid signature");
  says: the signature is recovered with ECDSA and must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  file: contracts/swap/Rebalancer.sol
  lines:
  - 75
  - 79
  has: function setNewRebalanceManager(address newRebalanceManager) external onlyRebalanceManager
  says: a function replaces the stored key and carries the key-holder modifier
  for:
  - action
  - justification
  - what
- id: guard
  source: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  file: contracts/swap/Rebalancer.sol
  lines:
  - 16
  - 20
  has: require(msg.sender == rebalanceManager
  says: the modifier lets only the stored key call
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61'
  fn: rebalanceManager()(address)
  is: '0x74232E83bcfB48f746a0060A5CC619A026546ee2'
  says: the stored key at the block
  for:
  - what
- id: signer-code
  code: '0x74232e83bcfb48f746a0060a5cc619a026546ee2'
  is: empty
  says: the stored key's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x74232e83bcfb48f746a0060a5cc619a026546ee2'
  is: 2
  says: the stored key has sent 2 transactions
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
- who: r-0xc86289e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures count when they recover to the stored key, which that key can
    replace.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/entry/setter/guard source checks, signer key read via rebalanceManager(), no code, nonce 2. Path state stated: stored key is an EOA that can sign and can replace itself, so the path is not closed."
  claims: "dcd7133d81a92bd2a9bbceefcd496e11a0338cff18e632eef7500813e969e001"
related: []
---

## What happens

A deposit or withdrawal goes through when its ECDSA signature recovers to the stored signing key. That key's account has no code and has sent 2 transactions; the key can replace itself.

## Evidence

- [_validateSig](https://etherscan.io/address/0xc86289e5889ef21ba60dc6d5f1c487ec84fbed61#code) recovers the signature and requires it to equal the stored key.

## Reviewer notes

### Mechanism

Check entry shows the withdrawal function calling the signature check; recover shows the ECDSA recovery and the comparison with the stored key; setter and guard show who replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: signer reads the key through the address itself (signer), then its code (signer-code) and transaction count (signer-nonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
