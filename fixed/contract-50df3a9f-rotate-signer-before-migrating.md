---
id: contract-50df3a9f-rotate-signer-before-migrating
format: 2
title: Lot sales stop accepting an admin's signature once it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an admin moves to real code; any other admin can add a new key to the registry.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  code: bytecode
  code_url: https://etherscan.io/address/0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d#code
  copies: 2
  family: 4fbecd1abe4deb6be89d2c716f0335d0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new admin key with addAdmin__ and remove the old one before moving an admin's account to real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 5b61035683838333610ba756
  says: the external function 0x7e413d87 reaches the signed routine at 0x0ba7 with the caller as an argument
  for:
  - what
- id: admin-check
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 5b6002546040805184356020808301919091528501358183015290840135606080830191909152840135608082015283916001600160a01b0316906313796e5f
  says: the signed routine reads the registry from slot 2, hashes four signed words and prepares a call to isAdmin__(address)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a STATICCALL to the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: sig-reject
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 546865207369676e6174757265206973206e6f7420636f7272656374
  says: the call reverts with 'The signature is not correct' when the registry does not confirm the signer
  for:
  - what
- id: lot
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 546865206c6f7420697320616c72656164792072656769737465726564
  says: the signed routine registers a lot ('The lot is already registered')
  for:
  - what
- id: no-1271
  bytecode: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: registry-slot
  storage: '0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d'
  slot: '0x2'
  is: '0x000000000000000000000000cb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  says: the admin registry the contract asks is 0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9
  for:
  - what
- id: reg-add
  selector: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  fn: addAdmin__(address)
  says: the registry has a function to add an admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-del
  selector: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  fn: delAdmin__(address)
  says: the registry has a function to remove an admin
  for:
  - action
  - evidence-2
  - what
- id: reg-gate
  bytecode: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  has: 54686973206f7065726174696f6e206f6e6c7920666f722061646d696e
  says: the registry's admin functions revert 'This operation only for admin' when the caller is not in its admin
    mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live-admin
  call: '0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9'
  fn: isAdmin__(address)(bool)
  args:
  - '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: true
  says: the registry's deployer is an admin at the block
  for:
  - justification
- id: live-admin-eoa
  code: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: empty
  says: that admin has no code
  for:
  - justification
- id: live-admin-nonce
  nonce: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  min: 127
  says: that admin has sent 127 transactions
  for:
  - justification
- id: reg-deploy
  tx: '0x654a09b6a4c41732c7c4a2bbc8dc0c70f4371a452509852f057e8cccdf50d350'
  ok: true
  says: the registry was created by 0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df at block 19,682,020
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-50df3a9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified lot registry that accepts a lot only with a signature from an admin of registry
    0xcb75e3c9, whose admins can add and remove admins: INFORMATIONAL under PQ-17 (was LOW). Read from bytecode,
    so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks hold: 0x7e413d87 reaches 0x0ba7 which ecrecovers and asks registry isAdmin__, no 1271; registry addAdmin__/delAdmin__ gated by admin mapping (0x012b, 0x0229)"
  claims: "36d382809895d100262ea8c25fdccdb8b9c4ac5e5b41aaf643e5a09c3f42feab"
related: []
---

## What happens

The contract registers a caller's lot for sale only with a signature from an admin of a separate admin registry. An admin whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. Any admin can add or remove admins.

## Evidence

- The [bytecode](https://etherscan.io/address/0x50df3a9f91c66f323e7fdacb93bb8dc234aaf70d#code) recovers the signer with ECDSA and asks the registry's isAdmin__ about it, with no ERC-1271 path.
- The [admin registry](https://etherscan.io/address/0xcb75f255e45bf2faf8e266b3fdbfc8e2c920e3c9#code) lets an admin call addAdmin__ and delAdmin__.

## Reviewer notes

### Mechanism

Selector 0x7e413d87 (non-payable) decodes (uint256, uint256, struct) and jumps to the routine at 0x0ba7 with CALLER. That routine reads the registry address from slot 2, hashes the struct's first four words under the Ethereum Signed Message prefix, recovers the signer with the precompile at address 1 (all gas forwarded, routine at 0x1260), and calls isAdmin__(signer) on the registry; false reverts with 'The signature is not correct'. It then requires the struct's nonce to exceed the stored one for the lot, a nonzero amount and a tax below 10,000, refuses a lot already registered to someone else, calls sale__ on the inventory in slot 3 and records the lot. The registry 0xcb75...e3c9 keeps admins in a mapping at slot 0; addAdmin__ and delAdmin__ require the caller to be an admin (revert 'This operation only for admin'), and delAdmin__ refuses to delete the caller itself. Account 0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df, which deployed both contracts (blocks 19,682,020 and 19,682,078), is an admin at the block, has no code and has sent 127 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, and the only recovery routine (0x1260) is reached from the signed path alone.
- Ruled out: replacing the registry: no SSTORE in the runtime code writes slot 2 (the writes are to slots 1, 3, 4 and to mappings), so the registry is fixed, but its admin set is not.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the price change alone does not break it.
- Ruled out: an unset or dead key: the registry's deployer is an admin at the block and is an account without code that has sent 127 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
