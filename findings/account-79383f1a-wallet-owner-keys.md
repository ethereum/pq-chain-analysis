---
id: account-79383f1a-wallet-owner-keys
format: 2
title: "thirdweb account moves its funds on one ECDSA admin key"
status: confirmed
severity: MEDIUM
justification: "One ECDSA admin key moves everything; MEDIUM as the admin can add a contract admin and remove itself."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x79383f1ab202c0f7ad755e298c4ab544296c9fdf"
  name: "Account"
  project: thirdweb
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79383f1ab202c0f7ad755e298c4ab544296c9fdf#code
  proxy_of: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5933
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a post-quantum or contract admin and remove the ECDSA admin key, or move the funds to a post-quantum wallet."
evidence_level: source
checks:
- id: recover
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/prebuilts/account/utils/AccountCore.sol"
  line: 215
  has: "address signer = hash.recover(userOp.signature);"
  says: a user operation is checked by recovering the signer with ECDSA
  for: [what, evidence-1]
- id: admin
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/prebuilts/account/utils/AccountCore.sol"
  line: 92
  has: "if (_accountPermissionsStorage().isAdmin[_signer]) {"
  says: an admin signer passes alone
  for: [what, evidence-1]
- id: direct
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/prebuilts/account/non-upgradeable/Account.sol"
  line: 46
  has: "require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), \"Account: not admin or EntryPoint.\");"
  says: an admin can also call the account directly, so a contract admin works
  for: [justification, action]
- id: perm
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/extension/upgradeable/AccountPermissions.sol"
  line: 146
  has: "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"
  says: an admin signs the request that adds or removes admins
  for: [justification, action]
- id: admins
  call: "0x79383f1ab202c0f7ad755e298c4ab544296c9fdf"
  fn: getAllAdmins()(address[])
  is: ["0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8"]
  says: the account has one admin
  for: [what, evidence-2]
- id: key-2fd9a6ef
  code: "0x2fd9a6ef47e02641cc1ebd78956dab26f565a8f8"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: team
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/extension/upgradeable/AccountPermissions.sol"
  line: 4
  has: "/// @author thirdweb"
  says: the verified source names thirdweb as its author
  for: [project]
- id: whose
  source: "0xf22175c80c6e074c171811c59c6c0087e2a6a346"
  file: "contracts/prebuilts/account/non-upgradeable/Account.sol"
  line: 111
  has: "function execute(address _target, uint256 _value, bytes calldata _calldata) external virtual onlyAdminOrEntrypoint {"
  says: the account sends its ETH and tokens only where its admin's call or user operation directs, so its funds are the admin's
  for: [whose]
- id: signed
  tx: "0x4e119faf1581f2cf8fbd30ef5ce85bbb52a970a13458c3e09a740b8a989cf3a1"
  to: "0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789"
  ok: true
  says: a user operation for this account succeeded at block 24,122,438
  for: [what]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One ECDSA admin (0x2fd9a6ef) is the account's only admin; userOp recovery accepts it alone, it signed on chain, and admin-signed requests can add a contract admin: MEDIUM."
  claims: "879ef49d4d23e8d7d2667de0d1bca3ae4307f107a56c90b0fb3a3fe7ceaec3ff"
related: [account-79383f1a-rotate-signer-before-migrating]
---

## What happens

This thirdweb account runs user operations signed by an admin, and its one admin is an ECDSA key. A quantum attacker who recovers that key from its public signatures signs as the admin and moves everything the account holds.

## Evidence

- The [verified logic](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts it alone if it is an admin.
- The [account](https://etherscan.io/address/0x79383f1ab202c0f7ad755e298c4ab544296c9fdf)'s one admin is a key with no code.

## Reviewer notes

### Mechanism

_validateSignature recovers the signer with ECDSA (AccountCore.sol line 215) and isValidSigner accepts an admin outright (line 92); execute accepts the entry point or an admin calling directly (Account.sol line 46). Admins are set by an admin-signed permission request (AccountPermissions.sol line 146), so the admin can add a contract admin, which acts by calling execute, and remove itself: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 45 bytes
- EIP-1167 clone of 0xf22175c80c6e074c171811c59c6c0087e2a6a346 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,649,000: no answer
- Sourcify/Blockscout/Routescan for 0x79383f1ab202c0f7ad755e298c4ab544296c9fdf: verified, name Account
- Sourcify/Blockscout/Routescan for 0xf22175c80c6e074c171811c59c6c0087e2a6a346: verified, name Account
- value at block 26,649,000: 4.21 ETH + 1 priced token = $5,933
- The user operation in tx 0x4e119faf (block 24,122,438) carries a signature that recovers to the admin 0x2fd9a6ef, so its public key is on chain.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
