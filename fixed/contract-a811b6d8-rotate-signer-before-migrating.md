---
id: contract-a811b6d8-rotate-signer-before-migrating
format: 2
title: Wallet clone's admin must add a new key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Adding or removing a module needs an admin signature, lost once that admin migrates unless another
  is added first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  code: bytecode
  code_url: https://etherscan.io/address/0xa811b6d840f3eed85a2e8b36e4738114bccd5e67#code
  proxy_of: '0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d'
  copies: 3864
  family: f90c050ca64e45ccf0ee7e82c9e7100e
  upgradeable: 'no'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin add a new admin key with addWhitelistAdmin before its account takes real code, then renounce
  the old key.
evidence_level: bytecode
checks:
- id: modadd
  call: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  data: '0x4db11f3e00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ee74a77e1a77973bda2cd0e6f53ef4c5c25c1dc928b94d7ed9e81f56ffb2e1803fd1596808d8df29bbecca3aed5ca0bc4cdb64f3c60d83967b3212dc1d466a7f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not an admin
  says: addModule recovers the signature from a random key and then requires the signer to be an admin
  for:
  - evidence-1
  - justification
  - what
- id: modremove
  call: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  data: '0x0c070ff000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ee74a77e1a77973bda2cd0e6f53ef4c5c25c1dc928b94d7ed9e81f56ffb2e1803fd1596808d8df29bbecca3aed5ca0bc4cdb64f3c60d83967b3212dc1d466a7f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not an admin
  says: removeModule asks the same of its signer
  for:
  - evidence-1
  - what
- id: nonce-cancel
  call: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  data: '0x5ff00bf100000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ee74a77e1a77973bda2cd0e6f53ef4c5c25c1dc928b94d7ed9e81f56ffb2e1803fd1596808d8df29bbecca3aed5ca0bc4cdb64f3c60d83967b3212dc1d466a7f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not an admin
  says: the nonce-cancel function asks the same of its signer
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: admin-added
  logs: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  topics:
  - '0x000000000000000000000000b07ffa7829ca959a470802bfa1a3a88324a08f92'
  from: 12143423
  to: 12143423
  count: 1
  says: in the block this wallet was created, 0xb07ffa78... was added as an admin
  for:
  - evidence-2
  - what
- id: admin-live
  call: '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xb07ffa7829ca959a470802bfa1a3a88324a08f92'
  is: 'true'
  says: that account is still an admin at the pinned block
  for:
  - what
- id: admin-code
  code: '0xb07ffa7829ca959a470802bfa1a3a88324a08f92'
  is: empty
  says: that admin account has no code
  for:
  - what
- id: adminsel
  selector: '0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d'
  fn: addWhitelistAdmin(address)
  says: the implementation has addWhitelistAdmin, which an admin calls to add another admin
  for:
  - action
  - justification
- id: renouncesel
  selector: '0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d'
  fn: renounceWhitelistAdmin()
  says: and renounceWhitelistAdmin, which an admin calls to give up the role
  for:
  - action
- id: idle-bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  is: '5546000000000000'
  says: the wallet's ETH balance at the pinned block
  for:
  - what
- id: idle-bal-90d
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa811b6d840f3eed85a2e8b36e4738114bccd5e67'
  at: 25790999
  is: '5546000000000000'
  says: 'the same balance about 90 days earlier: nothing moved'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a811b6d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card should say the wallet looks idle: ETH balance unchanged 90 days back (idle-bal-now,
    idle-bal-90d), its only known admin has nonce 0 (admin-never-sent). Study row says 16 txs in 90 days, the dossier
    0: could not be checked through the gateway (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet clone''s admin must add a new key before its account takes real code. Each admin key of this
    wallet clone can sign to add or remove a module or cancel a nonce. The signature is checked with ECDSA alone;
    the deployment admin has no code. An admin whose account takes real code can no longer sign; a 7702 delegation
    works. Its ETH is unchanged for 90 days. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addModule/removeModule/nonce-cancel revert 'Signer is not an admin' for non-admins, no ERC-1271 selector, admin is code-less and addWhitelistAdmin exists, per the checks."
  claims: "58c5c8898dd88c4e822d5637bc3f2f5af25235e184b41e21b2b680efba9a7525"
related: []
---

## What happens

Each admin key of this wallet clone can sign to add or remove a module or cancel a nonce. The signature is checked with ECDSA alone; the deployment admin has no code. An admin whose account takes real code can no longer sign; a 7702 delegation works. Its ETH is unchanged for 90 days.

## Evidence

- [Implementation code](https://etherscan.io/address/0x25b7d63b89bed6d1e104ffc627a21c8c30454a7d#code): module add, remove and nonce cancel each end in a check that the signer is an admin.
- [Creation transaction](https://etherscan.io/tx/0xe1a52efb24984a9f6d1c1a9f6390cc68ae908519a645d70c56d74578ad669d80) records the admin added when this wallet was created.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of an unverified 10,784-byte implementation (a deposit wallet with WhitelistAdmin and Whitelisted roles and a module list). addModule (0x4db11f3e), removeModule (0x0c070ff0) and a nonce-cancel function (0x5ff00bf1) each take an ECDSA signature (OpenZeppelin ECDSA revert strings, no ERC-1271 selector in the code), recover the signer and require it to hold the admin role in the roles mapping; a recovered non-admin reverts with 'Signer is not an admin'. No direct function adds or removes a module (every selector in the dispatcher is listed in the checks or resolves to a role, withdraw or invoke function). A current admin can add another admin directly (addWhitelistAdmin) and an admin can renounce, so the key is replaceable before migration. Read from a decompiler (heimdall) and confirmed by simulated calls; the source is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,864 addresses run this code.
- Ruled out: an ERC-1271 path for admins with code: no isValidSignature selector (both forms) exists in the implementation.
- Ruled out: addSignedWhitelisted and addSignedWhitelistAdmin also recover an admin, but addWhitelisted and addWhitelistAdmin do the same act by a direct call, so those two are a signed shortcut, not what this card is about.
- Ruled out: the wallet is not idle: its ETH balance is 0 at block 20,000,000 and 0.005546 ETH at the pinned block; I make no claim about recent calls.
- Ruled out: 3,863 other addresses run the same clone code; each has its own admins, which this card does not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
