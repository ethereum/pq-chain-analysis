---
id: contract-026f7513-relayed-payout
format: 2
title: Payout store accepts an account's ECDSA signature for relayed payouts
status: confirmed
severity: MEDIUM
justification: A forged account key relays its pay to a wallet the forger names; the Repair key can upgrade the store, so MEDIUM.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xefdc11efaeafc7868540eb9266553523b6e18358dbcc8e6218d3546dcbd0d2a0.sol
  proxy_of: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Announce a Repair set that stops trusting ECDSA alone for relayed payouts, in the same set that lets the setup end.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: relayed
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 63955ea367
  says: the store dispatches the relayed function 0x955ea367
  for:
  - what
  - evidence-1
- id: fee-cap
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 56616c756553746f72653a206665652061626f7665203525206f662074686520
  says: the relayer fee is capped at 5% of the pay
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the store recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: pay-lib
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: ffbc5ae49541ae5404c85c7ecdc9e68e9655e87e
  says: the payout is made through the library at 0xffbc5ae4
  for:
  - what
- id: fee-token
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 7277e20423d62b5bc0511c2546b168a80c0b4633
  says: the relayer's fee is paid in token 0x7277e204
  for:
  - what
  - notes
- id: relayer-paid
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: e7f44ff900251fd9310d18af3d3f560baad17f3eec9b266de09a70365bdf269f
  says: it emits RelayerPaid for each relayed payout
  for:
  - notes
- id: lib-impl
  storage: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  says: the payout library is itself a proxy whose code is at 0xeddabd11
  for: [notes]
- id: lib-payto
  selector: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  fn: payToOf(address)
  says: the library answers where an account key's own pay goes (payToOf), so the pay the store holds is its accounts'
  for: [what, notes, whose]
- id: store-asks-payto
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: '63464614c9'
  says: the store asks the library payToOf before it transfers pay
  for: [what, notes]
- id: lib-work-key
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a206e6f74207369676e65642062792074686520776f726b206b65
  says: 'naming a wallet needs the work key''s signature ("PayTo: not signed by the work ke...")'
  for: [notes]
- id: lib-set-once
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a20616c7265616479207365743b206f6e6c79206974732077616c
  says: 'a named wallet can be changed only by that wallet ("PayTo: already set; only its wal...")'
  for: [notes]
- id: admin-code
  code: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  is: contract
  says: the proxy's admin is a contract
  for: [notes]
- id: admin-live
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the admin has sent transactions, so it can act
  for: [notes]
- id: relayed-route
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 6302ae631360e61b
  says: the relayed path calls the library function 0x02ae6313 shifted left six bits, 0xab98c4c0
  for: [what, notes]
- id: lib-relayed
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 63ab98c4c0
  says: the library dispatches 0xab98c4c0
  for: [what, notes]
- id: lib-no-wallet
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a206e6f2077616c6c6574206e616d65643b2069747320706179
  says: 'with no wallet named, a relayed payout reverts ("PayTo: no wallet named; its pay...")'
  for: [what, notes]
- id: store-erc1271
  bytecode: '0x4f9432f0ad3f450d4bf086adfb16b43133ac2531'
  has: 630b135d3f60e11b
  says: the store asks isValidSignature (0x1626ba7e) only when the recovered signer does not match
  for: [notes]
- id: setup-not-ended
  call: '0x026f75139fc123442f14ec0ba9af7be871a47126'
  data: '0x955ea367000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ValueStore: setup not ended'
  says: at the block the relayed call stops at the setup guard
  for: [what, notes]
- id: repair-delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: a set the admin's key announces can be applied 12 hours later
  for: [justification, action, notes]
- id: repair-upgrades
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: 63278f794360e11b
  says: the admin builds the upgradeToAndCall call (0x278f7943 shifted left one bit)
  for: [justification, action, notes]
- id: repair-announce-key-only
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000026f75139fc123442f14ec0ba9af7be871a4712600000000000000000000000000000000000000000000000000000000000000010000000000000000000000004f9432f0ad3f450d4bf086adfb16b43133ac2531000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: an account other than the key cannot announce a set for this store
  for: [justification, notes]
- id: repair-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: one key announces the admin's sets
  for: [justification, notes]
- id: repair-key-no-tx
  nonce: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: 0
  says: the key has never sent a transaction, so it is presumed live
  for: [justification, notes]
