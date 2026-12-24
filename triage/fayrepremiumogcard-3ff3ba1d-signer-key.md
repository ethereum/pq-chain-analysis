---
id: fayrepremiumogcard-3ff3ba1d-signer-key
format: 2
title: "Fayre membership cards mint on one validator's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key mints membership cards; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d"
  name: "FayrePremiumOGCard"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d#code
  proxy_of: "0x352a5b86caea50d6740dc1e13646dbcb073c4724"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x447321a94c77882415b36870bf344b5f3b115015"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum signature on each claim."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x352a5b86caea50d6740dc1e13646dbcb073c4724"
  file: "contracts/FayreMembershipCard721.sol"
  line: 198
  has: "if (isValidator[ecrecover(generatedHash, v[i], r[i], s[i])])"
  says: "each signature is recovered with ECDSA and counts only if the signer is a stored validator"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0x352a5b86caea50d6740dc1e13646dbcb073c4724"
  file: "contracts/FayreMembershipCard721.sol"
  line: 201
  has: "require(validationChecks >= validationChecksRequired, \"Not enough validation checks\");"
  says: "the claim needs validationChecksRequired validator signatures"
  for:
  - evidence-1
  - what
- id: "required"
  call: "0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d"
  fn: "validationChecksRequired()(uint256)"
  args: []
  is: "1"
  says: "one validator signature is required at the block"
  for:
  - evidence-1
  - what
- id: "setval"
  source: "0x352a5b86caea50d6740dc1e13646dbcb073c4724"
  file: "contracts/FayreMembershipCard721.sol"
  lines: [96, 98]
  has: "function setAddressAsValidator(address validatorAddress) external onlyOwner {"
  says: "the owner adds a validator"
  for:
  - evidence-2
  - justification
  - action
- id: "unsetval"
  source: "0x352a5b86caea50d6740dc1e13646dbcb073c4724"
  file: "contracts/FayreMembershipCard721.sol"
  lines: [100, 102]
  has: "function unsetAddressAsValidator(address validatorAddress) external onlyOwner {"
  says: "the owner removes a validator"
  for:
  - evidence-2
- id: "owner"
  call: "0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d"
  fn: "owner()(address)"
  args: []
  is: "0xa6cb1a2f7b6431aae9b0ba5df0c89a1111972a10"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "supply"
  call: "0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d"
  fn: "totalSupply()(uint256)"
  args: []
  is: "0"
  says: "no card exists at the block"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- fayrepremiumogcard-3ff3ba1d-rotate-signer-before-migrating
---

## What happens

This contract mints a membership card NFT that comes from another chain when one listed validator has signed the claim with ECDSA. A quantum attacker who derives a validator's key can mint cards to itself. None exist here yet.

## Evidence

- [multichainClaim](https://etherscan.io/address/0x352a5b86caea50d6740dc1e13646dbcb073c4724#code) counts each signature whose ECDSA signer is a stored validator and needs validationChecksRequired of them (1 at the block).
- [setAddressAsValidator](https://etherscan.io/address/0x352a5b86caea50d6740dc1e13646dbcb073c4724#code) lets the owner add or remove validators.

## Reviewer notes

### Mechanism

Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x352a5b86caea50d6740dc1e13646dbcb073c4724
- EIP-1967 admin slot at block 26,700,000: 0x447321a94c77882415b36870bf344b5f3b115015
- Sourcify for 0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d: verified, name TransparentUpgradeableProxy
- Sourcify for 0x352a5b86caea50d6740dc1e13646dbcb073c4724: verified, name FayrePremiumOGCard
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
