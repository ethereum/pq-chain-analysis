---
id: ethxlooper-cdc20718-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses the signed permit but keeps approve by a direct call; nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  name: ETHXLooper
  code: verified
  code_url: https://etherscan.io/address/0xcdc20718cc869c6dbd541b7302c97758ff17250b#code
  copies: 2
  family: 2de626effa28483167c6b961e3a4b044
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to approve spenders directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  file: src/strategies/BaseStrategy.sol
  line: 318
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 342
  - 346
  has: recoveredAddress != owner
  says: the recovered address must be the share owner, whose own allowance is then set
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-sel
  selector: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: no-1271
  selector: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry
  for:
  - notes
- id: supply
  call: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: vault-name
  call: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: name()(string)
  is: VaultCraft Leveraged ETHx Adapter
  says: the vault was initialized at this address and names itself
  for:
  - what
- id: asset
  call: '0xcdc20718cc869c6dbd541b7302c97758ff17250b'
  fn: asset()(address)
  is: '0xA35b1B31Ce002FBF2058D22F30f95D405200A15b'
  says: the vault's asset token
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cdc20718, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETHXLooper (VaultCraft Leveraged ETHx Adapter) vault set up at its own address: share permit
    recovers the signer with ECDSA, no ERC-1271; approve stays direct. A holder whose account takes real code loses
    only permit. A migration notice: INFORMATIONAL PQ-19 (was LOW). No shares at the block, not paused. Its one
    other copy is not covered. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (BaseStrategy.sol:318,342-346) while approve stays a direct twin (ERC20Upgradeable.sol:155-158); supply 0, not paused, no 1271 per node"
  claims: "46cd96df685fcd4120f0fd7d6945783a26063a4d386ebbe8176ad9b5456eb5b0"
related: []
---

## What happens

This VaultCraft leveraged ETHx vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps permits working. No shares exist; it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xcdc20718cc869c6dbd541b7302c97758ff17250b#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0xcdc20718cc869c6dbd541b7302c97758ff17250b#readContract) is 0 at the block, so no holder relies on permit today.

## Reviewer notes

### Mechanism

ETHXLooper is an ERC4626 vault (BaseStrategy on OpenZeppelin ERC4626Upgradeable) deployed without a proxy and initialized at this address itself (name set, owner set). BaseStrategy.permit (lines 304-348) builds the EIP-712 Permit digest, recovers it with ecrecover, requires the recovered address to be non-zero and equal to owner, and sets that owner's allowance. ERC20Upgradeable.approve (lines 155-158) sets the caller's allowance with no signature, so the same act stays open by a direct call. ETHXLooper overrides neither permit nor approve. Deposit, withdraw and redeem check allowance or msg.sender, not a signature. At block 26,438,999 totalSupply is 0, paused is false, and the asset is ETHx.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit has no code-size branch (lines 342-346).
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover, which forwards the available gas; no fixed gas amount is given in the source.
- Ruled out: an unused implementation: the address was initialized itself (name() returns the vault name), so it is a standalone vault.
- Ruled out: the row's other copy of this code (1 more): not listed in the dossier and not read here; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
