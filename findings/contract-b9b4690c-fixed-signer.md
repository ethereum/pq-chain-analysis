---
id: contract-b9b4690c-fixed-signer
format: 2
title: Its required signer is fixed and stops counting if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Every check needs one signer that no function can replace; if it takes real code, checks fail for
  good.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c#code
  proxy_of: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  copies: 7
  family: 087720fa14444f6305370f5a58310d37
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  code: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - evidence-2
- id: clone-target
  bytecode: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  has: d0e369928274e24d4c031f05593801bd2bd69246
  says: the clone delegates to the unverified code at 0xd0e3...9246
  for:
  - evidence-2
- id: setup
  storage: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  slot: 0
  is: '0x0000000000000000000100000000000000000000000000000000000000000001'
  says: slot 0 shows set-up done (low byte 1) and a threshold of one (byte 22)
  for:
  - evidence-2
  - what
- id: replay-tx
  tx: '0x6d4fd668d4848e8809cf89ef8211dcf38f4468fb35f42eb446e6189dfdc2c2b9'
  to: '0x32d5cc3319dcbe0c7d10a741eab421d8ac0a8b8d'
  ok: true
  says: the family's replayed transaction called another address, not this clone
  for:
  - notes
- id: compare
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 73ffffffffffffffffffffffffffffffffffffffff166105fe868460ff16815181106105db576105da61274c565b5b6020026020010151602001516105f0846118f5565b61192590919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff161461065457
  says: the address recovered from each signature must equal the signer named in its entry
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: signatures are checked over an Ethereum signed-message hash
  for:
  - evidence-1
- id: gas
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 602081039080840390855afa
  says: the recovery passes all remaining gas to the precompile
  for:
  - notes
- id: no1271
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so a signer with code is never asked
  for:
  - evidence-1
  - what
- id: required
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 5b6002805490508160ff1610156103c05761036e8360028360ff168154811061033e5761033d61274c565b5b9060005260206000200160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1661173a56
  says: the check loops over the stored required list and needs each one among the signers
  for:
  - justification
  - what
- id: init-write
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 8160029080519060200190610c4e929190611daf565b508160019080519060200190610c65929190611daf56
  says: set-up writes the same list as the required list and the signer list
  for:
  - justification
  - what
- id: init-len
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 6000825111610a7457
  says: set-up refuses an empty signer list
  for:
  - notes
- id: init-max
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 81518360ff161015610abb57
  says: set-up needs a threshold at least the length of the list
  for:
  - notes
- id: threshold-min
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 6002805490508360ff161015610deb57
  says: a new threshold may not be below the required list's length
  for:
  - notes
- id: remove-guard
  bytecode: '0xd0e369928274e24d4c031f05593801bd2bd69246'
  has: 5b600015156112c960028054806020026020016040519081016040528092919081815260200182805480156112be57602002820191906000526020600020905b8160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019060010190808311611274575b5050505050856117cb565b15151461130b57
  says: the signed call that removes a signer refuses one on the required list
  for:
  - justification
  - what
- id: required-list
  call: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  data: '0x092ad746'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000044a1d248c831f8d038f3be099560e4c93bf30f14'
  says: the required-signer list holds one address, 0x44a1...0f14
  for:
  - evidence-2
  - what
- id: signers
  call: '0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c'
  fn: getSigners()(address[])
  is:
  - '0x44a1d248c831f8d038f3be099560e4c93bf30f14'
  says: the signer list holds the same one address
  for:
  - evidence-2
  - what
- id: req-code
  code: '0x44a1d248c831f8d038f3be099560e4c93bf30f14'
  is: empty
  says: the required signer has no code at the block
  for:
  - evidence-3
  - what
- id: req-nonce
  nonce: '0x44a1d248c831f8d038f3be099560e4c93bf30f14'
  is: 29
  says: the required signer has sent 29 transactions
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9b4690c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: cold read (not a false claim): the card does not say what the checks protect or what the team should
    do first; an empty action is allowed, so this does not block'
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A minimal clone of unverified code, read from its bytes: every signature check needs one required
    signer, set once at setup and never replaceable; that signer has no code and has sent transactions, so the path
    is live. Moved to fixed-signer and re-rated from LOW to INFORMATIONAL (PQ-17); a candidate at bytecode level.
    Who holds the key and who relies on the clone stay questions. The refuter agreed after one read; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one required signer fixed at setup (setup, init-write, remove-guard, required-list); ECDSA compare, no ERC-1271 (compare, no1271); signer without code (req-code)"
  claims: "5b293145a0d10a1a1ac927317862b998770447e22eaedbecd9426514cd29eb79"
related: []
---

## What happens

This clone accepts ECDSA signatures only when its one required signer, fixed at set-up, signs too. No function replaces it. At the block it is a plain account that has sent 29 transactions: the path is live. If it moves to real code, every check fails for good; an EIP-7702 delegation keeps working.

## Evidence

- The [code this clone runs](https://etherscan.io/address/0xd0e369928274e24d4c031f05593801bd2bd69246#code) recovers each ECDSA signature, matches it to the named signer and has no ERC-1271 path.
- [This clone](https://etherscan.io/address/0xb9b4690c0b5d93c7256964c8f07a4e5ff7f7ea5c#code) has a threshold of one and lists one signer, required and the only one on its signer list.
- The [required signer](https://etherscan.io/address/0x44a1d248c831f8d038f3be099560e4c93bf30f14) holds no code and has sent 29 transactions at the block.

## Reviewer notes

### Mechanism

The clone (45 bytes) delegates to unverified code at 0xd0e3...9246. The check (selector 0x050dfabe, a view) takes entries (signer, signature, nonce) and data; it requires the count of entries against the threshold (slot 0, byte 22), loops over the required list (slot 2) and needs each required signer among the entries, then for each entry requires the signer on the signer list (slot 1), no duplicate, and that ECDSA recovery of keccak(slot 3, this address, nonce, data) under the signed-message prefix equals the named signer (OpenZeppelin ECDSA, all gas forwarded, revert on a bad signature). 0x23f10e83 runs the same check for a tx.origin on the signer list, matches per-signer nonces (slot 4) and raises them. Set-up (0x843a83fd, initializer, done: slot 0 low byte 1) needs a non-empty list and a threshold of at least its length, and writes that list to both slot 2 and slot 1. Slot 2 is written nowhere else. The signed setters (initialized version 1, caller on the signer list, the check over the new value) are 0x884d1dc8, a threshold not below the required list's length; 0xaecc9313, adds to slot 1; 0xc89690c5, removes from slot 1 but refuses a required signer. At the block the threshold is 1, the required list and the signer list both hold only 0x44a1...0f14, an account with no code and nonce 29: the path is live, and only that key can change the lists.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (check gas).
- Ruled out: the row's issue (a stored key a function can replace): signers added later can be removed by a signed call, but the required one cannot, and the clone cannot be upgraded.
- Ruled out: the family's replayed transaction went to 0x32d5cc3319dcbe0c7d10a741eab421d8ac0a8b8d, not to this address (check replay-tx); it is not cited as evidence here.

### Questions

- Which contract or service relies on this clone's check is not established: the dossier records no call to it in the 90 days to the block, and only logs or traces show who calls it.
- Who holds the required key is not established, so the card names no action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
