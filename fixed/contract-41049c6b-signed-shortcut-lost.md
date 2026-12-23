---
id: contract-41049c6b-signed-shortcut-lost
format: 2
title: Whitelist admins whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut stops for an admin with real code; that admin can still add accounts by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41049c6be960e676269e858c3881eb66a168206e'
  code: bytecode
  code_url: https://etherscan.io/address/0x41049c6be960e676269e858c3881eb66a168206e#code
  proxy_of: '0x6bab0c9d322e8403d6f7fec25d57775912c5673d'
  copies: 2
  family: fd7d32fb3e4a414f27ef8294fd4eadb6
  upgradeable: 'yes'
  admin: '0xa37a98d5bc935d7c293a54a2dd2b378f12668f30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an admin's account takes real code, add whitelisted accounts and admins with direct calls instead
  of signatures.
evidence_level: bytecode
checks:
- id: sigwl
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: addSignedWhitelisted(address,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: signer is not an admin
  says: a signature that recovers a non-admin address is refused by addSignedWhitelisted
  for:
  - evidence-1
  - justification
  - what
- id: sigadm
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: addSignedWhitelistAdmin(address,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: signer is not an admin
  says: a signature that recovers a non-admin address is refused by addSignedWhitelistAdmin
  for:
  - justification
  - what
- id: zerowl
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: addSignedWhitelisted(address,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011e'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: Invalid signature
  says: a signature that recovers nothing is refused by addSignedWhitelisted
  for:
  - what
- id: isadmin
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x1c8a536e89918e3b548a932f333cded442394d10'
  is: 'true'
  says: 0x1c8a536e89918e3b548a932f333cded442394d10 holds the WhitelistAdmin role
  for:
  - action
  - evidence-1
  - what
- id: directwl
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: addWhitelisted(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x1c8a536e89918e3b548a932f333cded442394d10'
  override:
    '0x1c8a536e89918e3b548a932f333cded442394d10':
      code: '0x00'
  is: ''
  says: addWhitelisted called directly by the admin, given real code, succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: directadm
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: addWhitelistAdmin(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x1c8a536e89918e3b548a932f333cded442394d10'
  override:
    '0x1c8a536e89918e3b548a932f333cded442394d10':
      code: '0x00'
  is: ''
  says: addWhitelistAdmin called directly by the admin, given real code, succeeds
  for:
  - action
  - justification
  - what
- id: wdgate
  call: '0x41049c6be960e676269e858c3881eb66a168206e'
  fn: withdrawETH(address,uint256)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: 'WhitelistedRole: caller does not have the Whitelisted role'
  says: withdrawETH reverts for a caller without the whitelisted role
  for:
  - what
- id: usetx
  tx: '0x0ebc5768dddc1985028631f1e85b95be9a64ce01c925819d2f1dc73a250438b6'
  to: '0x41049c6be960e676269e858c3881eb66a168206e'
  ok: true
  says: a transaction to the proxy at block 10,731,791 succeeded
  for:
  - evidence-2
  - what
- id: noerc1271
  bytecode: '0x6bab0c9d322e8403d6f7fec25d57775912c5673d'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code holds no ERC-1271 selector
  for:
  - what
- id: initadm
  logs: '0x41049c6be960e676269e858c3881eb66a168206e'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10729792
  to: 10731791
  count: 1
  has: 1c8a536e89918e3b548a932f333cded442394d10
  says: one WhitelistAdminAdded log for 0x1c8a536e89918e3b548a932f333cded442394d10 in these blocks
  for:
  - what
- id: adminnonce
  nonce: '0x1c8a536e89918e3b548a932f333cded442394d10'
  is: 0
  says: 0x1c8a536e89918e3b548a932f333cded442394d10 has sent no transaction
  for:
  - what
- id: uselog
  logs: '0x41049c6be960e676269e858c3881eb66a168206e'
  topic: '0xee1504a83b6d4a361f4c1dc78ab59bfa30d6a3b6612c403e86bb01ef2984295f'
  from: 10731791
  to: 10731791
  count: 1
  has: 4b69bdf310cfb8e54099a1882220fbe0f6780406
  says: one WhitelistedAdded log for 0x4b69bdf310cfb8e54099a1882220fbe0f6780406 in block 10,731,791
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41049c6b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL candidate on bytecode: an admin''s ECDSA signature
    adds whitelisted accounts or admins; admins can do both directly. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9fc007218c3db6497283893f9f4ac07012d4003a2f4737f77586e82408835799"
related: []
---

## What happens

One whitelist admin's ECDSA signature lets anyone add a whitelisted account or a new admin here; the withdrawals need the whitelisted role. An admin whose account takes real code loses this signed path but keeps the direct calls. The admin still holds its role; the path was used in August 2020.

## Evidence

- On [the proxy](https://etherscan.io/address/0x41049c6be960e676269e858c3881eb66a168206e#code), a signature from a non-admin reverts with "signer is not an admin"; admin 0x1c8a536e89918e3b548a932f333cded442394d10 adds accounts directly.
- [A transaction](https://etherscan.io/tx/0x0ebc5768dddc1985028631f1e85b95be9a64ce01c925819d2f1dc73a250438b6) to the proxy in August 2020 succeeded and added a whitelisted account.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x6bab0c9d322e8403d6f7fec25d57775912c5673d. addSignedWhitelisted(address,bytes) and addSignedWhitelistAdmin(address,bytes) build a prefixed message hash, recover one ECDSA signer, revert with 'Invalid signature' when nothing is recovered and with 'signer is not an admin' when the recovered address lacks the WhitelistAdmin role, then add the account to the whitelisted or admin role (with a replay guard). One admin key is the fewest keys on each signed path. The same acts are open by direct call: addWhitelisted and addWhitelistAdmin from any admin; an admin can also renounceWhitelistAdmin. The admin set is rotated by the admins themselves; the proxy's upgrade admin is 0xa37a98d5bc935d7c293a54a2dd2b378f12668f30. withdrawETH and withdrawERC20 revert for callers without the whitelisted role. Admin 0x1c8a536e89918e3b548a932f333cded442394d10 was added at initialisation (block 10,731,786), has no code and has never sent a transaction; it signs only off chain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: the implementation's runtime code holds no isValidSignature selector.
- Ruled out: a recovered zero address passing: a signature with v = 30 reverts with 'Invalid signature' on both signed functions.
- Ruled out: a rotation notice: the admin keeps the same acts by direct call, so the signed path is a shortcut, not the only way.
- Ruled out: a fixed gas amount: the scanner found no constant gas on the recovery and no replay of this code exists; not checked further in bytecode.
- Ruled out: the other address running this code is not part of this card.

### Questions

- Which other accounts hold the WhitelistAdmin role at the block? Only the initialisation logs (blocks 10,729,792 to 10,731,791) were read; they show 0x1c8a536e89918e3b548a932f333cded442394d10.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
