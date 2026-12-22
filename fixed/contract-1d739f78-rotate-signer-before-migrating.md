---
id: contract-1d739f78-rotate-signer-before-migrating
format: 2
title: Signed mint validator must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop only if the validator moves to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d739f78446ce0efda2aaa253c5b90c93d94d66c#code
  proxy_of: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  copies: 2
  family: 26bb8a5298cb9590e5b2da8c0faabd98
  upgradeable: 'yes'
  admin: '0xf5905be2b83ebae06214a7d73faad7a83dc6f3ad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new validator on each round with the round setter before the validator key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries the ECDSA recovery library's upper bound on s, so signatures are recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 5b806001600160a01b031661353f836131be8680519060200120613d3d565b6001600160a01b031614610f0957
  says: the signed-message check recovers an address from the hash and signature and requires it to equal the validator
    passed in
  for:
  - evidence-1
  - justification
  - what
- id: pass
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 8152610266602052206003015484906001600160a01b03166134dd56
  says: the signed mint passes the signed-message check the address stored at word 3 of the round's record
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 5b6121b0612992565b6000
  says: the round setter begins with the owner check
  for:
  - action
  - justification
  - what
- id: setsel
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 63d29c5f67
  says: the round setter's selector is in the code
  for:
  - action
- id: setval
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 6003810180546001600160a01b0319166001600160a01b0385161790556004810182905560405187
  says: the round setter writes the validator address into word 3 of the round's record
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownchk
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 5b3361299b611b9b565b6001600160a01b0316146111355760405162461bcd60e51b81526020
  says: the owner check compares the caller with the stored owner and reverts otherwise
  for:
  - action
  - what
- id: owner
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x15f'
  is: '0x000000000000000000000000f5905be2b83ebae06214a7d73faad7a83dc6f3ad'
  says: the stored owner is 0xf5905be2b83eBAE06214a7D73faAD7A83dc6f3ad
  for:
  - action
  - what
- id: ownercall
  call: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  fn: owner()(address)
  is: '0xf5905be2b83ebae06214a7d73faad7a83dc6f3ad'
  says: owner() returns the same address
  for:
  - notes
- id: ownereoa
  code: '0xf5905be2b83ebae06214a7d73faad7a83dc6f3ad'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: val1
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x3a5fbb055ddba273c95a26ea8ae06902db54ef88d9c8675dc6bc0de9ad0d8b86'
  is: '0x0000000000000000000000001fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  says: round 1's validator is 0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016
  for:
  - what
- id: val2
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x5bde3d49b1855bab3818a90896a06661c9e735a3dfe74b9c78ef091aaa99e2cc'
  is: '0x0000000000000000000000001fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  says: round 2's validator is the same address
  for:
  - notes
- id: val3
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0xd823f1b1b61ee707c72b9cde7880814a9bc659fa8dc9a65d164d3b0af2e56f0e'
  is: '0x0000000000000000000000001fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  says: round 3's validator is the same address
  for:
  - notes
- id: count
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x25d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the contract has three rounds
  for:
  - notes
- id: vcode
  code: '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  is: empty
  says: the validator is an account without code
  for:
  - what
- id: vnonce
  nonce: '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  is: 0
  says: the validator has never sent a transaction
  for:
  - what
- id: sets
  logs: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  topic: '0x2810e2b236cedd9097bc4a536e8f417c8803c74cff78dfd0b2fd96a290f5d92b'
  from: 17124000
  to: 17124910
  count: 4
  says: the round setter emitted four round-set events in this range
  for:
  - notes
- id: reset
  logs: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  topic: '0x2810e2b236cedd9097bc4a536e8f417c8803c74cff78dfd0b2fd96a290f5d92b'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: 17124000
  to: 17124910
  count: 2
  says: round 1 was set twice in this range, so the setter rewrites an existing round
  for:
  - evidence-2
  - what
- id: settx
  tx: '0x55c7b665562557ffdcde9e97c3a472c59180d16cb3e848544e0a927523d9d04d'
  to: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  ok: true
  says: a call with the round setter's selector reached the contract and succeeded
  for:
  - evidence-2
