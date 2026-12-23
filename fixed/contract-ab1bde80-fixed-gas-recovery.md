---
id: contract-ab1bde80-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; nothing leaves after EIP-8151
status: candidate
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  code: decompiled
  code_url: code/0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d.sol
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
  name: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: null
evidence_level: executed
checks:
- id: gas
  bytecode: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: nodelegate
  code: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: o1
  storage: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  slot: '0x000000000000000000000000c9afd1ec407ee361e7e8868eaac1c9dcd5adf5b3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xa168e54d… is a stored key
  for:
  - what
- id: o2
  storage: '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  slot: '0x000000000000000000000000d6e4500be2add0436897c19c14f3a448ee2c667d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xecca2883… is a stored key
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: today
  ok: true
  says: the transfer passes under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: eip8151
  ok: false
  says: the same transfer fails under EIP-8151 with no signer migrated
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-fd1e02b4-fixed-gas-recovery
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and its 0 ETH can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0xab1bde807ce47f71918ddab7a8156bcaf6ab2bba#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

The same code family as 0xfd1e02b42694e845fbf28741e5ce9881507d9551 (the same code), whose reviewed card (contract-fd1e02b4-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Given to the script for this address and asked through the card's checks that name them: its two keys, the address arguments of its creating transaction 0x8eba0ef39c7bbaf8419fb28058beac6281a2552dc01e3991f870144f8cb70400.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out here: action, because it names what the card's address holds, which this copy holds differently.
- Left out with those parts: check c1.
- Left out with those parts: check c2.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (contract-fd1e02b4-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
