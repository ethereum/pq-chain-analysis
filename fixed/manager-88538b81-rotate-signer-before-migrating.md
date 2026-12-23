---
id: manager-88538b81-rotate-signer-before-migrating
format: 2
title: Manager's order signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; an admin can grant a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88538b8199238efe82f53862b1eaf5e705993935'
  name: Manager
  code: verified
  code_url: https://etherscan.io/address/0xa356be4391227195b16ae6a26f1f23f606744dd2#code
  proxy_of: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  copies: 2
  family: 3d4a1a8c3710dc7c7d75b20bf197d9d0
  upgradeable: 'yes'
  admin: '0x504f0c28a4dedd528be65eb5a14b1cc84bcb8360'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  file: contracts/core/Manager.sol
  lines:
  - 87
  - 92
  has: address signer = ECDSA.recover(
  says: the order's signer is recovered with ECDSA from the prefixed payload hash
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  file: contracts/core/Manager.sol
  line: 93
  has: if (!IRole(administrator).hasRole(Constants.SIGNER_ROLE, signer)) {
  says: the recovered signer must hold the administrator's signer role
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  file: contracts/core/Manager.sol
  lines:
  - 100
  - 101
  has: _validate(_data, _sign);
  says: deposit checks the signed order first
  for:
  - what
- id: withdraw
  source: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  file: contracts/core/Manager.sol
  lines:
  - 124
  - 125
  has: _validate(_data, _sign);
  says: withdraw checks the signed order first
  for:
  - what
- id: no1271
  selector: '0xa356be4391227195b16ae6a26f1f23f606744dd2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: administrator
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: administrator()(address)
  is: '0x9305a0cc13293b69deE0B9d281D21144b029BdFf'
  says: the administrator contract this proxy asks for roles and pause
  for:
  - evidence-2
  - what
- id: adm-impl
  storage: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f2de8048f002b70202d05249810e72914651aa26'
  says: the administrator runs the verified Administrator code
  for:
  - notes
- id: signer
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: true
  says: 0x09c5…f010 holds the signer role
  for:
  - evidence-2
- id: signer-code
  code: '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: 528
  says: the signer's account has sent 528 transactions
  for:
  - notes
- id: paused-dep
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: deposit(bytes,bytes)()
  args:
  - 0x
  - 0x
  reverts_with: paused
  says: a deposit attempt reverts with paused
  for:
  - evidence-2
  - what
- id: paused-wd
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: withdraw(bytes,bytes)()
  args:
  - 0x
  - 0x
  reverts_with: paused
  says: a withdraw attempt reverts with paused
  for:
  - what
- id: global-pause
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: isPaused(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: true
  says: 'isPaused is true even for an unrelated address: the global pause flag is set'
  for:
  - evidence-2
- id: unpause
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 86
  - 87
  has: function unpause() external override onlyAdmin {
  says: an admin-role holder lifts the global pause
  for:
  - evidence-3
  - what
- id: grant
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 60
  - 66
  has: ) external override onlyAdmin {
  says: grantRoles, admin only, gives any role, the signer role included
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 70
  - 76
  has: roles[_role][_accounts[i]] = false;
  says: revokeRoles, admin only, takes a role away
  for:
  - action
  - evidence-3
- id: admin-a
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0xe1a5ee4ce0db558298ccc538e39bfcf77dc40fd6'
  is: true
  says: 0xe1a5…0fd6 holds the admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-b
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  is: true
  says: 0x7c2c…7001 holds the admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-a
  call: '0xe1a5ee4ce0db558298ccc538e39bfcf77dc40fd6'
  fn: VERSION()(string)
  is: 1.4.1
  says: admin 0xe1a5…0fd6 is a Safe 1.4.1
  for:
  - evidence-3
  - what
- id: safe-a-th
  call: '0xe1a5ee4ce0db558298ccc538e39bfcf77dc40fd6'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe needs 2 owner signatures
  for:
  - notes
- id: safe-b
  call: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  fn: VERSION()(string)
  is: 1.3.0
  says: admin 0x7c2c…7001 is a Safe 1.3.0
  for:
  - evidence-3
  - what
- id: safe-b-th
  call: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe needs 3 owner signatures
  for:
  - notes
- id: asset-usdc
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: assets(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is an accepted asset
  for:
  - notes
- id: asset-usdt
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: assets(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is an accepted asset
  for:
  - notes
- id: minter
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x196445be8e29cb4e505699c67ec8eceb0187441d0913818e000a48d538545d14'
  - '0x88538b8199238efe82f53862b1eaf5e705993935'
  is: true
  says: the administrator gives this address the minter-and-redeemer role
  for:
  - notes
- id: proxyadmin-owner
  call: '0x504f0c28a4dedd528be65eb5a14b1cc84bcb8360'
  fn: owner()(address)
  is: '0x7CF37712eb0b50644e70828d5F5c3CE5B054c479'
  says: the proxy admin is owned by 0x7cf3…c479
  for:
  - what
- id: upgrader-code
  code: '0x7cf37712eb0b50644e70828d5f5c3ce5b054c479'
  is: empty
  says: the proxy admin's owner is an account without code
  for:
  - notes
- id: stoken
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: sToken()(address)
  is: '0x4F8E1426A9d10bddc11d26042ad270F16cCb95F2'
  says: the sToken this contract names
  for:
  - notes
- id: ytoken
  call: '0x88538b8199238efe82f53862b1eaf5e705993935'
  fn: yToken()(address)
  is: '0x1CE7D9942ff78c328A4181b9F3826fEE6D845A97'
  says: the yToken this contract names
  for:
  - notes
- id: bal-s
  call: '0x4f8e1426a9d10bddc11d26042ad270f16ccb95f2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88538b8199238efe82f53862b1eaf5e705993935'
  is: 0
  says: this contract holds no sToken
  for:
  - notes
- id: bal-y
  call: '0x1ce7d9942ff78c328a4181b9f3826fee6d845a97'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88538b8199238efe82f53862b1eaf5e705993935'
  is: 0
  says: this contract holds no yToken
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88538b8199238efe82f53862b1eaf5e705993935'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: used
  tx: '0xdf39f1bc91026910bc62b4e9d4193fdf6cdcc24587c816e70d26489c44d7bf0c'
  to: '0x88538b8199238efe82f53862b1eaf5e705993935'
  ok: true
  says: a signed deposit to this proxy succeeded in block 22,367,355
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
- who: r-88538b81, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only order check against the signer role, dormant under the global pause and
    either admin Safe can unpause and grant a new signer; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Manager.sol:87-93 recovers with ECDSA and checks the SIGNER role; the node shows signer 0x09c5\u2026f010, the global pause and two admin Safes; Administrator.sol:60-89 grants roles and unpauses"
  claims: "9f794133ac305aa9c8f092f2e97a1d736726017e7e7b7819a5e425645a7252a1"
related: []
---

## What happens

Deposits and withdrawals need an order signed with ECDSA by a holder of the administrator's signer role. If that signer's account takes real code, its orders fail until an admin grants a new signer or the contract is upgraded. The contract is paused; an admin-role holder can unpause it.

## Evidence

- [Manager](https://etherscan.io/address/0xa356be4391227195b16ae6a26f1f23f606744dd2#code) recovers the order's signer with ECDSA and requires the administrator's signer role; it has no ERC-1271 path.
- The [administrator](https://etherscan.io/address/0x9305a0cc13293b69dee0b9d281d21144b029bdff) gives the signer role to 0x09c5…f010, an account without code, and has this contract paused.
- Admin Safes [0xe1a5…0fd6](https://etherscan.io/address/0xe1a5ee4ce0db558298ccc538e39bfcf77dc40fd6) and 0x7c2c…7001 can grant and revoke roles and lift the pause.

## Reviewer notes

### Mechanism

deposit and withdraw (Manager.sol lines 100-142) both run notPaused, then _validate (lines 85-98): it rejects a used payload, recovers the signer of the prefixed payload hash with OpenZeppelin ECDSA.recover, and asks the administrator hasRole(SIGNER, signer). The administrator (0x9305…bdff, running Administrator at 0xf2de…aa26) stores roles in a mapping; grantRoles and revokeRoles are onlyAdmin, and so are unpause and unpauseSC. At block 26,438,999 isPaused is true for any address, so the pause is the global flag; deposit and withdraw revert with "paused". The signer role holder read is 0x09c5…f010, an account without code and nonce 528. Admin-role holders read: Safe 1.4.1 0xe1a5…0fd6 (threshold 2) and Safe 1.3.0 0x7c2c…7001 (threshold 3). Other guards on the path: assets(USDC) and assets(USDT) are true, and the administrator gives this address the minter-and-redeemer role. A second route changes what the contract trusts: its proxy admin 0x504f…8360 is owned by 0x7cf3…c479, an account without code, which can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector, and _validate calls only ECDSA.recover.
- Ruled out: a closed path: the pause has a setter, unpause, held by the admin role, which both Safes read hold at the block.
- Ruled out: funds held here: the sToken and the yToken it names read a zero balance for it, and its ETH balance is zero.
- Ruled out: an unused address: a signed deposit to this proxy succeeded in block 22,367,355.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
