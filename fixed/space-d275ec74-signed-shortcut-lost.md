---
id: space-d275ec74-signed-shortcut-lost
format: 2
title: Space wallet loses signed operations if its admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed (gasless) path breaks; the admin can still call the wallet directly.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  name: Space
  code: verified
  code_url: https://etherscan.io/address/0x18c7b4b34c46351ee58218a832337a0c13a32bb3#code
  proxy_of: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call execute or withdrawNative directly, or add a second admin by signature, before the admin's account
  takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  has: 18c7b4b34c46351ee58218a832337a0c13a32bb3
  says: the clone's embedded target is the Space implementation
  for:
  - notes
- id: clonecode
  code: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone, not an EIP-7702 delegation
  for:
  - notes
- id: admins
  call: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  fn: getAllAdmins()(address[])
  is:
  - '0x373235da8773eb1b1c1b5998299e48a00cdf11a3'
  says: the one admin
  for:
  - what
- id: signers
  call: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: no scoped signer is registered
  for:
  - what
- id: admin-code
  code: '0x373235da8773eb1b1c1b5998299e48a00cdf11a3'
  is: empty
  says: the admin is a plain address
  for:
  - what
- id: admin-nonce
  nonce: '0x373235da8773eb1b1c1b5998299e48a00cdf11a3'
  is: 16
  says: the admin has sent 16 transactions
  for:
  - notes
- id: validate
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: prebuilts/account/utils/AccountCore.sol
  lines:
  - 220
  - 223
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signature is recovered with ECDSA and the recovered address must pass isValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: isvalid
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: prebuilts/account/utils/AccountCore.sol
  line: 92
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: an admin passes; any other signer needs an active scoped permission
  for:
  - evidence-1
  - justification
  - what
- id: onlyadmin
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: src/Space.sol
  line: 60
  has: isAdmin(msg.sender)
  says: execute and the withdraw functions take a direct call from any admin, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-src
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: src/Space.sol
  line: 162
  has: function withdrawNative(address to, uint256 amount) public onlyAdminOrEntrypoint {
  says: withdrawNative is gated only by onlyAdminOrEntrypoint
  for:
  - evidence-2
  - what
- id: wn-admin
  call: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  data: '0x07b18bde000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x373235da8773eb1b1c1b5998299e48a00cdf11a3'
  is: 0x
  says: the admin's direct call to withdrawNative succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wn-other
  call: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  data: '0x07b18bde000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xc53a135c'
  says: the same call from another address reverts with CallerNotEntryPointOrAdmin
  for:
  - action
  - evidence-2
- id: setadmin
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: extension/upgradeable/AccountPermissions.sol
  line: 76
  has: _setAdmin(targetSigner, _isAdmin);
  says: a request with isAdmin set adds or removes an admin
  for:
  - action
- id: adminsig
  source: '0x18c7b4b34c46351ee58218a832337a0c13a32bb3'
  file: extension/upgradeable/AccountPermissions.sol
  lines:
  - 145
  - 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: such a request counts only when an admin's ECDSA signature is recovered
  for:
  - action
- id: ep-handleops
  source: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  file: core/EntryPoint.sol
  line: 92
  has: function handleOps(UserOperation[] calldata ops, address payable beneficiary) public nonReentrant {
  says: the v0.6 EntryPoint's handleOps has no caller check
  for:
  - notes
- id: ep
  call: '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts the v0.6 EntryPoint
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  - 0
  is: 0
  says: the EntryPoint has validated no operation for this wallet on nonce key 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd275ec742cf4eadfbc2a28bf1a87bbd6c2e3622a'
  is: 0
  says: the wallet holds no ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d275ec74, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A clone of the Space wallet running thirdweb-style ERC-4337 account code: it accepts a signed operation
    only when ECDSA recovers its one admin (no scoped signer), while the admin can still call execute and withdrawNative
    directly. So it is not a fixed-signer wallet: moved to PQ-19 signed-shortcut-lost, INFORMATIONAL. Its EntryPoint
    is v0.6, whose handleOps has no caller check, so the admin can bundle its own operation and vouch first; under
    the owner''s 2026-12-23 ruling the amended text covers it, so no unfixed (the queue''s ''no-vouch'' note does
    not hold here). Dormant: 0 ETH and EntryPoint nonce 0 at the block. The author''s draft is unchanged and the
    refuter agreed.'
- who: "reader-180"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: _validateSignature (AccountCore.sol:220-223) ECDSA-only, one plain admin, direct execute/withdrawNative by admin; v0.6 EntryPoint handleOps has no caller check, so the vouch covers it."
  claims: "2dd15cde7d8f733a8942644129c2974a858dc21ef6f79b7f9c784cf7cf8d5235"
related: []
---

## What happens

This ERC-4337 wallet accepts a signed operation only if ECDSA recovers its admin or a scoped signer; it has one admin and no signer. If the admin's account takes real code, that path stops; an EIP-7702 delegation keeps working. The admin can still call its withdrawal and execute functions directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x18c7b4b34c46351ee58218a832337a0c13a32bb3#code) recovers the signer with ECDSA and passes only an admin or a scoped signer.
- [withdrawNative](https://etherscan.io/address/0x18c7b4b34c46351ee58218a832337a0c13a32bb3#code) takes a direct call from an admin, with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of the Space implementation (a thirdweb AccountCore account). The EntryPoint (v0.6) calls validateUserOp, which runs _validateSignature (AccountCore.sol 221-223): ECDSA recovers the signer from the user operation's signature and isValidSigner accepts an admin, or a scoped signer with an active window and approved targets. At the block the admin set is one plain address that has sent transactions, and the signer list is empty. The same admin can call execute, executeBatch and the withdraw functions directly: onlyAdminOrEntrypoint lets any admin in (Space.sol 58-64), and ERC-4337 is not needed. An admin whose account takes real code loses the signed path only. Admins are added or removed only by setPermissionsForSigner with a request signed by an admin (AccountPermissions.sol 57-78, 145-146); there is no direct admin setter, so a second admin is added before migrating. The EntryPoint's handleOps has no caller check (EntryPoint.sol 92), so an admin's wallet can bundle its own operation after vouching under the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for the admin: validateUserOp uses _validateSignature with plain ECDSA and no code-size branch (AccountCore.sol 221-223). isValidSignature (Space.sol 194-224) also recovers with ECDSA and never asks the signer.
- Ruled out: A fault from the change itself with nobody migrating: no fixed gas amount is given to the recovery; the call is a Solidity recover.
- Ruled out: Unset or reopenable key: one admin is set and it is a plain address with nonce 16 at the block; admins change only by an admin's signed request.
- Ruled out: Amended EIP-8151: the admin's wallet can vouch in its own transaction, and an admin who bundles its own operation (the EntryPoint's handleOps takes any caller) is its sender, so the signed path comes back; the direct call was never lost. Left without 'unfixed' for that reason.
- Ruled out: Holdings: the wallet holds 0 ETH at the block and its EntryPoint deposit and nonce are 0; token balances were not read, so the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
