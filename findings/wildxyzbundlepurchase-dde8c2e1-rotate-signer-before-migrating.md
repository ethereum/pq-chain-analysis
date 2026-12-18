---
id: wildxyzbundlepurchase-dde8c2e1-rotate-signer-before-migrating
format: 2
title: Wildxyz bundle sale's allowlist key must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist key's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  name: WildxyzBundlePurchase
  code: verified
  code_url: https://etherscan.io/address/0xdde8c2e188fc5c66ba41a9f10e841aced5587d54#code
  copies: 2
  family: 7d4bcd8269141530532abe50a9ed01d6
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the allowlist signer with setAllowlistSigner before its account moves to real code, if this sale
  is ever reopened.
evidence_level: source
checks:
- id: purchase
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/minters/WildxyzGroup/presets/WildxyzBundlePurchase.sol
  line: 499
  has: uint256 groupId = _validateSignatureAndGetGroupId(msg.sender, _signature);
  says: allowlistPurchase requires a valid allowlist signature for the buyer
  for:
  - what
- id: recover
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/minters/WildxyzGroup/extensions/WildxyzGroupAllowlistSigner.sol
  line: 61
  has: address signer = ECDSA.recover(message, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/minters/WildxyzGroup/extensions/WildxyzGroupAllowlistSigner.sol
  line: 63
  has: if (signer != address(0) && signer == allowlistSigner) {
  says: the recovered address must equal the stored allowlistSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/minters/WildxyzGroup/extensions/WildxyzGroupAllowlistSigner.sol
  lines:
  - 83
  - 91
  has: function setAllowlistSigner(address _signer) public onlyAdmin {
  says: an admin can replace the allowlist signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/admin/UseAdminBeacon.sol
  lines:
  - 18
  - 30
  has: return adminBeacon.isAdmin(_address);
  says: onlyAdmin asks the admin beacon whether the caller is an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: beacon
  call: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  fn: adminBeacon()(address)
  is: '0x21962d32a32c161017976fbd963784f23e190c1f'
  says: the admin beacon this contract asks
  for:
  - evidence-2
- id: isadmin
  call: '0x21962d32a32c161017976fbd963784f23e190c1f'
  fn: isAdmin(address)(bool)
  args:
  - '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  is: true
  says: the contract's owner is an admin on the beacon
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  min: 1627
  says: the owner and admin is an account that has sent 1,627 transactions
  for:
  - action
- id: signer
  storage: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  slot: '0x14'
  is: '0x000000000000000000000000a8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: the stored allowlist signer is set
  for:
  - what
- id: signercode
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  is: empty
  says: the allowlist signer has no code at the block
  for:
  - what
- id: state
  call: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  fn: getState()(uint8)
  is: 2
  says: the sale is in state Complete
  for:
  - what
- id: endtime
  call: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  fn: getGroupEndTime(uint256)(uint256)
  args:
  - 3
  is: 1698710400
  says: the last group ended at 1698710400, 2023-10-31
  for:
  - what
- id: setend
  source: '0xdde8c2e188fc5c66ba41a9f10e841aced5587d54'
  file: contracts/minters/WildxyzGroup/WildxyzGroup.sol
  line: 306
  has: function setGroupEndTime(uint256 _groupId, uint256 _endTime) public virtual validGroup(_groupId) onlyAdmin
    {
  says: an admin can change a group's end time and so reopen it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dde8c2e1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Wild.xyz bundle allowlist purchases need the stored allowlistSigner; an admin can
    setAllowlistSigner; sale complete but an admin can reopen it. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e725ef71dc59f3ad3d4b36161fa348bfecca807015c3b896eeff5a4269e819e3"
related: []
---

## What happens

This sale lets allowlisted buyers purchase bundles with an ECDSA signature from one stored allowlist key. If that key's account moves to real code, those signatures stop counting; an EIP-7702 delegation keeps working. The sale closed in October 2023; an admin can reopen it.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xdde8c2e188fc5c66ba41a9f10e841aced5587d54#code) recovers the signer with ECDSA and accepts it only if it equals the stored allowlistSigner.
- [setAllowlistSigner](https://etherscan.io/address/0xdde8c2e188fc5c66ba41a9f10e841aced5587d54#code) lets an admin of the contract's admin beacon replace that key.

## Reviewer notes

### Mechanism

allowlistPurchase (WildxyzBundlePurchase.sol, lines 494-514) runs onlyUnsanctioned, whenNotPaused, nonReentrant and onlyLive, then _validateSignatureAndGetGroupId. _verifySignature (WildxyzGroupAllowlistSigner.sol, lines 53-69) hashes the buyer, this contract and each allowlist group id, recovers the signer with ECDSA.recover and accepts only when it equals allowlistSigner (storage slot 20, 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91, no code, nonce 0 at the block). setAllowlistSigner (lines 89-91) is onlyAdmin, which asks adminBeacon.isAdmin(msg.sender); the beacon 0x21962d32a32c161017976fbd963784f23e190c1f says the owner 0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9 (an EOA with nonce 1627) is an admin. At the block getState() is 2 (Complete): not paused, 55 of 200 bundles sold, all four groups ended at 1698710400 (2023-10-31). setGroupEndTime, setAllEndTimes and setGroupStartTime are onlyAdmin, so an admin can reopen the groups and the signed path with them.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 53-69).
- Ruled out: path closed for good: the sale is Complete at the block, but an admin (the owner, a live EOA) can reset the group end times with setGroupEndTime.
- Ruled out: a direct path for allowlist groups: oasisPurchase needs no signature but only serves the Oasis group (lines 470-491); the three allowlist groups are reached only through the signature.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover, which calls the precompile with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
