---
id: stakedkortupgradeable-2f3433d1-signed-shortcut-lost
format: 2
title: Staked KORT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  name: StakedKORTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x25bc53b44fcc8109f45e4163377fbd169243d79c#code
  proxy_of: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly before moving their account to real code; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: inherits
  source: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  file: src/StakedKORTUpgradeable.sol
  line: 33
  has: ERC20PermitUpgradeable,
  says: the vault inherits the permit extension
  for:
  - what
- id: permit-fn
  selector: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - action
  - evidence-1
  - what
- id: permit-body
  source: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined in the verified implementation source
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: name()(string)
  is: Staked KORT
  says: the vault's name at the block
  for:
  - what
- id: symbol
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: symbol()(string)
  is: sKORT
  says: the vault's shares are sKORT
  for:
  - evidence-3
  - what
- id: asset
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: asset()(address)
  is: '0x242105f4d8eeb7e7a86c549df280961586506f40'
  says: the vault's asset is the KORT token
  for:
  - what
- id: supply
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has no shares outstanding at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
  - what
- id: maxdeposit
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: any address can deposit at the block
  for:
  - notes
- id: impl-slot
  storage: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x25bc53b44fcc8109f45e4163377fbd169243d79c'
  says: the proxy implementation slot holds 0x25bc53b44fcc8109f45e4163377fbd169243d79c
  for:
  - notes
- id: silo
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: silo()(address)
  is: '0x23dad287c01d85e5126567300915a2cda22b2931'
  says: the vault's silo contract exists
  for:
  - notes
- id: silo-vault
  call: '0x23dad287c01d85e5126567300915a2cda22b2931'
  fn: STAKING_VAULT()(address)
  is: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  says: the silo is bound to this vault, so the vault was initialized
  for:
  - notes
- id: total-assets
  call: '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault accounts no assets at the block
  for:
  - notes
- id: kort-bal
  call: '0x242105f4d8eeb7e7a86c549df280961586506f40'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  is: '0'
  says: the vault holds no KORT at the block
  for:
  - notes
- id: silo-bal
  call: '0x242105f4d8eeb7e7a86c549df280961586506f40'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dad287c01d85e5126567300915a2cda22b2931'
  is: '0'
  says: the silo holds no KORT at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02'
  is: '0'
  says: the vault holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2f3433d1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedKORTUpgradeable proxy at 0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02 (EIP-1967 implementation
    0x25bc53b44fcc8109f45e4163377fbd169243d79c) inherits an EIP-2612 permit recovered with ECDSA and required to
    equal the holder, with no ERC-1271 selector, beside a direct approve call. A holder whose account takes real
    code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). The vault is initialized, unpaused,
    has zero shares, assets, KORT and ETH at the block, and rests on the open deposit path and permit code. Refuter
    agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == holder, approve is the direct path, no ERC-1271 selector exists, and the vault is initialized, unpaused with zero shares; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "c543cf5e3a91b24ad4054058274b9d5a5b03eb21e8d5372f185c8bc2eeb69199"
related: []
---

## What happens

Staked KORT is a vault for KORT that issues sKORT shares. A holder can approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The vault is not paused and has no shares outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0x25bc53b44fcc8109f45e4163377fbd169243d79c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x25bc53b44fcc8109f45e4163377fbd169243d79c#code) sets the caller's own allowance with no signature.
- [sKORT](https://etherscan.io/address/0x2f3433d1338203aef7c9af25ea10a8e8dd1dde02#code) is not paused and has no shares outstanding at the block.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x25bc53b44fcc8109f45e4163377fbd169243d79c, running StakedKORTUpgradeable: an ERC-4626 staking vault for the KORT token with sKORT shares and ERC-20 permit. permit (node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 66, requires it to equal the owner argument on line 67 and sets the allowance on line 71. There is no ERC-1271 branch: neither isValidSignature selector is in the implementation code. approve (node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol, lines 149-153) sets msg.sender's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such an owner; an EIP-7702 delegation still recovers. The vault is initialized (its silo is bound to it), not paused, maxDeposit is unlimited, and at the block totalSupply, totalAssets, its KORT balance and its ETH balance are all zero. permit is the only function in the verified source that recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and permit has no code check.
- Ruled out: an unused implementation: this address is the proxy users call, initialized with its own silo bound to it, not the implementation address.
- Ruled out: a retired or closed vault: it is not paused, maxDeposit is unlimited and the silo exists; it is live with no shares outstanding at the block.
- Ruled out: another signed function: permit is the only function in the verified implementation source that recovers a signature; ECDSA.recover appears only in ERC20PermitUpgradeable.permit.
- Ruled out: a failure with nobody migrating: ecrecover is Solidity's built-in call forwarding all gas, the dossier lists no replay, and no fixed gas amount is set.
- Ruled out: a signature checked later on chain: permit is checked and used in the same call, so it is not a voucher another party relies on.
- Ruled out: assets held at the block: the vault's KORT balance, its silo's KORT balance and its ETH balance are zero, and totalAssets is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
