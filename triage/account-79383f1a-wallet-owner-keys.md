---
id: account-79383f1a-wallet-owner-keys
format: 2
title: "thirdweb account moves its funds on one ECDSA admin key"
status: candidate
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
  project:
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
  whose:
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
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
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

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
