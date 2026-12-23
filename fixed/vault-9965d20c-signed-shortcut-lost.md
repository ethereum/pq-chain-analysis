---
id: vault-9965d20c-signed-shortcut-lost
format: 2
title: ABDY vault holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xcdde0318156506869f8c59fe3d806df0b6f6ab00#code
  proxy_of: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  copies: 1
  upgradeable: 'yes'
  admin: '0x37616c2330384aa1ece2e2acd07c14e2588c9393'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ABDY holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: impl
  storage: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cdde0318156506869f8c59fe3d806df0b6f6ab00'
  says: the proxy runs implementation 0xcdde0318156506869f8c59fe3d806df0b6f6ab00
  for:
  - evidence-1
- id: name
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: name()(string)
  is: ASSET BACKED DERIVATIVE YIELD VAULT
  says: its name is ASSET BACKED DERIVATIVE YIELD VAULT
  for:
  - what
- id: sym
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: symbol()(string)
  is: ABDY
  says: its symbol is ABDY
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  is: '2600000'
  says: the vault holds 2.6 USDC
  for:
  - what
- id: supply
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: totalSupply()(uint256)
  is: '2600000000000000000'
  says: 2.6 ABDY shares are in supply
  for:
  - what
  - whose
- id: hold-ce5b
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce5b519853a0944ea7ed9d5057702d355efd819d'
  is: '1100000000000000000'
  says: 0xce5b5198…819d holds 1.1 shares
  for:
  - whose
- id: hold-b09b
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb09b3d0f9a0105cce9e63d3d7217cd1411cc5be9'
  is: '1000000000000000000'
  says: 0xb09b3d0f…5be9 holds 1.0 share
  for:
  - whose
- id: hold-d7d4
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7d4a7f14265b0a69ae482b85b0a8496c3f99fb9'
  is: '200000000000000000'
  says: 0xd7d4a7f1…9fb9 holds 0.2 shares
  for:
  - whose
- id: hold-5916
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5916afb4204470eb338079c9c1454d1b0ec8ad4a'
  is: '300000000000000000'
  says: 0x5916afb4…ad4a holds 0.3 shares
  for:
  - whose
- id: deleg-ce5b
  code: '0xce5b519853a0944ea7ed9d5057702d355efd819d'
  is: delegation
  says: the largest holder's account holds an EIP-7702 delegation
  for:
  - what
- id: last-deposit
  logs: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25945223
  to: 25945223
  count: 1
  says: a share mint (deposit) was logged at block 25,945,223 (2026-09-10)
  for:
  - what
- id: no-later
  logs: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer in the last 2,000 blocks before the block
  for:
  - notes
- id: paused
  call: '0x9965d20cf82e9f60fe5457322fb3594eeddec7c1'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: inherits
  source: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  file: src/BaseVault.sol
  line: 62
  has: abstract contract BaseVault is IVault, ERC20PermitUpgradeable, AccessControlUpgradeable, ReentrancyGuardUpgradeable
    {
  says: the vault inherits OpenZeppelin's ERC-2612 permit
  for:
  - what
- id: permit
  source: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spend
  source: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  file: src/BaseVault.sol
  lines:
  - 592
  - 594
  has: _spendAllowance(owner, caller, shares);
  says: a withdrawal by someone other than the owner spends the owner's allowance
  for:
  - notes
- id: no1271
  selector: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - justification
  - what
- id: permit-sel
  selector: '0xcdde0318156506869f8c59fe3d806df0b6f6ab00'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code holds permit
  for:
  - notes
- id: admin-owner
  call: '0x37616c2330384aa1ece2e2acd07c14e2588c9393'
  fn: owner()(address)
  is: '0x06ee3c0df1b89a8da8b64a5d4e19bbb0fb1900cb'
  says: the proxy admin is owned by 0x06ee3c0d…00cb
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9965d20c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (proxy of the removed Vault implementation 0xcdde...ab00): OZ5 permit, ECDSA
    only, no ERC-1271, beside approve; 2.6 USDC for 2.6 shares held by four depositors (users); last deposit found
    2026-09-10. INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

The ABDY vault holds 2.6 USDC for 2.6 shares; its last deposit found was on 2026-09-10. Its permit accepts only an ECDSA signature of the owner named in the call; an owner whose account has real code loses it but can still call approve. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcdde0318156506869f8c59fe3d806df0b6f6ab00#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xcdde0318156506869f8c59fe3d806df0b6f6ab00#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs Vault 0xcdde0318156506869f8c59fe3d806df0b6f6ab00 (BaseVault inherits OpenZeppelin ERC20PermitUpgradeable v5). permit hashes the EIP-712 Permit struct, calls ECDSA.recover (plain ecrecover, all gas forwarded) and reverts unless the recovered address equals owner; then _approve. The allowance lets a spender withdraw or redeem a holder's shares (_withdraw spends it when caller != owner). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve sets the same allowance for msg.sender, and the holder can also withdraw itself. The implementation has no isValidSignature selector. Holders, rebuilt from all Transfer logs from deployment (block 25,756,221) to the block: 0x5916afb4…ad4a 0.3, 0xce5b5198…819d 1.1, 0xd7d4a7f1…9fb9 0.2, 0xb09b3d0f…5be9 1.0 shares, all minted by deposits; the last was at block 25,945,223 (2026-09-10). The proxy admin 0x37616c23…9393 is owned by 0x06ee3c0d…00cb. The vault is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An unused address: it holds 2.6 USDC and its 2.6 shares are held by four depositors; deposits at blocks 25,886,853, 25,895,569 and 25,945,223 fall in the 90 days to the block.
- Ruled out: An ERC-1271 route for owners with code: the implementation has no isValidSignature(bytes32,bytes) selector and permit calls ECDSA.recover only.
- Ruled out: A break with nobody migrating: ECDSA.recover calls ecrecover with all but 1/64 of the gas; no fixed gas amount.
- Ruled out: Another signature path: the vault's own source has no other recovery; permit is inherited from OpenZeppelin.
- Ruled out: Copies: the YieldNest RWA MAX vault 0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8 runs implementation 0xb46d7014…7a1b with the same source and has its own row.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
