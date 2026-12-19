---
id: contract-bc4ca4a3-fixed-gas-recovery
format: 2
title: Dice and coin-flip game cannot accept random draws once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The oracle proof check gives signature recovery a fixed 3,000 gas, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  code: bytecode
  code_url: https://etherscan.io/address/0xbc4ca4a374ca6a798eccd3de072aaeb142b55026#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa0cb1378459c42c9765c53038d0d619991d56fd4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  has: 6001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: proof-callback
  selector: '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  fn: __callback(bytes32,string,bytes)
  says: the code has the oracle callback that carries a proof
  for:
  - what
- id: no-proxy
  storage: '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc4ca4a374ca6a798eccd3de072aaeb142b55026'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: oar1-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: an oracle sender's count in 2021
  for:
  - what
- id: oar1-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the same sender has sent nothing since
  for:
  - what
- id: oar2-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the other sender's count in August 2021
  for:
  - what
- id: oar2-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: oar2-c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent nothing since January 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-bc4ca4a3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified dice and coin-flip game: its oracle randomness proof check gives ecrecover a constant
    3,000 gas and its code cannot change; the callback without a proof is gated to the oracle and runs the same
    check, and no owner setting settles a bet or touches the verifier or the gas (decompiled): re-rated from MEDIUM
    to CRITICAL PQ-14. A failed proof refunds the stake; holds 0 ETH; the oracle has sent nothing since January
    2022. The refuter agreed and answered the author''s open points. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has PUSH1 0x01 PUSH2 0x0bb8 CALL (fixed 3,000-gas ecrecover) in the proof callback 0x38bbfa50; no proxy slot or upgradeTo; 0 ETH and sender nonces match"
  claims: "580620afe1ef452622e043aa0c898b7c67c8ae14f8c91c4f45634a4da1e80739"
related: []
---

## What happens

This game settles bets with oracle random numbers whose proof it checks by signature recovery with a fixed 3,000 gas. Under EIP-8151 that check always fails. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xbc4ca4a374ca6a798eccd3de072aaeb142b55026#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code. The oracle callback with proof (selector 0x38bbfa50) checks the sender is the oracle's callback address, then verifies the randomness proof; the proof check calls precompile 0x01 with a constant gas of 3,000 (bytecode offset 18,960: PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a recovery costs 3,200 to 6,100 gas, so the call fails and the proof is rejected. No proxy slot, no DELEGATECALL, no upgrade function. Second reading (refuter, decompiled): the callback without a proof (0x27dc297e) is also gated to the oracle's callback address and runs the same proof-checked body; no owner function settles a bet or touches the verifier or the 3,000 gas; a failed proof refunds the stake. The oracle connector's callback address is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: EIP-1967 slot empty and no upgradeTo selector.
- Ruled out: funds at stake today: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
