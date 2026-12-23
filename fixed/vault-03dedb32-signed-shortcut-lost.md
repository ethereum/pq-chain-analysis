---
id: vault-03dedb32-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder's own move to real code breaks permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03dedb32d8d6dedd6463d1479d6b5efe8248d157'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xe421ba6688045984396971c0d8a413b8fdbc9925#code
  proxy_of: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  copies: 23
  family: 9d07c5e1eb3c038ccfbce59e0ea00381
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 57
  has: function permit(
  says: the share token has an ERC-2612 permit
  for:
  - what
- id: recover
  source: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: init
  source: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  file: contracts/core/Vault.sol
  line: 84
  has: __ERC20Permit_init(params.name);
  says: the vault initializes the permit extension
  for:
  - what
- id: supply
  call: '0x03dedb32d8d6dedd6463d1479d6b5efe8248d157'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: no-1271
  bytecode: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation
  for:
  - what
- id: paused
  call: '0x46ba78754baae4219071a250f43d38e27a91338a'
  fn: isVaultPaused()(bool)
  is: 'true'
  says: the config manager has paused vaults
  for:
  - what
- id: deposit-paused
  source: '0xe421ba6688045984396971c0d8a413b8fdbc9925'
  file: contracts/core/Vault.sol
  lines:
  - 118
  - 125
  has: whenNotPaused
  says: deposit, the mint path, is blocked while paused
  for:
  - what
- id: pause-setter
  selector: '0x46ba78754baae4219071a250f43d38e27a91338a'
  fn: setVaultPaused(bool)
  says: the config manager can lift the pause
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-03dedb32, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must state the dormancy: deposits are paused by the config manager (which can
    lift it), so no shares can be minted now (the card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault clone (implementation 0xe421ba66, verified): its share permit uses OpenZeppelin ERC20Permit
    (ECDSA only, no ERC-1271); approve works directly. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter''s
    objection is taken: no shares exist and deposit, the only mint path, is paused by the config manager 0x46ba7875
    (which can lift it), so the card says so.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only an ECDSA signer (ERC20PermitUpgradeable 66-68, no 1626ba7e) beside approve (150-154); clone's configManager is 0x46ba (paused, setter present), initialized, supply 0."
  claims: "93fa6cc09049504648f1d7245c215b3092eea323a16a0c5ba7e671bd20a03bdd"
related: []
---

## What happens

This vault's shares take an ECDSA permit signed by the holder. A holder with real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No shares exist at the block, and deposits, the only way to mint them, are paused until the config manager lifts the pause.

## Evidence

- [permit](https://etherscan.io/address/0xe421ba6688045984396971c0d8a413b8fdbc9925#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Vault. Vault initialize calls __ERC20Permit_init (line 84). permit (ERC20PermitUpgradeable lines 49-72) recovers the signer with ECDSA.recover and reverts unless it equals owner, then sets the allowance. approve (ERC20Upgradeable lines 150-154) sets the same allowance for msg.sender with no signature. totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none, lines 49-72 compare the ECDSA signer with owner only.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
