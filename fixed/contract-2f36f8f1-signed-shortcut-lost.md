---
id: contract-2f36f8f1-signed-shortcut-lost
format: 2
title: Wallet's signed operations stop if its admin account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; the admin's direct call to execute still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f36f8f1955bb24cff0c020f30209cb27037a7bb'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f36f8f1955bb24cff0c020f30209cb27037a7bb#code
  proxy_of: '0x6956ec30f8dc5dcb162a3905d3ba6569988b281d'
  copies: 1
value:
  usd: 66
  whose: users
  basis: held
activity: {}
impact: liveness
action: Send the wallet's transactions by direct execute calls, or move its funds out, before moving the admin's
  account to real code.
evidence_level: source
checks:
- id: impl
  call: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  fn: accountImplementation()(address)
  is: '0x6956EC30f8DC5DCB162A3905d3ba6569988B281D'
  says: the factory's account implementation is the code this wallet clones
  for:
  - notes
- id: ctor
  source: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  file: contracts/account/TCGAccountFactory.sol
  line: 33
  has: BaseAccountFactory(address(new TCGAccount(_entrypoint, address(this))), address(_entrypoint))
  says: the factory's constructor builds the account implementation and records it
  for:
  - notes
- id: clone
  bytecode: '0x2f36f8f1955bb24cff0c020f30209cb27037a7bb'
  has: 6956ec30f8dc5dcb162a3905d3ba6569988b281d
  says: the wallet is a clone that delegates to that implementation
  for:
  - notes
- id: validate
  source: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  file: '@thirdweb-dev/contracts/prebuilts/account/utils/AccountCore.sol'
  line: 215
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  file: '@thirdweb-dev/contracts/prebuilts/account/utils/AccountCore.sol'
  line: 92
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered admin is accepted
  for:
  - evidence-1
- id: admins
  call: '0x2f36f8f1955bb24cff0c020f30209cb27037a7bb'
  fn: getAllAdmins()(address[])
  is:
  - '0x1a13eDe350f4fd9a2abA25C6c4ACcBaaCE6E1844'
  says: the wallet has one admin
  for:
  - what
  - whose
- id: admincode
  code: '0x1a13ede350f4fd9a2aba25c6c4accbaace6e1844'
  is: empty
  says: the admin is an ordinary account with no code
  for:
  - what
- id: gate
  source: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  file: '@thirdweb-dev/contracts/prebuilts/account/non-upgradeable/Account.sol'
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute accepts the entry point or any admin as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  call: '0x2f36f8f1955bb24cff0c020f30209cb27037a7bb'
  data: '0xb61d27f60000000000000000000000001a13ede350f4fd9a2aba25c6c4accbaace6e1844000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a13eDe350f4fd9a2abA25C6c4ACcBaaCE6E1844'
  is: 0x
  says: a direct execute from the admin succeeds
  for:
  - action
  - justification
  - what
- id: setadmin
  selector: '0x6956ec30f8dc5dcb162a3905d3ba6569988b281d'
  fn: setAdmin(address,bool)
  absent: true
  says: the implementation has no setAdmin function
  for:
  - notes
- id: permsig
  source: '0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595'
  file: '@thirdweb-dev/contracts/extension/upgradeable/AccountPermissions.sol'
  line: 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: changing admins needs a recovered admin signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f36f8f1, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The wallet''s signed ERC-4337 operations need its sole admin''s ECDSA signature, but the admin can
    still call execute directly, so nothing is locked: moved from the fixed-signer issue to PQ-19 signed-shortcut-lost,
    INFORMATIONAL. No unfixed: a holder who bundles its own operation is its own sender (the owner''s 2026-12-23
    ruling covers EntryPoint versions before v0.9). The implementation is unverified; the source checks use the
    verified factory. Replaces the row''s earlier author step of 2026-12-21 (not-affected) through --correct. The
    refuter agreed.'
- who: "reader-180"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AccountCore.sol:215 recovers ECDSA and isAdmin passes (:92); one plain admin, Account.sol:46 lets it call execute directly (call succeeds); entryPoint() reads v0.6, so the vouch covers it."
  claims: "eed49bf4caa6b39574474f8d3dda62bdf2625dc59ad35b86cc3e5c2216d4b1a3"
related: []
---

## What happens

This smart wallet has one admin, an ordinary account, and accepts its signed operations by recovering the signature with ECDSA. If that account takes real code, its signatures no longer recover and are refused; an EIP-7702 delegation keeps working. The admin can still call execute directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595#code) recovers the signer with ECDSA and accepts only an admin or a permitted signer.
- [execute](https://etherscan.io/address/0x95e08b76143b52fbd6c4d3697ea5fcb93ff22595#code) accepts a direct call from the entry point or from any admin.

## Reviewer notes

### Mechanism

The account is an EIP-1167 clone of the Account that the verified TCGAccountFactory builds in its constructor (accountImplementation). _validateSignature (AccountCore.sol 214-217) hashes the user operation, recovers the signer with ECDSA and returns failure unless isValidSigner accepts it; the stored admin passes. ECDSA recover reverts on a zero result, so once the admin's account has real code the operation fails. The same recovery guards isValidSignature (Account.sol 71-91) and setPermissionsForSigner (AccountPermissions.sol 57-76, 145-146), the only way to add or remove an admin. execute and executeBatch accept a direct call from any admin (Account.sol 45-47, 111), so the admin keeps acting without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Rotation: no setAdmin function exists in the code; admins change only through setPermissionsForSigner, which needs a recovered admin signature, so that path is lost too. Funds are not locked: execute works by direct call.
- Ruled out: ERC-1271: isValidSignature recovers ECDSA only and has no path asking a signer with real code; a dapp relying on it loses that signature.
- Ruled out: Unverified code: the clone's implementation has no verified page; its source is the verified factory's constructor, whose accountImplementation is the implementation.
- Ruled out: Holdings: only ETH was read; token balances were not, so the card does not say the wallet holds nothing else.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
