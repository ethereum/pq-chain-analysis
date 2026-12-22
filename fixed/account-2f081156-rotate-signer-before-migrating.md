---
id: account-2f081156-rotate-signer-before-migrating
format: 2
title: thirdweb Account admin key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code; it can sign in another admin first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  name: "Account"
  project:
  label:
  code: verified
  code_url: https://eth.blockscout.com/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2?tab=contract
  proxy_of: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  copies: 8
  family: "0xbdf6970aa3fa795176715b1bbaa9aa79f8355e7bc36ddf303b9913abd13f9e93"
  upgradeable:
  admin:
value:
  usd: 10
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.
evidence_level: source
checks:
- id: thirdweb
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 4
  has: "/// @author thirdweb"
  says: the verified source names thirdweb as its author
  for: [what]
- id: factory-impl
  call: "0x4be0ddfebca9a5a4a617dee4dece99e7c862dceb"
  fn: accountImplementation()(address)
  is: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  says: the wallet's factory deploys this implementation
  for: [notes]
- id: factory
  call: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  fn: factory()(address)
  is: "0x4be0ddfebca9a5a4a617dee4dece99e7c862dceb"
  says: the wallet's factory
  for: [notes]
- id: uo-recover
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [214, 217]
  has: "address signer = hash.recover(userOp.signature);"
  says: a user operation's signer is recovered with ECDSA and must pass isValidSigner
  for: [what, evidence-1]
- id: uo-admin
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/prebuilts/account/utils/AccountCore.sol
  lines: [92, 94]
  has: "if (_accountPermissionsStorage().isAdmin[_signer]) {"
  says: a recovered signer that is a stored admin is accepted
  for: [what, evidence-1]
- id: perm-recover
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [145, 146]
  has: "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"
  says: a permission request counts only if its recovered signer is an admin
  for: [what, evidence-2, action]
- id: perm-set
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/extension/upgradeable/AccountPermissions.sol
  lines: [57, 77]
  has: "_setAdmin(targetSigner, _isAdmin);"
  says: setPermissionsForSigner adds or removes an admin once the signature check passes
  for: [evidence-2, action, justification]
- id: exec-direct
  source: "0x94ec38a5d2eda5a543ab4c08d998338d4082beb2"
  file: contracts/prebuilts/account/non-upgradeable/Account.sol
  line: 43
  has: 'require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");'
  says: execute and executeBatch accept the EntryPoint or a direct call from an admin
  for: [what, evidence-3]
- id: exec-admin
  call: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9b02ef75ace03a96eb769e06b9c69e79590768ec"
  is: "0x"
  says: the admin can call execute directly
  for: [evidence-3]
- id: exec-other
  call: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Account: not admin or EntryPoint."
  says: another address cannot call execute
  for: [notes]
- id: admins
  call: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  fn: getAllAdmins()(address[])
  is: ["0x9b02ef75ace03a96eb769e06b9c69e79590768ec"]
  says: the wallet has one admin
  for: [what, evidence-3]
- id: signers
  call: "0x2f08115681441c5cb1295b4eadf5cfdbcada6374"
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: the wallet has no session signers
  for: [notes]
- id: admin-code
  code: "0x9b02ef75ace03a96eb769e06b9c69e79590768ec"
  is: empty
  says: the admin is a plain address
  for: [what, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: setter-open
  source: '0x94ec38a5d2eda5a543ab4c08d998338d4082beb2'
  file: contracts/extension/upgradeable/AccountPermissions.sol
  line: 57
  has: function setPermissionsForSigner(SignerPermissionRequest calldata _req, bytes calldata _signature) external {
  says: setPermissionsForSigner has no caller check, so the admin may send it itself
  for:
  - notes
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admins are set only at initialize (AccountCore:62) or by an admin-signed setPermissionsForSigner (AccountPermissions:57-77); every check re-read passes."
  claims: "fe61ca7acf227b06733436db08428d1ac3bba8e12463b7f1e43a27f1350bbef1"
- who: "skylenet:T-01a26047-4b23-77e1-8498-a99fa98a3df9, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds on the node: one plain-address admin (getAllAdmins), ECDSA recovery at AccountCore.sol:214-217 and AccountPermissions.sol:145-146, direct execute at Account.sol:43"
  claims: "5f5f0bc0e8c519afdc20541351ee5b18f3fa51874df2037fc529ef334424adf4"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends setPermissionsForSigner (AccountPermissions.sol l.57-77; no caller check: setter-open) itself, outside ERC-4337 validation, after its own wallet vouches for its signature, and names a new admin; the lead's #3781 ruling that a setter the holder signs and sends itself counts."
related: []
---

## What happens

This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a
plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting
and no admin can be added; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://eth.blockscout.com/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2?tab=contract) recovers a user operation's signer with ECDSA and accepts
  an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://eth.blockscout.com/address/0x94ec38a5d2eda5a543ab4c08d998338d4082beb2?tab=contract) adds or removes admins on a request whose ECDSA
  signer is an admin.
- [The wallet](https://eth.blockscout.com/address/0x2f08115681441c5cb1295b4eadf5cfdbcada6374?tab=read_proxy) has one admin, a plain address, which can call execute
  directly.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the thirdweb Account implementation `0x94ec38a5`, which its factory `0x4be0ddfe`
names as accountImplementation. _validateSignature (AccountCore, lines 214-217) recovers the user operation's signer
with ECDSA and isValidSigner (lines 92-94) accepts a stored admin; the wallet has no session signers.
setPermissionsForSigner (AccountPermissions, lines 57-77) recovers the request's signer with ECDSA (lines 141-146),
requires an admin and adds or removes admins. execute also accepts a direct call from an admin (Account, line 43), so
a sole admin whose account takes real code keeps its direct calls but can no longer sign user operations or admin
changes. Same reasoning as the filed `account-9653b720-rotate-signer-before-migrating`, for another implementation.

### Checks

- Header facts at block 26,590,000; row 1818 of the post-snapshot rows (#465, task #604), family `0xbdf6970a`, 8 rows of the post-snapshot rows run this code.
- The admin has no code and nonce 0. Rows 1819 (`0x2f114c835b0f313d045cc751847c8faf82566bcd`), 1822
  (`0x5c810f2ee23d4e0491cb3e7d8dab15d98919621f`) and 1821 (`0x517d8742682207ba0922bf982e20669b6c864a7d`) of task #604
  are clones of the same implementation, each with one plain-address admin.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
- 2026-12-10: code_url and the Evidence links point at Blockscout, the only site with the implementation's verified source (AGENTS.md names Etherscan or Sourcify); Etherscan shows no source for the proxy or the implementation (task #1249).
- 2026-12-19: #3781: kept in fixed/: the admin sends its own signed setPermissionsForSigner and vouches.
