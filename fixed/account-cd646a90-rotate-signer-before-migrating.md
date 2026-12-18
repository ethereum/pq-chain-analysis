---
id: account-cd646a90-rotate-signer-before-migrating
format: 2
title: thirdweb Account admin key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code; it can sign in another admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd646a9095dac794db453e616a17e8dfe0265b80'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xecd72ceff88403be1e6473251bc71c6f955a5d3e#code
  proxy_of: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 1500
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
  - what
- id: uo-recover
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 214
  - 217
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: uo-admin
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines:
  - 92
  - 94
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: a recovered signer that is a stored admin is accepted
  for:
  - evidence-1
  - what
- id: perm-recover
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 145
  - 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a permission request counts only if its recovered signer is an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: perm-set
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 65
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for:
  - action
  - evidence-2
  - what
- id: exec-direct
  source: '0xecd72ceff88403be1e6473251bc71c6f955a5d3e'
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 46
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute accepts the EntryPoint or a direct call from an admin
  for:
  - what
- id: admins
  call: '0xcd646a9095dac794db453e616a17e8dfe0265b80'
  fn: getAllAdmins()(address[])
  is:
  - '0x5bc61f025c28caddd029735ea3d3a7d86d4d6abc'
  says: the wallet has one admin
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x5bc61f025c28caddd029735ea3d3a7d86d4d6abc'
  is: empty
  says: the admin is a plain address
  for:
  - action
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd646a9095dac794db453e616a17e8dfe0265b80'
  is: '1500000100'
  says: the wallet holds 1,500.0001 USDC
  for:
  - evidence-3
- id: usdc-then
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd646a9095dac794db453e616a17e8dfe0265b80'
  at: 24000000
  is: '1500000100'
  says: the same balance at block 24,000,000
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AccountCore.sol:214-217 recovers the userOp signer by ECDSA and AccountPermissions.sol:65-77 gates admin changes on an ECDSA admin; the sole admin is a plain address."
  claims: "2fe6f9501fd056779eed25b68ab9203db7875beab59b30ed42361ffff9373187"
related: []
---

## What happens

This thirdweb Account wallet accepts its one admin's ECDSA signature for user operations and admin changes. If that plain admin account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xecd72ceff88403be1e6473251bc71c6f955a5d3e#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xecd72ceff88403be1e6473251bc71c6f955a5d3e#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet holds [1,500 USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xcd646a9095dac794db453e616a17e8dfe0265b80), the same balance as at block 24,000,000.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation 0xecd72ceff88403be1e6473251bc71c6f955a5d3e, which its factory names as accountImplementation. _validateSignature (AccountCore, lines 210-217) recovers the user operation signer with ECDSA and isValidSigner (lines 90-94) accepts it when it is a stored admin. setPermissionsForSigner (AccountPermissions, lines 57-77) requires verifySignerPermissionRequest (lines 143-146), which recovers the request signer with ECDSA and requires an admin, and then adds or removes an admin. execute is open to the EntryPoint or an admin by direct call (Account.sol line 46, 111). The wallet is idle: its USDC balance is unchanged from block 24,000,000 to 26,438,999 and it holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the two recoveries above are ECDSA only (lines cited).
- Ruled out: session signers: getAllSigners is empty at the block, so the admin is the only key.
- Ruled out: a break with nobody migrating: no replay is listed for this code and the recovery is not given fixed gas here.
- Ruled out: the parent family card's wallet (a different clone, implementation 0xf22175c8...) has its own admin and balance; none of its state is used here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
