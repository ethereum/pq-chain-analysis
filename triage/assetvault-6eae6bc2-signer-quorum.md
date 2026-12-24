---
id: assetvault-6eae6bc2-signer-quorum
format: 2
title: "Asset vault pays withdrawals on validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged validator keys withdraw what the vault holds; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a"
  name: "AssetVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a#code
  proxy_of: "0xab3d96237328385f8988166c6d7788a63f48dda6"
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
action: "Upgrade the vault so that a withdrawal also needs a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xab3d96237328385f8988166c6d7788a63f48dda6"
  file: "src/AssetVault.sol"
  line: 706
  has: "ECDSA.tryRecoverCalldata("
  says: "each signature is recovered with ECDSA only"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0xab3d96237328385f8988166c6d7788a63f48dda6"
  file: "src/AssetVault.sol"
  line: 716
  has: "if (validator == recovered) {"
  says: "the recovered address is matched against the listed validators"
  for:
  - evidence-1
  - what
- id: "power"
  source: "0xab3d96237328385f8988166c6d7788a63f48dda6"
  file: "src/AssetVault.sol"
  line: 722
  has: "if (power < requiredPower) {"
  says: "the summed power of matched validators must reach the required power"
  for:
  - what
- id: "addset"
  source: "0xab3d96237328385f8988166c6d7788a63f48dda6"
  file: "src/AssetVault.sol"
  lines: [247, 250]
  has: "function addValidators("
  says: "addValidators registers a new validator list, for the VALIDATOR_ROLE holder"
  for:
  - justification
  - action
- id: "role"
  call: "0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0x8d91b670579d36a5ff7ef8b7e6529a70d32588a5"]
  is: "true"
  says: "0x8d91b670579d36a5ff7ef8b7e6529a70d32588a5 holds VALIDATOR_ROLE"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- assetvault-6eae6bc2-rotate-signer-before-migrating
---

## What happens

This vault pays out a withdrawal when validators with enough power have signed it with ECDSA. A quantum attacker who derives those keys can withdraw what the vault holds.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xab3d96237328385f8988166c6d7788a63f48dda6#code) recovers each signature with ECDSA and adds the power of the listed validator it matches.

## Reviewer notes

### Mechanism

The address is the live proxy of AssetVault; its EIP-1967 slot points to the implementation and the initializer slot is 1. _verifyValidatorSignature (AssetVault.sol 684-725) recovers each signature with ECDSA.tryRecoverCalldata, matches it against the supplied validator list, and requires the summed power to reach the required power stored for that list's hash. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xab3d96237328385f8988166c6d7788a63f48dda6
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xab3d96237328385f8988166c6d7788a63f48dda6 can upgrade: _authorizeUpgrade in AssetVault does not always revert
- Sourcify for 0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a: verified, name ERC1967Proxy
- Sourcify for 0xab3d96237328385f8988166c6d7788a63f48dda6: verified, name AssetVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
