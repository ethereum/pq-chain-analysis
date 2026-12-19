---
id: contract-4064156a-fixed-gas-recovery
format: 2
title: Random-number contract's oracle proof check fails for all once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: A fixed 3,000 gas recovery fails under the new price for everyone, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  code: bytecode
  code_url: https://etherscan.io/address/0x4064156ace92a95723f1d6d50b875023e133c5b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  has: 6001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cb-proof
  selector: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  fn: __callback(bytes32,string,bytes)
  says: the code has the oracle callback that carries a proof
  for:
  - what
- id: rand
  selector: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  fn: getRandomNumber()
  says: the code has a random-number getter
  for:
  - what
- id: no-proxy
  storage: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x4064156ace92a95723f1d6d50b875023e133c5b3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: orc1-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender 1 nonce in 2021
  for:
  - what
- id: orc1-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: oracle sender 1 sent nothing since
  for:
  - what
- id: orc2-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: oracle sender 2 nonce in August 2021
  for:
  - what
- id: orc2-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: oracle sender 2 nonce in January 2022
  for:
  - what
- id: orc2-c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: oracle sender 2 sent nothing since January 2022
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
- who: r-4064156a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number contract: constant 3,000-gas recovery in its code; no proxy
    and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update path, whatever it holds); the
    oracle''s known senders have sent nothing since January 2022, which the card says. Re-rated from MEDIUM; holds
    0 ETH, as does its main contract. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas finds 6001610bb8f1 (3,000 gas to precompile 0x01) in the code; no-proxy and no-upgrade show it cannot change; the callback and getter selectors and the nonces match"
  claims: "6ba219babd9c21295e35d794db739903319fa94196407182f6a4510539934fd3"
related: []
---

## What happens

This contract takes random numbers from the Oraclize oracle through a callback that carries a proof. Its signature recovery gets a fixed 3,000 gas, below the new price, so it fails for every signature. The oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x4064156ace92a95723f1d6d50b875023e133c5b3#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code. At the recovery site the bytecode reads PUSH1 0x01 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, the shape of the Oraclize library's safer_ecrecover, whose success flag makes the proof check fail when the call fails. Under EIP-8151 a recovery costs more than 3,000, so the call fails for every signature. The dispatcher has __callback(bytes32,string,bytes), getRandomNumber(), owner(), kill() and withdraw(), and no upgrade function or proxy slot. Holds 0 ETH; owner 0x63a2...29b1 is an EOA with nonce 67; mainContractAddress() is 0x9df6...96f5, a contract holding 0 ETH. No calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent; kill() can only destroy, not fix
- Ruled out: handled failure: the call's success flag is kept and the recovered address read from the buffer, so a failed call makes the check fail rather than pass

### Questions

- The bytecode was not traced from __callback(bytes32,string,bytes) to the 3,000-gas call; a reviewer should confirm the call sits on the callback's proof check path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
