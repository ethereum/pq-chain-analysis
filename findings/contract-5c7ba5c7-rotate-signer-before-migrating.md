---
id: contract-5c7ba5c7-rotate-signer-before-migrating
format: 2
title: Wallet owner should add another admin key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; it can add a new admin key by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  code: bytecode
  code_url: https://etherscan.io/address/0x5c7ba5c752e9e570ecb485064745804922c34459#code
  proxy_of: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  copies: 4
  family: f5c61debe4717ff4b932d7af04090a4f
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add another admin key with addWhitelistAdmin before moving 0x4647521a804452ab74e0854090713b03149ffaea to
  real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  has: 363d3d373d3d3d363d735f81bc4ccfcbab21913cbd4c2a6ec07be2c234785af4
  says: the runtime code is a minimal clone that delegates every call to 0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478
  for:
  - what
- id: ecdsa
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the half-order bound of a standard ECDSA recovery routine
  for:
  - evidence-1
  - what
- id: role-fn
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 5b600061098f60658363ffffffff612d491656
  says: the code holds a role lookup on the mapping at slot 0x65
  for:
  - evidence-1
  - what
- id: role-vault
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 5b61210f81611fdc56
  says: the code holds a jump into the role lookup at offset 0x1fdc after one recovery
  for:
  - evidence-1
  - justification
  - what
- id: role-admin
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 5b61294d81611fdc56
  says: the code holds a second jump into the role lookup at offset 0x1fdc after a recovery
  for:
  - justification
  - what
- id: role-wl
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 5b61289d81611fdc56
  says: the code holds a third jump into the role lookup at offset 0x1fdc after a recovery
  for:
  - evidence-2
  - what
- id: role-module
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 5b905061062581611fdc56
  says: the code holds a fourth jump into the role lookup at offset 0x1fdc after a recovery
  for:
  - what
