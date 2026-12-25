---
id: validatormanagerupgradeable-9f71303e-signer-key
format: 2
title: "Zilliqa's gateway takes messages on one validator's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key fakes any message; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  name: "ValidatorManagerUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f71303ee8e1aa74dee0bc70a009420953e82915#code
  proxy_of: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb9366e401713664447c3e35ccb3d5dd255daad8c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  file: "contracts/core/SignatureValidator.sol"
  line: 57
  has: "address signer = ethSignedMessageHash.recover(signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "contains"
  source: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  file: "contracts/core/SignatureValidator.sol"
  line: 62
  has: "if (!self.contains(signer)) {"
  says: "each recovered address must be in the stored validator set, else the call reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "quorum"
  source: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  file: "contracts/core/SignatureValidator.sol"
  line: 39
  has: "return count * 3 > self.length() * 2;"
  says: "the signatures must come from more than two thirds of the validators"
  for: [evidence-1, what, notes]
- id: "add"
  source: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  file: "contracts/core-upgradeable/ValidatorManagerUpgradeable.sol"
  lines: [119, 121]
  has: "function addValidator(address user) public onlyOwner returns (bool) {"
  says: "the owner adds a validator by a direct call"
  for: [evidence-2, what, notes]
- id: "remove"
  source: "0x0bf8b3f2a0e5143b28ce288a96874c000fee621a"
  file: "contracts/core-upgradeable/ValidatorManagerUpgradeable.sol"
  lines: [126, 128]
  has: "function removeValidator(address user) external onlyOwner returns (bool) {"
  says: "the owner removes a validator by a direct call"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  fn: "owner()(address)"
  is: "0xb9366e401713664447c3e35ccb3d5dd255daad8c"
  says: "the owner that can change the validator set"
  for: [evidence-2, what, notes]
- id: "validators"
  call: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  fn: "validatorsSize()(uint256)"
  is: "1"
  says: "the validator set has one member"
  for: [what, notes]
- id: "is-val"
  call: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  fn: "isValidator(address)(bool)"
  args: ["0x092a47c0c4041b7abd5ff3db737607ab35a1a3a8"]
  is: "true"
  says: "0x092a47c0 is the validator"
  for: [what, notes]
- id: "do-upgrade"
  call: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  data: "0x4f1ef2860000000000000000000000000bf8b3f2a0e5143b28ce288a96874c000fee621a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb9366e401713664447c3e35ccb3d5dd255daad8c"
  is: "0x"
  says: "an upgrade passes when 0xb936…ad8c calls it"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x9f71303ee8e1aa74dee0bc70a009420953e82915"
  data: "0x4f1ef2860000000000000000000000000bf8b3f2a0e5143b28ce288a96874c000fee621a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: zilliqa's gateway takes messages on one validator's forgeable signature."
  claims: "c8c4c8b8d6777626eb4aabcabf857c7211322696da7adabc30d95f959b06d0fa"
related:
- validatormanagerupgradeable-9f71303e-rotate-signer-before-migrating
---

## What happens

Zilliqa's cross-chain gateway asks this contract whether over two thirds of its validators signed a message with ECDSA. One validator is stored. A quantum attacker who derives that key can fake any message, such as one that pays out bridged tokens.

## Evidence

- The [verified source](https://etherscan.io/address/0x0bf8b3f2a0e5143b28ce288a96874c000fee621a#code) recovers each signature with ECDSA, requires it to be in the validator set and a two-thirds majority.
- The [owner](https://etherscan.io/address/0xb9366e401713664447c3e35ccb3d5dd255daad8c), an account without code, can add and remove validators at any time.

## Reviewer notes

### Mechanism

validateMessageWithSupermajority (161-169) calls SignatureValidator: each signature recovered with OpenZeppelin ECDSA (57), rising signers, each in the stored set (62), three times their count above twice the set's size (39). addValidator, removeValidator and the upgrade are the owner's. The last message was in block 26,275,941. The signed path is live: validators are stored and validateMessageWithSupermajority is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 133 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0bf8b3f2a0e5143b28ce288a96874c000fee621a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xb9366e401713664447c3e35ccb3d5dd255daad8c
- the verified source of 0x0bf8b3f2a0e5143b28ce288a96874c000fee621a can upgrade: _authorizeUpgrade in ValidatorManagerUpgradeable does not always revert
- Sourcify for 0x9f71303ee8e1aa74dee0bc70a009420953e82915: verified, name ERC1967Proxy
- Sourcify for 0x0bf8b3f2a0e5143b28ce288a96874c000fee621a: verified, name ValidatorManagerUpgradeable
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: the set has one.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
