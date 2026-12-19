---
id: contract-fb30a515-fixed-gas-recovery
format: 2
title: Oraclize dice game can no longer settle bets after a recovery price rise
status: candidate
severity: CRITICAL
justification: Its random-proof check gives the recovery a fixed 3,000 gas, and the code cannot be changed or replaced.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb30a5154b3d1cd024319d3092b3708443aee960#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa0cb1378459c42c9765c53038d0d619991d56fd4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  has: 60006001610bb8f1
  says: a CALL to precompile 0x01 with a constant 3,000 gas and no value
  for:
  - evidence-1
  - justification
  - what
- id: oraclize
  bytecode: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  has: 53656e646572206d757374206265204f7261636c697a65
  says: the callback refuses any sender but Oraclize
  for:
  - what
- id: callback
  bytecode: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  has: 6338bbfa50
  says: the contract has the Oraclize callback that carries a proof
  for:
  - what
  - whose
- id: refund
  bytecode: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  has: 63df320b29
  says: the contract has a refund function for unsettled bets
  for:
  - whose
- id: noproxy
  code: '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  is: contract
  bytes: 20678
  says: the address holds its own 20,678-byte code, not a proxy or a delegation
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfb30a5154b3d1cd024319d3092b3708443aee960'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known Oraclize sender's nonce in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same nonce at the block: it has sent nothing since'
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known sender's nonce in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its nonce in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same nonce at the block: nothing sent since January 2022'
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
- who: r-fb30a515, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize dice game: each bet''s proof check gives ecrecover a constant 3,000 gas in
    its own code; not a proxy, and the live owner''s setters (oracle gas price and limit, token, beneficiary) neither
    change it nor settle a bet without the proof; a stake comes back by refund a day after the bet: re-rated from
    MEDIUM to CRITICAL PQ-14. Holds 0 ETH and no token; the oracle has sent nothing since January 2022. Stays a
    candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds CALL(3000,0x01) in the Oraclize proof check (60006001610bb8f1), no proxy, 0 ETH, oracle nonces unchanged since Jan 2022: all on node"
  claims: "dc96435b271fb5c4e5679320d5250d0341608407d755e068fb08d54238031de2"
related: []
---

## What happens

This betting contract settles each bet in an Oraclize callback carrying a random-number proof. The proof check calls the recovery with a fixed 3,000 gas, so under the new price every proof fails. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xfb30a5154b3d1cd024319d3092b3708443aee960#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

The callback __callback(bytes32,string,bytes) (selector 0x38bbfa50) requires the sender to be the Oraclize callback address, then verifies the Oraclize random-DS proof before paying a winner or emitting the bet result. The proof verification recovers the signer with CALL(3000, 0x01, ...) (bytes 60006001610bb8f1). Under EIP-8151 a recovery costs up to 6,100 gas, so the call runs out of gas and the proof fails for every bet. The contract is not a proxy and has no DELEGATECALL; the owner's setters (gas price, gas limit, token, beneficiary) change neither the gas of that call nor the verifier. refundBet (0xdf320b29) returns a bet's stake a day after it was placed, so stakes can still leave, but no bet settles.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy slots, no DELEGATECALL and no upgrade selector (tool facts); the owner (a live EOA) has only setters for the oracle's gas price and limit, the token and the beneficiary.
- Ruled out: a settlement without the proof: the decompiled callback pays out only after the proof branch; refundBet only refunds the stake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
