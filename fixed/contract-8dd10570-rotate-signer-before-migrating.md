---
id: contract-8dd10570-rotate-signer-before-migrating
format: 2
title: Allowlist registry's signed entries stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the admin can set a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0#code
  proxy_of: "0xfaf6513bac7256b4cfd5927618fca8c33791be25"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd73ac1ad8990f48eb1f7ef8d9eeef987baa9f31b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new authorizedSigner with setAuthorizedSigner before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000faf6513bac7256b4cfd5927618fca8c33791be25'
  says: the EIP-1967 slot names the logic 0xfaf6513b
  for:
  - what
- id: signer
  call: '0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0'
  fn: authorizedSigner()(address)
  is: '0x923ebb7783f20323f0fa968e8114a78e60b3e5f4'
  says: the contract stores one authorizedSigner, 0x923e...e5f4
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x923ebb7783f20323f0fa968e8114a78e60b3e5f4'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1139
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: typehash-add
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 262da06ea5541b2b86dc41e83c3e83b21d4e431985aaf44f67be4996b387c8cd
  says: ALLOWLIST_BATCH_FOR_USER_TYPEHASH (read back by its getter) is hashed in the logic
  for:
  - what
  - evidence-1
  - evidence-2
- id: typehash-remove
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 4d3435b839f1642fb7a90bfca7d0c442fb36dabcc59b0e2f4aef6cbe4c46d89f
  says: REMOVAL_TYPEHASH is hashed in the logic
  for:
  - what
  - evidence-1
- id: typehash-migrate
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 6325940bfb33171012a1b4dfa44248d10eced785a9a33356f6e6adc88ae6c1a5
  says: MIGRATION_TYPEHASH is hashed in the logic
  for:
  - what
  - evidence-1
- id: typehash-rotate
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 250448db4b4e99b6a5b03f593bc418285f0984f76a337a28072c954f1b6b36b2
  says: SIGNER_ROTATION_TYPEHASH is hashed in the logic
  for:
  - what
  - evidence-1
- id: arm-add
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 630797354414
  says: selector 0x07973544, the signed batch add, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: arm-remove
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 637111fd5614
  says: selector 0x7111fd56, the signed removal, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: arm-migrate
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 635a99013414
  says: selector 0x5a990134, the signed migration, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: arm-rotate
  bytecode: '0xfaf6513bac7256b4cfd5927618fca8c33791be25'
  has: 633096aa5114
  says: selector 0x3096aa51, the signed signer rotation, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: set-who
  call: '0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0'
  fn: setAuthorizedSigner(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x59c8e590c6db1e4bda99a29fa3922ecc2978c632'
  is: []
  says: the admin can replace the key with setAuthorizedSigner
  for:
  - justification
  - action
  - evidence-3
- id: set-other
  call: '0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0'
  fn: setAuthorizedSigner(address)()
  args: *id001
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: "0x52114e48"
  says: anyone else is refused
  for:
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads at the block settle it: authorizedSigner has no code, all four typehashes and arms are in the logic, the admin's setter succeeds and others revert."
  claims: "1f7adf5c1bca1281f7f7e443d6dde938dc5787f66804dfbdba7c93d4346c6dc0"
related: []
---

## What happens

This allowlist registry, paused at the block, trusts one stored authorizedSigner key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the admin sets another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xfaf6513bac7256b4cfd5927618fca8c33791be25#code) compares an ecrecover result with the stored authorizedSigner 0x923e...e5f4, with no ERC-1271 path.
- Four signed [entries](https://etherscan.io/address/0xfaf6513bac7256b4cfd5927618fca8c33791be25#code) hash typehashes with the call's arguments and write the registry; a wrong signer is refused.
- The admin 0x59c8...c632 can replace the key on the [contract](https://etherscan.io/address/0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xfaf6513b. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is authorizedSigner (0x923e...e5f4). The signed entries are selector 0x07973544 (batch allowlist add, ALLOWLIST_BATCH_FOR_USER_TYPEHASH), 0x7111fd56 (removal, REMOVAL_TYPEHASH), 0x5a990134 (migration, MIGRATION_TYPEHASH) and 0x3096aa51 (signer rotation, SIGNER_ROTATION_TYPEHASH). Each builds an EIP-712 digest from its typehash, the call's arguments and the domain, takes a 65-byte signature, refuses malleable s values, recovers through a shared helper with a real ecrecover staticcall, and reverts when the recovered address is not authorizedSigner. Each records a single-use nonce first (the map isNonceUsed(bytes32) reads). The batch add writes allowlist entries for a user; the removal and migration move or clear them; the rotation path requires a new signer that differs from the current one. The logic has no isValidSignature call. The contract is paused at the block, so all signed entries are also gated on the pause flag clearing. No signed transaction was found to trace in the 20,000 blocks before the block. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 997 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xfaf6513bac7256b4cfd5927618fca8c33791be25
- EIP-1967 admin slot at block 26,590,000: 0xd73ac1ad8990f48eb1f7ef8d9eeef987baa9f31b
- Sourcify/Blockscout for 0x8dd105702a56ea2ec4bccc697b2d73ba3e87a7d0: not verified
- Sourcify/Blockscout for 0xfaf6513bac7256b4cfd5927618fca8c33791be25: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; authorizedSigner 0x923e...e5f4 has no code.
- The four typehash getters read on the proxy at block 26,590,000 (ALLOWLIST_BATCH_FOR_USER, REMOVAL, MIGRATION, SIGNER_ROTATION) match constants that each appear twice in the runtime bytecode (getter and signed body).
- Disassembly of the runtime bytecode: the dispatcher sends 0x07973544, 0x7111fd56, 0x5a990134 and 0x3096aa51 to bodies that build their typehash digest, check a single-use nonce, then reach one shared recovery wrapper (s-malleability check, then a real ecrecover staticcall) compared with the stored authorizedSigner.
- heimdall decompilation of the logic: the signed bodies write the allowlist maps, and the rotation path requires the new signer to differ from the current authorizedSigner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 111).
- 2026-12-10: read the four signed entry paths from bytecode; confirmed by parithosh:01a25b36-9d47 (Zhipu (GLM)).
