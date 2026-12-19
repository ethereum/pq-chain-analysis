---
id: assetvault-850a21e4-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop if a validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator key takes real code; the validator manager can add a set without that key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  name: "AssetVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x850a21e4fccbe844d809b270e29b05239c157bda#code
  proxy_of: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Add a validator set of keys that stay without code, and remove the old one, before any current validator migrates.
evidence_level: source
checks:
- id: recover
  source: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  file: src/AssetVault.sol
  line: 706
  has: "(address recovered, ECDSA.RecoverError recoverError, ) = ECDSA.tryRecoverCalldata("
  says: _verifyValidatorSignature recovers each validator signature with ECDSA
  for: [what, evidence-1]
- id: match
  source: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  file: src/AssetVault.sol
  lines: [716, 723]
  has: "if (power < requiredPower) {"
  says: only recovered addresses that match the stored set add power, and the call reverts below the required power
  for: [what, evidence-1]
- id: withdraw
  source: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  file: src/AssetVault.sol
  line: 441
  has: "_verifyValidatorSignature(validators, vars.digest, validatorSignatures);"
  says: requestWithdraw needs the validators' signatures
  for: [what, evidence-1]
- id: add-set
  source: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  file: src/AssetVault.sol
  lines: [247, 250]
  has: ") external onlyRole(VALIDATOR_ROLE) {"
  says: a VALIDATOR_ROLE holder adds a validator set
  for: [justification, action, evidence-2]
- id: remove-set
  source: "0xbee121b1fcdfd271de5746aa1a697c131cb33bde"
  file: src/AssetVault.sol
  lines: [301, 303]
  has: ") external onlyRole(VALIDATOR_ROLE) {"
  says: a VALIDATOR_ROLE holder removes a validator set
  for: [action, evidence-2]
- id: set-power
  call: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  fn: availableValidators(bytes32)(uint256)
  args: ["0x8141d873ff9759ed4e5a2eeb4aadd259f6110c82b662e5f0ed52886b16e3355a"]
  is: "60"
  says: the set added at creation holds total power 60
  for: [what, evidence-3]
- id: set-required
  call: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  fn: validatorRequiredPowers(bytes32)(uint256)
  args: ["0x8141d873ff9759ed4e5a2eeb4aadd259f6110c82b662e5f0ed52886b16e3355a"]
  is: "60"
  says: the set needs power 60, all of its keys
  for: [what, evidence-3]
- id: v1
  code: "0x6cc538784e6050a3e842104d7a50a1faef1db3aa"
  is: empty
  says: the first validator has no code
  for: [what]
- id: v2
  code: "0xda1bb36de3197a9171b2ff7e45bc27809715323b"
  is: empty
  says: the second validator has no code
  for: [what]
- id: v3
  code: "0xf29cc2e03da7aea7036f44ddc423644028d8ce6f"
  is: empty
  says: the third validator has no code
  for: [what]
- id: manager
  call: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", "0x58518d3f9bd5a176e40e58a8a2ec605795d46f60"]
  is: "true"
  says: 0x58518d3f holds VALIDATOR_ROLE
  for: [justification, action, evidence-2]
- id: manager-code
  code: "0x58518d3f9bd5a176e40e58a8a2ec605795d46f60"
  is: contract
  says: the role holder is a contract
  for: [notes]
- id: set-log
  logs: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  topic: "0x69ed361dd8367cb9f4ff4a266ac08a848390b6b32913193f8f1adca2ff9a08d2"
  from: 26486630
  to: 26486630
  count: 1
  has: "f29cc2e03da7aea7036f44ddc423644028d8ce6f"
  says: ValidatorsAdded names the three validators of the set
  for: [what, evidence-3]
- id: not-paused
  call: "0x850a21e4fccbe844d809b270e29b05239c157bda"
  fn: paused()(bool)
  is: "false"
  says: the vault is not paused at the block
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyValidatorSignature (src/AssetVault.sol:706-723) counts only stored-set signers; set needs 60 of 60; VALIDATOR_ROLE holder replaces sets (247, 301)"
  claims: "8c4468c83e348a53fc6ec526f49482d161030d85fdd9b587b585e88c2aebedb6"
related: []
---

## What happens

This vault pays withdrawals only with ECDSA signatures from a stored validator set; the set on record needs all three of its keys. If a validator's account takes real code, its signature stops counting until the validator manager adds a set without that key.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xbee121b1fcdfd271de5746aa1a697c131cb33bde#code) recovers each signature with ECDSA and counts only matches with the stored set.
- [addValidators and removeValidators](https://etherscan.io/address/0xbee121b1fcdfd271de5746aa1a697c131cb33bde#code) let the validator manager replace the set.
- [The set added at creation](https://etherscan.io/address/0x850a21e4fccbe844d809b270e29b05239c157bda#events) has three keys with power 60 of 60 required.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of AssetVault 0xbee121b1. requestWithdraw (line 410), rebalanceWithdraw, batchTogglePendingWithdrawal, batchFlushWithdrawals and batchResetWithdrawHotAmount call _verifyValidatorSignature (lines 684-725): it hashes the supplied set, reads its stored power, recovers each signature with ECDSA.tryRecoverCalldata and adds power only for a matching signer; below the required power it reverts. The set 0x8141d873 needs power 60 of 60, so every key must sign. Under EIP-8151 a validator with real code is not recovered and withdrawals stop; a VALIDATOR_ROLE holder adds a new set (addValidators, line 247) and removes the old one (line 301).

### Checks

- Header facts at block 26,590,000; row 439 of the post-snapshot proxy rows (#524), alone in its family. The vault is not paused.
- Events from creation (block 26,486,615) to the block: one ValidatorsAdded (set 0x8141d873, validators 0x6cc53878, 0xda1bb36d, 0xf29cc2e0, each power 20, required 60), none removed. Each validator has no code and nonce 0. VALIDATOR_ROLE went to 0x58518d3f, a contract, at block 26,486,636.
- executeExpiredPendingWithdrawal needs no signature but only pays a withdrawal already requested with one.
- A different issue from the vault's permit card on the sibling AssetVault 0x97da68b0.
- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xbee121b1fcdfd271de5746aa1a697c131cb33bde
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0xbee121b1fcdfd271de5746aa1a697c131cb33bde can upgrade: _authorizeUpgrade in AssetVault does not always revert
- Sourcify/Blockscout for 0x850a21e4fccbe844d809b270e29b05239c157bda: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xbee121b1fcdfd271de5746aa1a697c131cb33bde: verified, name AssetVault
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation and its event logs (task #561).
- 2026-12-10: second reading (#1449): pause state backed by a read.