- id: forward-endsetup
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  data: '0x44b3d8c8000000000000000000000000026f75139fc123442f14ec0ba9af7be871a47126000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000046e98b0ff00000000000000000000000000000000000000000000000000000000'
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  override: {"0x14f63914aac39eefc8184ecc62a2431cdc676b8a": {"stateDiff": {"0x98eedf79dfc9a9a94dc3fa7eb30a1d37cd334489ecefd7d51adaf871275ae30f": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: 'DineSetup: only lock() ends setup'
  says: even with the store registered as a part (stubbed), the setup's owner cannot forward endSetup to it
  for: [what, notes]
- id: lock-closed
  call: '0x14f63914aac39eefc8184ecc62a2431cdc676b8a'
  fn: lock()()
  from: '0xcf1959eb8c004c30e4636b05a6dd741f6109f617'
  reverts_with: 'DineSetup: first hour started'
  says: and lock(), the only path that calls endSetup on the parts, is refused once the first hour has started
  for: [what, notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relayed call recovers the account's signature by ECDSA first (store-erc1271); the setup forward refuses endSetup and lock() is closed, so the path reopens only with a Repair set"
  claims: "018ecafcf1ec34603b2c71ffb2066a656e6111192b08287264a68887fd845bbc"
related: []
---

## What happens

This store holds pay for accounts of a work marketplace. A relayer can have an account's pay sent to the wallet the account named, keeping a fee of at most 5%, if the account signed with ECDSA. A forged key can name the forger's wallet and take the pay. The store's setup has not ended yet.

## Evidence

- The [decompiled relayed function](code/0xefdc11efaeafc7868540eb9266553523b6e18358dbcc8e6218d3546dcbd0d2a0.sol) checks a deadline and a fee of at most 5% of the pay, recovers the account's signature and pays the relayer.

## Reviewer notes

### Mechanism

955ea367(address account, uint256[] items, uint256 fee, uint256 deadline, bytes sig): calls 0xffbc5ae4 for the account, requires the deadline, a fee within 5% (0x01f4 of 0x2710), recovers the signature (one ecrecover site, reached only from this selector) and pays the relayer in token 0x7277e204 (RelayerPaid). The library call is 0xab98c4c0 (pushed as 0x02ae6313 << 6): the named wallet, else the key itself when no fee is set, else a revert. Lines are paid to that address (0x5269). A setup guard (0x4662) reverts until endSetup, which only 0x14f63914 can call. Admin: Repair 0x4841eb2b, key 0x594aa03b, 12-hour wait. Transparent proxy, admin 0x4841eb2b (live). No transaction to the store up to the block.

### Checks

- Header facts at block 26,590,000: a 794-byte proxy of 0x4f9432f0, admin 0x4841eb2b; neither address verified; value $0.
- Holdings: none on Blockscout; token 0x7277e204 is not priced.
- Path state: closed short of an upgrade. Setup 0x14f63914 never forwards endSetup to a part, and its lock(), which calls endSetup on every part, is refused once the first hour has started; only a Repair set by 0x4841eb2b ends the store's setup. Then a forged key's pay goes where the forger names: funds-loss.
- The signature check (0x519d) accepts an exact ECDSA match first and asks isValidSignature only otherwise, so a forged key passes.

### History

- 2026-12-10: answered for #1122 by skylenet: 955ea367 pays the wallet the key named (library 0xab98c4c0), and naming one takes the key's ECDSA signature, so a forged key with no wallet named takes the pay; the store's Repair admin upgrades it after a 12-hour wait (fork run at block 26,590,000): MEDIUM. The store is not set up yet.
- 2026-12-10: read for #1040 by skylenet: the payout library 0xffbc5ae4 is a proxy over 0xeddabd11 (a PayTo registry, unverified): payToOf(key) gives the key's named wallet or the key; naming one needs the work key's ECDSA signature and the wallet's acceptance, and a named wallet changes only by itself. The store calls payToOf before transfers. The relayed path's own library call 0x02ae6313 has no match in the library's dispatcher, so whether 955ea367 runs and where it pays stays one question. The PQ-1 against PQ-19 question is dropped: a quantum forger takes pay through the signature whatever direct path exists.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: three facts added from the impl bytecode at block 26,590,000 (payout library, fee token, RelayerPaid); the question narrowed to the recipient and to whether a direct payout exists.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the store's setup cannot end without an upgrade (forward of endSetup refused, lock closed); impact funds-loss once a Repair set reopens it; whose users (each account's own pay); question closed.
