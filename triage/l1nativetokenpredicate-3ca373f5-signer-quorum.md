---
id: l1nativetokenpredicate-3ca373f5-signer-quorum
format: 2
title: "LightLink bridge releases ETH on validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged validator keys release the ETH held; the bridge is paused and its multisig can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3ca373f5ecb92ac762f9876f6e773082a4589995"
  name: "L1NativeTokenPredicate"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ca373f5ecb92ac762f9876f6e773082a4589995#code
  proxy_of: "0x468b89d930ca7974196d7195033600b658011756"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures before it reopens."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x468b89d930ca7974196d7195033600b658011756"
  file: "contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol"
  line: 163
  has: "address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "listed"
  source: "0x468b89d930ca7974196d7195033600b658011756"
  file: "contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol"
  lines: [164, 165]
  has: "validValidator(signer)"
  says: "the recovered address must match the listed validator and be registered"
  for:
  - evidence-1
- id: "rotate-modify"
  source: "0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e"
  file: "contracts/bridge/v2/core/L1/L1BridgeRegistry.sol"
  lines: [56, 59]
  has: "function modifyValidators(address[] memory _validators, uint256[] memory _powers) public requireMultisig"
  says: "modifyValidators adds a validator or changes its power, for the multisig"
  for:
  - evidence-2
  - justification
  - action
- id: "rotate-remove"
  source: "0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e"
  file: "contracts/bridge/v2/core/L1/L1BridgeRegistry.sol"
  lines: [65, 68]
  has: "function removeValidators(address[] memory _accounts) public requireMultisig"
  says: "removeValidators removes validators, for the multisig"
  for:
  - evidence-2
- id: "gate"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  fn: "removeValidators(address[])()"
  args: [[]]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Multisig required"
  says: "another caller is refused"
  for:
  - evidence-2
- id: "paused"
  call: "0x3ca373f5ecb92ac762f9876f6e773082a4589995"
  fn: "isPaused()(bool)"
  is: true
  says: "the bridge is paused"
  for:
  - evidence-3
  - what
- id: "power"
  source: "0x468b89d930ca7974196d7195033600b658011756"
  file: "contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol"
  line: 181
  has: "require(cumulativePower >= _powerThreshold"
  says: "the summed power must reach the threshold"
  for:
  - what
- id: "threshold"
  call: "0x624631881655a310adcf0d1336658cc977609b72"
  fn: "consensusPowerThreshold()(uint256)"
  is: 80
  says: "the registry's threshold is 80"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- l1nativetokenpredicate-3ca373f5-rotate-signer-before-migrating
---

## What happens

This bridge releases ETH when registered validators with half of the voting power have signed the withdrawal with ECDSA. It is paused and holds no ETH. Once it reopens, a quantum attacker who derives those keys can take what users deposit.

## Evidence

- [The signature check](https://etherscan.io/address/0x468b89d930ca7974196d7195033600b658011756#code) recovers each signer with ECDSA and requires a registered validator.
- [The registry](https://etherscan.io/address/0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e#code) lets its multisig replace validators with modifyValidators and removeValidators.
- [The bridge](https://etherscan.io/address/0x3ca373f5ecb92ac762f9876f6e773082a4589995#readProxyContract) reports isPaused as true at the block.

## Reviewer notes

### Mechanism

syncWithdraw (L1NativeTokenPredicate.sol, lines 65-96) calls _checkValidatorSignatures (151-183): each signature is recovered with ECDSA (line 163), must equal the validator given at the same place in the list (164) and be registered in the bridge registry (165); power from the registry is summed and must reach consensusPowerThreshold (181, threshold read from the registry at line 87). The registry (L1BridgeRegistry.sol) stores the validator set; modifyValidators (56-62) adds a validator or changes its power and removeValidators (65-71) removes one, both only for its multisig. The bridge is paused (isPaused true); toggleIsPaused (107-109) is multisig-only. Owner of the paused flag, upgrades and recovery() is the same multisig. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 190 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x468b89d930ca7974196d7195033600b658011756
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x468b89d930ca7974196d7195033600b658011756 can upgrade: _authorizeUpgrade in L1NativeTokenPredicate does not always revert
- Sourcify for 0x3ca373f5ecb92ac762f9876f6e773082a4589995: verified, name PredicateProxy
- Sourcify for 0x468b89d930ca7974196d7195033600b658011756: verified, name L1NativeTokenPredicate
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