- id: paused
  call: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: window
  bytecode: '0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0'
  has: 5b60008381526102666020526040902080546001600160401b03164210801590612649575080546001600160401b031615155b801561269357508054600160401b90046001600160401b0316158061269357508054612687906001600160401b03600160401b820481169116615a67565b6001600160401b031642105b6126d75760405162461bcd60e51b8152602060048201526015602482015274
  says: a round is open from its start for its length; otherwise the mint reverts
  for:
  - what
- id: r1s0
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x3a5fbb055ddba273c95a26ea8ae06902db54ef88d9c8675dc6bc0de9ad0d8b83'
  is: '0x000000000000000000000000000000000000000000000258000000006448142f'
  says: round 1 starts at timestamp 1682445359 and lasts 600 seconds
  for:
  - what
- id: r2s0
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0x5bde3d49b1855bab3818a90896a06661c9e735a3dfe74b9c78ef091aaa99e2c9'
  is: '0x0000000000000000000000000000000000000000000002580000000064481687'
  says: round 2 starts at timestamp 1682445959 and lasts 600 seconds
  for:
  - what
- id: r3s0
  storage: '0x1d739f78446ce0efda2aaa253c5b90c93d94d66c'
  slot: '0xd823f1b1b61ee707c72b9cde7880814a9bc659fa8dc9a65d164d3b0af2e56f0b'
  is: '0x00000000000000000000000000000000000000000000025800000000644818df'
  says: round 3 starts at timestamp 1682446559 and lasts 600 seconds
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: block 26,438,999 is later than the end of every round
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1d739f78, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed mint validator must be replaced before its account takes real code. A signed mint needs a
    signature that recovers, by ECDSA, to the validator stored for its round. If that validator''s account moves
    to real code, its signatures stop working; an EIP-7702 delegation keeps working. All three rounds have ended;
    the owner can open one again with the round setter. Set a new validator on each round with the round setter
    before the validator key''s account moves to real INFORMATIONAL PQ-17 (candidate), kept from the old entry.
    Refuter agree.'
related: []
---

## What happens

A signed mint needs a signature that recovers, by ECDSA, to the validator stored for its round. If that validator's account moves to real code, its signatures stop working; an EIP-7702 delegation keeps working. All three rounds have ended; the owner can open one again with the round setter.

## Evidence

- The [implementation's code](https://etherscan.io/address/0xe1162d7c66f97ebc6a3be644b30dbd65760b07f0#code) compares the signer recovered from a signed mint with the validator stored for the round.
- [This transaction](https://etherscan.io/tx/0x55c7b665562557ffdcde9e97c3a472c59180d16cb3e848544e0a927523d9d04d) set round 1 again; the round setter writes the validator.

## Reviewer notes

### Mechanism

The implementation's bytecode is unverified; read from the bytecode. A signed mint hashes the caller, its arguments, the chain id and this contract, then loads the address in word 3 of rounds[id] (mapping at slot 0x266) and requires ecrecover of that hash to equal it. Rounds 1 to 3 all name 0x1fbeb26... as validator: an account with no code that has never sent a transaction. The only writer of that word found is the owner-only round setter (selector d29c5f67); its event shows round 1 was set twice in blocks 17,124,731 to 17,124,892. The owner is an account without code; the proxy is upgradeable by that owner. Each round's first word holds its start (low 64 bits) and length (next 64 bits); a mint needs start <= now < start + length. At the block, rounds 1 to 3 each started in 2023 with a 600-second length, so no round is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a validator with real code: none seen in the bytecode; the signed-message check uses ecrecover alone.
- Ruled out: The decompiler's reading, not checked here, says a round with no validator takes unsigned mints; the owner could set that with the setter.
- Ruled out: The signed path is closed for now, not for good: the owner-only round setter can start a new window or rewrite a round.

### Questions

- Who holds the validator key 0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016? Nothing read shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
