---
id: contract-8aefd151-fixed-gas-recovery
format: 2
title: Oracle-fed contract's signature check runs out of gas once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8aefd151b1f898d9971fea71bfe150e8e721b97d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x248809394f86f5fa0d4192eeb6b7677613596581'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop relying on this contract's oracle callbacks before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  has: 60006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes oracle callbacks with a proof
  for:
  - what
- id: no-proxy
  storage: '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aefd151b1f898d9971fea71bfe150e8e721b97d'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known oracle sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known oracle sender's count in August 2021
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oraclize-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- who: r-8aefd151, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize proof consumer: constant 3,000-gas recovery in its code; no proxy and no
    upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update path, whatever it holds); the oracle''s
    known senders have sent nothing since January 2022, which the card says. Re-rated from MEDIUM; holds 0 ETH.
    Stays a candidate (bytecode only, with its question). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node shows the constant 3,000-gas CALL to 0x01, the Oraclize __callback selector, an empty proxy slot, no upgradeTo, 0 ETH and oracle nonces unchanged since 2022."
  claims: "eaea41917abf9198da4e49c4053ae7f261a05a7073b8e4c85080637ff5ff99ab"
related: []
---

## What happens

This contract takes oracle callbacks and recovers a signature with a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so that check fails for every signature. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x8aefd151b1f898d9971fea71bfe150e8e721b97d#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code. The runtime code holds the Oraclize callback selectors __callback(bytes32,string) and __callback(bytes32,string,bytes) and a CALL to precompile 0x01 with a constant 3,000 gas (PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL), the pattern of usingOraclize's proof signature check. Under EIP-8151 a recovery needs more than 3,000 gas, so the call fails and the proof check cannot pass. No proxy slot and no upgrade function, so the gas amount cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and no upgradeTo selector is in the code.
- Ruled out: an owner setting as a fix: owner() is an account with no code and nonce 47, but no setting changes a gas constant in code.

### Questions

- The code is unverified: which functions reach the 3,000-gas recovery, and whether any value or bet depends on it, is not shown here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
