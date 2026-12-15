---
id: vault-59fd900c-signed-shortcut-lost
format: 2
title: VaultCraft vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x59fd900ca80bf914374aafb1d16ab12ae1234f77#code
  copies: 1
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders of the vault's shares with a direct approve call, not permit, once an account runs real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  file: src/vault/Vault.sol
  line: 756
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  file: src/vault/Vault.sol
  lines:
  - 780
  - 783
  has: revert InvalidSigner(recoveredAddress);
  says: a recovery that returns nothing or another address reverts, so permit fails for a holder with real code
  for:
  - evidence-1
  - what
- id: approve
  source: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: totalSupply()(uint256)
  args: []
  is: '20019626500003118999286913'
  says: the vault has shares outstanding at the block
  for:
  - what
  - whose
- id: assets
  call: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: totalAssets()(uint256)
  args: []
  is: '20019626500003119'
  says: the vault holds primeETH behind those shares
  for:
  - what
- id: name
  call: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: name()(string)
  args: []
  is: Popcorn Prime Staked ETH Vault
  says: the vault at this address is the Popcorn Prime Staked ETH Vault
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59fd900c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultCraft''s Popcorn Prime Staked ETH vault 0x59fd900c has a permit (src/vault/Vault.sol line 756)
    that recovers the signer with ecrecover and reverts unless it is the owner, with no ERC-1271 selector, beside
    approve (ERC20Upgradeable.sol line 155) which sets the same allowance by direct call. The vault is initialized,
    not paused, holds 0.02 primeETH behind 20,019,626 shares at the block. PQ-19 migration notice, INFORMATIONAL;
    refuter agrees, card check accepted.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. permit (src/vault/Vault.sol line 756) calls ecrecover and reverts InvalidSigner unless the recovered address is the owner (lines 780-783) before setting the allowance, and the runtime code has no 0x1626ba7e selector; approve (ERC20Upgradeable.sol line 155) sets the same allowance by direct call. The vault has shares and primeETH behind them and is not paused, so the notice states a live path."
  claims: "e0936fb0dbe0624875e7942a9925ab78c899d7e5ffb104838bcc56259fcc7cdb"
related: []
---

## What happens

This Popcorn Prime Staked ETH vault mints ERC-4626 shares a holder approves by ECDSA signature through permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve by direct call sets the same allowance, and the vault has shares and primeETH behind them.

## Evidence

- [permit](https://etherscan.io/address/0x59fd900ca80bf914374aafb1d16ab12ae1234f77#code) recovers the signer with ecrecover and requires it to equal the owner before setting the allowance; approve takes a direct call.

## Reviewer notes

### Mechanism

The address is VaultCraft's Popcorn Prime Staked ETH vault, an ERC-4626 vault over OpenZeppelin's upgradeable ERC20. permit (src/vault/Vault.sol line 742) hashes the EIP-2612 permit and calls ecrecover (line 756); the recovered address must not be zero and must equal owner (line 780), and then _approve sets the allowance (line 783). There is no ERC-1271 branch, and the runtime code lacks the 0x1626ba7e selector. approve (ERC20Upgradeable.sol line 155) sets the caller's allowance directly. totalSupply is 20,019,626 shares and totalAssets is 0.02 primeETH (0x6ef3D766Dfe02Dc4bF04aAe9122EB9A0Ded25615) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the runtime code lacks 0x1626ba7e.
- Ruled out: a fixed gas amount: ecrecover is called with the gas the call forwards.
- Ruled out: a dead vault: shares and assets exist at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