- id: randsig
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: addSignedWhitelistAdmin(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0aa4d61fb0027e92747203cd006481db99c6a0e616e1dd8d255ab2581661d7673caf3413257e78a925fd5801d541cd3f47f6fee60fd0cd5c7854ce133f7b3a481c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: signer is not an admin
  says: addSignedWhitelistAdmin with a well-formed signature from a non-admin key reverts with 'signer is not an
    admin'
  for:
  - evidence-1
  - what
- id: junk
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: addSignedWhitelistAdmin(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: addSignedWhitelistAdmin with a junk signature reverts with 'Invalid signature'
  for:
  - evidence-1
- id: owner-admin
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x4647521a804452ab74e0854090713b03149ffaea'
  is: true
  says: isWhitelistAdmin returns true for 0x4647521a804452ab74e0854090713b03149ffaea
  for:
  - action
  - what
- id: owner-code
  code: '0x4647521a804452ab74e0854090713b03149ffaea'
  is: empty
  says: 0x4647521a804452ab74e0854090713b03149ffaea has no code
  for:
  - action
- id: rotate
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: addWhitelistAdmin(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4647521a804452ab74e0854090713b03149ffaea'
  is: []
  says: addWhitelistAdmin called directly by 0x4647521a804452ab74e0854090713b03149ffaea does not revert
  for:
  - action
  - justification
  - what
- id: rotate-stranger
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: addWhitelistAdmin(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: caller does not have the WhitelistAdmin role
  says: addWhitelistAdmin called by a non-admin reverts with the WhitelistAdmin role message
  for:
  - justification
- id: withdraw-owner
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: withdrawERC20(address,address,uint256)()
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0x4647521a804452ab74e0854090713b03149ffaea'
  - 125668
  from: '0x4647521a804452ab74e0854090713b03149ffaea'
  is: []
  says: withdrawERC20 of the USDC balance to 0x4647521a804452ab74e0854090713b03149ffaea, called directly by it,
    does not revert
  for:
  - what
  - whose
- id: withdraw-other
  call: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  fn: withdrawERC20(address,address,uint256)()
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x4647521a804452ab74e0854090713b03149ffaea'
  reverts_with: You can only withdraw to an owner address
  says: withdrawERC20 to a non-admin address reverts with 'You can only withdraw to an owner address'
  for:
  - whose
- id: withdraw-str
  bytecode: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  has: 596f752063616e206f6e6c7920776974686472617720746f20616e206f776e65
  says: the code holds the text 'You can only withdraw to an owne'
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c7ba5c752e9e570ecb485064745804922c34459'
  is: 125668
  says: USDC balanceOf the wallet is 125668 (0.125668 USDC)
  for:
  - notes
- id: no1271
  selector: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the selector of isValidSignature(bytes32,bytes) is absent from the code
  for:
  - what
- id: no1271-legacy
  selector: '0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the selector of isValidSignature(bytes,bytes) is absent from the code
  for:
  - what
- id: tx-2020
  tx: '0xe48c2c04691ddc754f7dd39598f518c0da87b68ee2b19fc8f9a6c9477193312a'
  to: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  ok: true
  says: the transaction to the wallet succeeded
  for:
  - evidence-2
  - what
- id: wl-event
  logs: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  topic: '0xee1504a83b6d4a361f4c1dc78ab59bfa30d6a3b6612c403e86bb01ef2984295f'
  from: 11149272
  to: 11149272
  count: 1
  has: 4b69bdf310cfb8e54099a1882220fbe0f6780406
  says: one WhitelistedAdded log for 0x4b69bdf310cfb8e54099a1882220fbe0f6780406 in block 11,149,272
  for:
  - evidence-2
- id: created
  logs: '0x5c7ba5c752e9e570ecb485064745804922c34459'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 11147273
  to: 11149272
  count: 1
  has: 4647521a804452ab74e0854090713b03149ffaea
  says: one WhitelistAdminAdded log, for 0x4647521a804452ab74e0854090713b03149ffaea, in blocks 11,147,273 to 11,149,272
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c7ba5c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: smart-wallet clone whose signed paths each need
    one admin''s ECDSA signature; the admin can add admins directly. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "13522654a6a37aac5583197ea3f9a91e841408603e6584f5b8489ad115591dff"
related: []
---

## What happens

This smart wallet accepts relayed ECDSA signatures from any one admin key, such as 0x4647521a804452ab74e0854090713b03149ffaea. If that account takes real code, its signatures stop counting; direct calls still work. It was used through a relayer in 2020; nothing called it in the 90 days to the block.

## Evidence

- The [wallet code](https://etherscan.io/address/0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478#code) recovers each signature with ECDSA and refuses it unless the signer is an admin.
- A [relayed transaction](https://etherscan.io/tx/0xe48c2c04691ddc754f7dd39598f518c0da87b68ee2b19fc8f9a6c9477193312a) added a whitelisted address on an admin's signature in 2020.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0x5f81bc4ccfcbab21913cbd4c2a6ec07be2c23478. Five signed paths (addSignedWhitelistAdmin, addSignedWhitelisted, two module functions, and the vault deposit or withdraw path) hash their arguments with the wallet's own address, recover with a standard ECDSA routine that forwards all gas (code offset 0x33a4), require a non-zero signer ('Invalid signature'), then require the signer to hold the admin role, a Roles mapping at slot 0x65 (offset 0x1fdc), else revert 'signer is not an admin'. One admin key is enough on every signed path. The admin 0x4647521a804452ab74e0854090713b03149ffaea was set at creation, has no code and never sent a transaction itself; a relayer, 0x3c7d4151b5e18b87b427fac1cf86be3943b6e53c, sends its signed calls. An admin can call addWhitelistAdmin, withdrawETH, withdrawERC20 and renounceWhitelistAdmin directly; withdrawals go only to admin addresses. The vault and module functions have no direct-call twin, but a new ECDSA admin key added by a direct call can sign them.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for admins with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at offset 0x3463).
- Ruled out: a junk or zero signature: both revert with 'Invalid signature' at the block.
- Ruled out: a rated sender-gas-limit issue: the relayer's 2020 transaction used 54,788 of 66,297 gas; no replay of this address is recorded and nothing called it in 90 days, so none is filed here.
- Ruled out: the other three clones of this code are separate rows with their own admins; this card covers this address only.
- Ruled out: whether more admins were added after block 11,149,272 is not read (logs beyond one 2,000-block window); the card claims only that 0x4647521a804452ab74e0854090713b03149ffaea is one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
