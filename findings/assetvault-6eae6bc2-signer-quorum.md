---
id: assetvault-6eae6bc2-signer-quorum
format: 2
title: "Asset vault pays withdrawals on validators' ECDSA keys"
status: confirmed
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
- id: "not-paused"
  call: "0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a"
  fn: "paused()(bool)"
  is: false
  says: "the vault is not paused at the block"
  for:
  - what
- id: "upgrade-role"
  source: "0xab3d96237328385f8988166c6d7788a63f48dda6"
  file: "src/AssetVault.sol"
  lines: [220, 222]
  has: "internal override(UUPSUpgradeable) onlyRole(UPGRADE_ROLE) {}"
  says: "an UPGRADE_ROLE holder can upgrade the vault"
  for:
  - justification
  - action
- id: "upgrader"
  call: "0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x88aa719609f728b0c5e7fb8dd3608d5c25d497efbb3b9dd64e9251ebba101508", "0x8d91b670579d36a5ff7ef8b7e6529a70d32588a5"]
  is: true
  says: "0x8d91b670 holds UPGRADE_ROLE at the block"
  for:
  - justification
  - action
- id: "mock-held"
  call: "0x9be322b3db23eceb08af4092f9afaef29db515ea"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a"]
  is: 16950000000000000000
  says: "the vault holds 16.95 of a token named STGMOCK at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AssetVault.sol line 706 recovers with ECDSA and line 722 checks summed power; not paused, and UPGRADE_ROLE held by 0x8d91b670 gates the upgrade"
  claims: "44e9828daab6c890858f09690b1ec0cd97b111007a2ef65836683f40df9d5aaf"
related:
- assetvault-6eae6bc2-rotate-signer-before-migrating
---

## What happens

This vault pays out a withdrawal when validators with enough power have signed it with ECDSA. A quantum attacker who derives those keys can withdraw what the vault holds.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xab3d96237328385f8988166c6d7788a63f48dda6#code) recovers each signature with ECDSA and adds the power of the listed validator it matches.

## Reviewer notes

### Mechanism

The address is the live proxy of AssetVault; its EIP-1967 slot points to the implementation and the initializer slot is 1. _verifyValidatorSignature (AssetVault.sol 684-725) recovers each signature with ECDSA.tryRecoverCalldata, matches it against the supplied validator list, and requires the summed power to reach the required power stored for that list's hash. requestWithdraw (line 417) also needs OPERATOR_ROLE and runs while the vault is not paused, which it is not at the block. One account, 0x8d91b670, holds UPGRADE_ROLE. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by that role.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xab3d96237328385f8988166c6d7788a63f48dda6
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xab3d96237328385f8988166c6d7788a63f48dda6 can upgrade: _authorizeUpgrade in AssetVault does not always revert
- Sourcify for 0x6eae6bc2d0e81e3f20bd6d6b66e939dd1294906a: verified, name ERC1967Proxy
- Sourcify for 0xab3d96237328385f8988166c6d7788a63f48dda6: verified, name AssetVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: no ETH; the only token Xatu shows it keeping is 16.95 STGMOCK, unpriced, so it holds nothing priced today.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause, the upgrade role and the vault's holdings read.
