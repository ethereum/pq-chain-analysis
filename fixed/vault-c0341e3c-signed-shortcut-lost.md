---
id: vault-c0341e3c-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; the holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0341e3c2d47a658d161a326afa8fd7a77520e39'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a#code
  proxy_of: '0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a'
  copies: 106
  family: bdbd7b8cc4188db7382cb5853e8f4977
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve vault shares with a direct approve call instead of permit before moving a holder's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer and reverts unless it equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xc0341e3c2d47a658d161a326afa8fd7a77520e39'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: deposit
  source: '0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a'
  file: contracts/core/Vault.sol
  line: 135
  has: require(_msgSender() == vaultOwner || vaultConfig.allowDeposit, DepositNotAllowed());
  says: the vault owner can deposit and mint shares
  for:
  - what
- id: owner
  call: '0xc0341e3c2d47a658d161a326afa8fd7a77520e39'
  fn: vaultOwner()(address)
  is: '0x94B8139B5A6D4015c6c1Ee87BD6fA125aF2C33D9'
  says: the vault has an owner set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0341e3c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault clone (implementation 0x964b88db, verified): its share token''s permit is ECDSA only (no
    ERC-1271); a holder whose account takes real code can still approve directly. No shares at the block, but the
    vault owner can deposit to mint them. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder by ECDSA with no ERC-1271 path, and ERC20 approve keeps the same act open by a direct call, so it is PQ-19, INFORMATIONAL, liveness; the source checks and the node reads (totalSupply 0, vaultOwner set) pass, and Vault.sol has no other signature path."
  claims: "89089a00263b9cd5c037f550aba10628ebfa1a62897c735929ec72333edf94e5"
related: []
---

## What happens

This vault's shares can be approved by an ECDSA-signed permit, which must recover the holder's address. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No vault shares exist at this block; the vault owner can deposit to mint some.

## Evidence

- [permit](https://etherscan.io/address/0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a#code) recovers the signer with ECDSA and reverts unless it is the holder.

## Reviewer notes

### Mechanism

The clone runs Vault (0x964b88db9c467c34e8d5d2b1b833e8e6ae46198a), which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 49-72) recovers the EIP-712 signer with ECDSA.recover and reverts unless it equals owner, then approves spender. ERC20 approve (lines 150-152) sets the same allowance for msg.sender with no signature. Vault.sol itself has no other signature check. totalSupply is 0 at the block; deposit lets vaultOwner (or anyone once allowDeposit is set) mint shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 106 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 66-69).
- Ruled out: a fixed gas amount: ECDSA.recover uses the precompile with all gas (OpenZeppelin library).
- Ruled out: unused implementation: this clone is initialized (name and vaultOwner set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
