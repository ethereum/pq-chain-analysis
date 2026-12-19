---
id: contract-2238f90f-rotate-signer-before-migrating
format: 2
title: Relayer admin and validator key must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the owner can replace the admin and the validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  code: bytecode
  code_url: https://etherscan.io/address/0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c#code
  proxy_of: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  copies: 2
  family: eb1d072940a8db69d8e2e03ce9ef9a52
  upgradeable: 'yes'
  admin: '0xb096258fe878c4408e7c61cba161201a23569970'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner replace the admin key and the validator before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 63ac30ec57
  says: the implementation dispatches the message function with selector 0xac30ec57
  for:
  - what
- id: ecrecover
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 5b838052039060015afa15
  says: a signature is recovered by a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: adminmsg
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 41646d696e207369676e6174757265206e6f7420666f756e64
  says: the code reverts with the text 'Admin signature not found'
  for:
  - evidence-1
  - what
- id: admincmp
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 5b6001600160a01b03821691908203611bd5578b54
  says: a recovered address is compared with a stored address, skipping the zero address
  for:
  - evidence-1
  - what
- id: thrmsg
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 4e6f7420656e6f7567682076616c6964207369676e6174757265732e
  says: the code reverts with 'Not enough valid signatures'
  for:
  - what
- id: no1271
  selector: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - what
- id: admin
  storage: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  slot: '0x7af6d47e7b6d3d6e7db7ce0794c840af8f5c2c064a98879201c91136ad545f00'
  is: '0xdff5b078777d55d4ec6e4f34c40257277aa257a0'
  says: the stored admin address is the key 0xdff5...57a0
  for:
  - justification
  - what
- id: vlen
  storage: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  slot: '0x7af6d47e7b6d3d6e7db7ce0794c840af8f5c2c064a98879201c91136ad545f02'
  is: 1
  says: the validator list has one entry
  for:
  - what
- id: v0
  storage: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  slot: '0xa4bbfc99cb75beac37f053df311082e728884056d1d788cf0ef3828b7b3d7a68'
  is: '0xdff5b078777d55d4ec6e4f34c40257277aa257a0'
  says: the only validator is the same key
  for:
  - justification
  - what
- id: thr
  storage: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  slot: '0x7af6d47e7b6d3d6e7db7ce0794c840af8f5c2c064a98879201c91136ad545f03'
  is: 1
  says: the threshold is one
  for:
  - what
- id: signer-eoa
  code: '0xdff5b078777d55d4ec6e4f34c40257277aa257a0'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: owner
  call: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  fn: owner()(address)
  is: '0xb096258fe878c4408e7c61cba161201a23569970'
  says: the owner is 0xb096...9970
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xb096258fe878c4408e7c61cba161201a23569970'
  min: 1
  says: the owner's account has sent transactions, so it is a live key
  for:
  - action
  - justification
- id: set-admin
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 5b6101d6611530565b6101de611c0f565b80546001600160a01b0319
  says: the admin setter runs the owner check, then writes the first word of the relayer struct
  for:
  - action
  - justification
- id: add-validator
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 5b610a66611530565b6002610a70611c0f56
  says: add_validator runs the owner check, then writes the validator array
  for:
  - action
  - justification
- id: remove-validator
  bytecode: '0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182'
  has: 5b610950611530565b610958611c0f56
  says: remove_validator runs the owner check, then edits the validator array
  for:
  - action
  - justification
- id: used
  tx: '0x2f41e8cea877f4f0c5bc91cd17c43c4f693875dfe2ccaded5346f5512ec0840d'
  to: '0x2238f90f51ab021c06cb28bd98f5f1ce04cbdf5c'
  ok: true
  says: a call to the contract succeeded in the 90 days before the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2238f90f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Relayer admin and validator key must be rotated before moving to real code. The contract runs a message
    only if an admin key and enough listed validators sign it with ECDSA. Today one address is both the admin and
    the only validator, with a threshold of one. If it takes real code its signatures stop counting and messages
    fail; an EIP-7702 delegation keeps working. Have the owner replace the admin key and the validator before that
    key''s account moves to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract runs a message only if an admin key and enough listed validators sign it with ECDSA. Today one address is both the admin and the only validator, with a threshold of one. If it takes real code its signatures stop counting and messages fail; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x87fc6dfe7a2b486f9e392469a5eca81bc23bc182#code) recovers each signature with ECDSA and refuses a call unless the admin's signature is among them.
- [A call](https://etherscan.io/tx/0x2f41e8cea877f4f0c5bc91cd17c43c4f693875dfe2ccaded5346f5512ec0840d) to the contract in the 90 days before the block succeeded.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. A batch entry point (selectors 0x45288ee7, 0x838afbc9) calls the contract itself with 0xac30ec57 for each message. That function hashes the message, recovers every signature with the ecrecover precompile (all gas forwarded, EIP-191 prefix), skips a signature that recovers to the zero address, and marks the admin as found when a recovered address equals the first word of the 'euclid.storage.relayer' storage struct. It counts each recovered address that is in the struct's validator array once, reverts with 'Admin signature not found' if the admin did not sign, and with 'Not enough valid signatures' below the threshold stored in the struct's fourth word. At the block, the admin, the only validator and the signer seen in the real call are one address; its code is empty and it has never sent a transaction. The owner (a key that has sent 84 transactions) can replace the admin and add or remove validators; those functions begin with the owner check. Read from decompiled and disassembled bytecode, not verified source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A path for signers with real code: the selectors of ERC-1271 isValidSignature are absent from the implementation, and the recovery has no code-size branch in the lines read.
- Ruled out: Fixed gas: the recovery forwards all gas; a replay of the real call under EIP-8151 alone succeeds, using 3,100 more gas than today (266,157 to 269,257).
- Ruled out: A signature held by another party and checked later (PQ-15): the signatures are checked in the same call that runs the message.
- Ruled out: The replay with the signer's account given real code fails, but that run is not cited: it was not checked whether the called target also checks the key.

### Questions

- Who holds the key 0xdff5...57a0 is not shown on chain; the action cannot name its holder. The owner and the target the message called (0x08e6...63f7) share one owner (0xb096...9970), which suggests one team; not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
