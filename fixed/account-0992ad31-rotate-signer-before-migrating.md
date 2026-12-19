---
id: account-0992ad31-rotate-signer-before-migrating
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
  address: '0x0992ad31d85894d0a349e6dc3ad0d7b635bed0b6'
  name: Account
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code
  proxy_of: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  copies: 15444
  family: 49a157ce3d241837ca00130f4b0b3af7
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: /// @author thirdweb
  says: the verified source names thirdweb as its author
  for:
  - project
  - what
- id: clone
  code: '0x0992ad31d85894d0a349e6dc3ad0d7b635bed0b6'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - what
- id: clone-target
  bytecode: '0x0992ad31d85894d0a349e6dc3ad0d7b635bed0b6'
  has: 363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, the verified Account
  for:
  - what
- id: uo-recover
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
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
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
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
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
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
  source: '0xf22175c80c6e074c171811c59c6c0087e2a6a346'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines:
  - 65
  - 77
  has: _setAdmin(targetSigner, _isAdmin);
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins
  call: '0x0992ad31d85894d0a349e6dc3ad0d7b635bed0b6'
  fn: getAllAdmins()(address[])
  is:
  - '0xb3e8fdf983694427a3c3ef7334049c857449686b'
  says: the wallet has one admin
  for:
  - action
  - what
- id: admin-code
  code: '0xb3e8fdf983694427a3c3ef7334049c857449686b'
  is: empty
  says: the admin is a plain address
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0992ad31d85894d0a349e6dc3ad0d7b635bed0b6'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: setPermissionsForSigner (AccountPermissions.sol:57-77) is the only admin-adding path and needs an ECDSA admin signature; _validateSignature has no ERC-1271 branch; admin is a plain address."
  claims: "79f70fab9ca16895800117aab0b0d5b284bb70873e95d40b75620ac770e5f94f"
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin is a plain address. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.

## Reviewer notes

### Mechanism

An EIP-1167 clone of thirdweb's Account implementation (the factory's accountImplementation). _validateSignature recovers the user operation's signer with ECDSA and isValidSigner accepts a stored admin; setPermissionsForSigner recovers the request signer with ECDSA, requires an admin, and adds or removes admins. The wallet has one admin, a plain address, and no session signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,444 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the source recovers with ECDSA only (AccountCore 214-217, AccountPermissions 145-146).
- Ruled out: use of this wallet: not shown; it holds no ETH and no use was read, so the card does not say it is in use.
- Ruled out: other clones of this code are separate wallets with their own admins.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
