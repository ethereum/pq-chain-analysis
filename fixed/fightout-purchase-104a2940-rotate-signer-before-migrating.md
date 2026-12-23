---
id: fightout-purchase-104a2940-rotate-signer-before-migrating
format: 2
title: Fightout store purchases stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code; the role admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x104a29402db4c92b6299b4df0a97723855c91681'
  name: Fightout_Purchase
  code: verified
  code_url: https://etherscan.io/address/0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f#code
  proxy_of: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  copies: 4
  family: 26c8f58627ef8ef3664a796891877a02
  upgradeable: 'yes'
  admin: '0x6f08b5f05110dcf1397f3cc12fd570616e578026'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before any signer key's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: contracts/Fightout_Purchase.sol
  line: 308
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: a purchase reverts unless its signature verifies
  for:
  - evidence-1
  - what
- id: role
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: contracts/Fightout_Purchase.sol
  line: 512
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered signer must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: contracts/Fightout_Purchase.sol
  line: 554
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: contracts/Fightout_Purchase.sol
  line: 311
  has: fightToken.transferFrom(msg.sender, paymentWallet, _data.amount)
  says: a purchase pulls the payment token from the buyer to the payment wallet
  for:
  - what
- id: token
  call: '0xe0ffddf8fd7d63cf907e433c9293069704d4d40d'
  fn: symbol()(string)
  is: FGHT
  says: the payment token is FGHT
  for:
  - what
- id: paused
  call: '0x104a29402db4c92b6299b4df0a97723855c91681'
  fn: paused()(bool)
  is: false
  says: the store is not paused at the block
  for:
  - what
- id: grant
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can revoke it from the old key
  for:
  - action
  - evidence-2
- id: batch
  source: '0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f'
  file: contracts/Fightout_Purchase.sol
  lines:
  - 437
  - 444
  has: _grantRole(_roles[i], _addresses[i]);
  says: the default admin can also grant roles in batch
  for:
  - evidence-2
- id: roleadmin
  call: '0x104a29402db4c92b6299b4df0a97723855c91681'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: pa-owner
  call: '0x6f08b5f05110dcf1397f3cc12fd570616e578026'
  fn: owner()(address)
  is: '0xce07d4faf4de7e2f8512ed3215b38924391d75a4'
  says: the ProxyAdmin that can upgrade the store is owned by this account
  for:
  - notes
- id: init
  storage: '0x104a29402db4c92b6299b4df0a97723855c91681'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: signer-holds
  call: '0x104a29402db4c92b6299b4df0a97723855c91681'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x93f7feed90176499a916835a81d558b060de859e'
  is: true
  says: 0x93f7feed holds SIGNER_ROLE at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x93f7feed90176499a916835a81d558b060de859e'
  is: empty
  says: the signer key has no code today
  for:
  - what
- id: admin-holds
  call: '0x104a29402db4c92b6299b4df0a97723855c91681'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x34f18b5e2b726e8c9473594cfe74ee7a5ba7508f'
  is: true
  says: 0x34f18b5e holds DEFAULT_ADMIN_ROLE, the admin of SIGNER_ROLE
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x34f18b5e2b726e8c9473594cfe74ee7a5ba7508f'
  is: empty
  says: the default admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0x34f18b5e2b726e8c9473594cfe74ee7a5ba7508f'
  is: 0
  says: the default admin has never sent a transaction, so it is presumed live
  for:
  - justification
- id: deployer-renounced
  call: '0x104a29402db4c92b6299b4df0a97723855c91681'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x84cae16d8217fa5c1b368a544910d73c74fe9cfc'
  is: false
  says: the deployer no longer holds DEFAULT_ADMIN_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-104a2940, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fightout_Purchase proxy: purchases need an EIP-712 signature recovered with ECDSA from a SIGNER_ROLE
    holder, no ERC-1271; not paused. Migration notice, PQ-17, INFORMATIONAL: the DEFAULT_ADMIN_ROLE holder can grant
    the role to a new key. Corrections by the reader: the author''s open question (who holds the roles) answered
    with the refuter''s hasRole, code and nonce checks (signer 0x93f7feed, admin 0x34f18b5e, presumed live); after
    verify_card rejected it as unproven, added the refuter''s check that the deployer no longer holds the admin
    role and dropped the unbacked ''no other function moves FGHT or mints''. Refuter agreed with the earlier text.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseFromFighterNFTStore needs ECDSA signer with SIGNER_ROLE (lines 308, 512, 554), no ERC-1271; live: not paused, signer EOA, live DEFAULT_ADMIN can grant/revoke"
  claims: "771b0b7ba488030063bb14518e3333c454ae1048c65fef357f3078966a6ca7c3"
related: []
---

## What happens

This store sells Fightout items for FGHT only with a purchase signed by a key holding the signer role, recovered with ECDSA. It is not paused. If that key's account takes real code, purchases fail until a new key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- [purchaseFromFighterNFTStore](https://etherscan.io/address/0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f#code) reverts unless the ECDSA signer of the purchase holds SIGNER_ROLE.
- The [verified source](https://etherscan.io/address/0xca7b1242e3071ce3e836bf976f0ee9f498c8c49f#code) lets the role admin grant and revoke roles, so the signer key can be replaced.

## Reviewer notes

### Mechanism

The proxy runs Fightout_Purchase. purchaseFromFighterNFTStore (whenNotPaused) checks the blacklist, msg.sender == _data.user and the user nonce, then _verifySignature: an EIP-712 digest of the purchase, ECDSAUpgradeable.recover (ecrecover, no ERC-1271 branch), and hasRole(SIGNER_ROLE, signer). On success it pulls _data.amount of fightToken (FGHT) from the buyer to paymentWallet and, for type NFT_PURCHASE, mints the NFT. Under EIP-8151 a SIGNER_ROLE holder whose account has real code recovers nothing, so its purchases revert with InvalidSignature. The admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin), which can grantRole/revokeRole or grantRolesInBatch/revokeRolesInBatch. The ProxyAdmin, owned by 0xce07d4faf4de7e2f8512ed3215b38924391d75a4 (no code at the block), can also upgrade the implementation. At the block 0x93f7…859e (no code) holds SIGNER_ROLE, and 0x34f1…508f (no code, never sent a transaction, so presumed live) holds DEFAULT_ADMIN_ROLE; the deployer no longer does.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (lines 506-513) and ECDSAUpgradeable.recover have none.
- Ruled out: a paused or uninitialized contract: paused() is false and the initializer version slot is 1 at the block; fightToken and paymentWallet are set.
- Ruled out: a buyer with real code: the buyer is checked as msg.sender, not by a signature, so it still buys.
- Ruled out: a signature checked again later: each signed purchase is used at once with a per-user nonce, so nothing is rechecked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
