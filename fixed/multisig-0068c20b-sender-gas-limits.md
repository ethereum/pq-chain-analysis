---
id: multisig-0068c20b-sender-gas-limits
format: 2
title: Multisig executions sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Its only signed execute found left 200 gas spare, below the 3,300 more; the sending owner can raise
  its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  name: Multisig
  code: bytecode
  code_url: https://etherscan.io/address/0x0068c20b863745219b6f9542e86b1263029a1c2f#code
  copies: 15
  family: b3cc36f4aba958f0b4a9f1fd90aa411b
  upgradeable: 'no'
value:
  usd: 58
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have owner 0xb03f5438...cd5f, and any owner who sends execute, re-estimate its gas limit under EIP-8151
  rules.
evidence_level: onchain
checks:
- id: deleg
  bytecode: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  has: 73d54cb65224410f3ff97a8e72f363f224419f4fb05af4
  says: the code delegates every call to the fixed address 0xd54c...4fb0
  for:
  - evidence-1
  - name
  - upgradeable
  - what
- id: size
  code: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  is: contract
  bytes: 45
  says: a 45-byte forwarder with no storage-held target
  for:
  - upgradeable
- id: name
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 4
  has: contract Multisig {
  says: the delegate's verified source is the contract Multisig
  for:
  - name
- id: exec
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 134
  has: function execute(address target, uint256 value, bytes calldata data, bytes calldata sigs) public payable
    {
  says: execute takes a call and the owners' signatures
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 145
  has: require(_threshold != 0 && sigs.length == _threshold * 65, InvalidSig());
  says: exactly threshold signatures must be given
  for:
  - what
- id: ecr
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  lines:
  - 152
  - 153
  has: ecrecover(hash, uint8(sigs[o + 64]), bytes32(sigs[o:o + 32]), bytes32(sigs[o + 32:o + 64]));
  says: each signature with nonzero v is recovered with a plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  file: src/Multisig.sol
  line: 155
  has: require(signer > SENTINEL && _owners[signer] != address(0) && signer > prev, InvalidSig());
  says: each recovered signer must be an owner, in ascending order
  for:
  - what
- id: gas-all
  bytecode: '0xd54cb65224410f3ff97a8e72f363f224419f4fb0'
  has: 840390855afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: threshold()(uint16)
  is: 2
  says: two owner signatures are needed
  for:
  - what
- id: owners
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: getOwners()(address[])
  is:
  - '0x3400da8a66ce6434212d0024ad056a64307b2b1b'
  - '0x4a290f18c35bbfe97b2557cf765de9387726de39'
  - '0xb03f5438f9a243de5c3b830b7841ec315034cd5f'
  says: the multisig has three owners
  for:
  - action
  - what
- id: tx4
  tx: '0x0a46813b0c7f0690f832065eb9926d392be3767e17b4ebf149c4a6accdbf1147'
  to: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  ok: true
  says: 'execute from 0xb03f...cd5f on 2026-07-26: limit 72,075, least that passes 71,875 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xb9eee4e9c03a17a60d411d57fa6fdac06509e3121fad7da64ce76cdb37eb34d7000000000000000000000000000000000000000000000000000000000000001c6ff7e30c86b7ee8766641c541f9c9ca8c0036053a0c79ebbfb88921136dd4ec406fa41c0513ed14717955d82a9e19dbd16de3d7bb79a2ccd2d590a784166dc1d'
  is: '0x0000000000000000000000004a290f18c35bbfe97b2557cf765de9387726de39'
  at: 25617993
  says: its first signature recovers owner 0x4a29...de39, not the sender
  for:
  - justification
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xb9eee4e9c03a17a60d411d57fa6fdac06509e3121fad7da64ce76cdb37eb34d7000000000000000000000000000000000000000000000000000000000000001c658bbc78ae8688ed68c6548fdb89c042cc320ba6bb8361df1673d75902f53e08793866bca0254ef15bba6d3564d785295bd0cd641ddc35caad6eb00c9f242af0'
  is: '0x000000000000000000000000b03f5438f9a243de5c3b830b7841ec315034cd5f'
  at: 25617993
  says: its second signature recovers the sender 0xb03f...cd5f
  for:
  - justification
  - what
- id: s1-code
  code: '0x4a290f18c35bbfe97b2557cf765de9387726de39'
  is: empty
  says: owner 0x4a29...de39 has no code, so EIP-8151 still recovers it
  for:
  - what
- id: sender-code
  code: '0xb03f5438f9a243de5c3b830b7841ec315034cd5f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender is an EIP-7702 account, which EIP-8151 still recovers
  for:
  - action
  - what
- id: sender-n
  nonce: '0xb03f5438f9a243de5c3b830b7841ec315034cd5f'
  min: 1446
  says: the sending owner is active at the block
  for:
  - action
- id: n-before
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: nonce()(uint32)
  is: 3
  at: 25617993
  says: three executions had run before the execute
  for:
  - evidence-2
  - what
- id: n-after
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: nonce()(uint32)
  is: 4
  at: 25617994
  says: the execute was the fourth
  for:
  - evidence-2
  - what
- id: n-now
  call: '0x0068c20b863745219b6f9542e86b1263029a1c2f'
  fn: nonce()(uint32)
  is: 4
  says: no signed execute has run here since, up to the block
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more for a cold address, 200 for a warm one
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0068c20b, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Multisig forwarder (2-of-3): its one signed execute sent here (0x0a46813b, 2026-07-26, last found;
    counter still 4) had a limit 200 above the least that passes against +3,300 (one cold, one warm recovery), re-bisected
    by the refuter. LOW PQ-18, liveness, candidate. Refuter agreed. The old note''s tight transaction went to copy
    0x00c0e887, added as its own row.'
related: []
---

## What happens

This 2-of-3 multisig runs or queues a call on its owners' signatures, recovered by ecrecover with no fixed gas amount; owners may also approve on chain. Its one signed execute, on 2026-07-26 and the last found, set a limit 200 above the least that passes; its two recoveries cost 3,300 more.

## Evidence

- [execute](https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code), which this address runs through a fixed delegate, recovers each owner signature with a plain ecrecover; no gas amount is set.
- [The one execute sent here](https://etherscan.io/tx/0x0a46813b0c7f0690f832065eb9926d392be3767e17b4ebf149c4a6accdbf1147) set a limit of 72,075, 200 above the least that passes; no execute has run here since.

## Reviewer notes

### Mechanism

The 45-byte code at this address delegates every call to the fixed address 0xd54c...4fb0 (verified Multisig). execute (Multisig.sol 134-174) requires exactly threshold x 65 bytes of signatures (145), recovers each with a plain ecrecover (152-153), whose STATICCALL takes GAS (bytecode 840390855afa), unless v is 0 (an on-chain approval or the caller), and requires ascending owners (155); with a delay set it queues the call (160-167). Threshold 2 of 3 owners, delay 86,400 at the block. The address was created at block 25,617,954 by factory 0x0000...cb07 in a transaction from 0xb03f...cd5f, which ran executions 0-2 there. The only transaction to this address in its logs (blocks 25,617,954-25,790,999, 2,000-block reads; nonce() 4 unchanged to 26,438,999) is 0x0a46813b (block 25,617,994, 2026-07-26): execute from owner 0xb03f...cd5f, an EIP-7702 account, queuing addOwner, with two ECDSA signatures that recover 0x4a29...de39 (no code; cold under EIP-8151: 3,100 more) and the sender itself (warm: 200 more), 3,300 in all. eth_call at block 25,617,993, same sender, calldata, value 0: passes from 71,875; limit 72,075, 200 above the least that passes. 1 of 1 tight.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS (840390855afa); the limit is the sender's.
- Ruled out: other ways to act: an owner can approve on chain (v = 0, line 148-150) and the stored executor 0x0000...973f runs calls with no signature (141); the owner's execute with two signatures is the path its sender used.
- Ruled out: an owner with real code: 0x4a29...de39 has none, and 0xb03f...cd5f holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: use since: nonce() is 4 from block 25,617,994 to 26,438,999 and the logs show nothing after the queued call (its executeQueued never ran); the dossier counts no transaction to this address in the 90 days to the block.
- Ruled out: the failing transaction in the old note, 0x625f6d71 (2026-11-16, limit 72,088), calls the copy 0x00c0e88778e3e3d17acaabc7550dec7ab61f3790, not this address: a row to add for that copy.
- Ruled out: the creation transaction calls the factory 0x000000000e8cb9ed9dc2114d79d9215eacb9cb07, not this address; its limit is that contract's.
- Ruled out: the signed-shortcut notice for owners is the separate card multisig-0068c20b-signed-shortcut-lost.

### Questions

- No eip8151_more_gas replay exists for 0x0a46813b...1147: does it succeed under EIP-8151 with 300,000 more gas? That a higher limit fixes it rests on the code giving the recovery all but 1/64 of the remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
