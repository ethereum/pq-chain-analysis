---
id: contract-277f8862-fixed-gas-recovery
format: 2
title: Oracle-fed contract will reject every signed proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas, below the new price, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  code: bytecode
  code_url: https://etherscan.io/address/0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract before EIP-8151 activates; its code cannot be changed to give the check more gas.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  has: 60006001610bb8f1
  says: the code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback-proof
  selector: '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  fn: __callback(bytes32,string,bytes)
  says: the code takes oracle callbacks that carry a proof
  for:
  - what
- id: no-proxy
  storage: '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oraclize-a-then
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: an Oraclize callback sender's count in 2021
  for:
  - what
- id: oraclize-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the same sender has sent nothing since
  for:
  - what
- id: oraclize-b-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the other sender's count in August 2021
  for:
  - what
- id: oraclize-b-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: its count in January 2022
  for:
  - what
- id: oraclize-b-now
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
- who: r-277f8862, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize proof consumer: its own code calls the recovery precompile with a constant
    3,000 gas; no proxy and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update path, whatever
    it holds); the oracle''s known senders have sent nothing since January 2022, which the card says. Re-rated from
    MEDIUM; holds 0 ETH. Stays a candidate (bytecode only, with its questions). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas check finds PUSH2 0x0bb8 CALL to ecrecover in the runtime code; no-proxy and no-upgrade show the code cannot change; callback selector, zero ETH and nonces all match"
  claims: "f34ad0507fad553472e7c2dfd81206e5b7a50b14216c34164dd4b1c0fdddfa81"
related: []
---

## What happens

The contract takes oracle callbacks that carry a proof and checks the proof's signatures with a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so every proof fails. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x277f8862c386c8dfa1eb1e5f935e5d8edee946e7#code) calls the recovery with a constant 3,000 gas; it has no proxy slot and no upgrade function.

## Reviewer notes

### Mechanism

Unverified code (14,423 bytes). At byte 11,952 the runtime code has PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, the pattern of the Oraclize API's safer_ecrecover used to verify random-number proofs. The code carries the selector of __callback(bytes32,string,bytes) (0x38bbfa50), the callback that delivers such a proof. Under EIP-8151 a recovery needs more than 3,000 gas, so the call fails and the proof check rejects every proof.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent; the tool found no DELEGATECALL.
- Ruled out: value at stake: the address holds 0 ETH and no priced tokens at the block, and no call in the 90 days before it.

### Questions

- Which game functions (selectors 0xabaa5f3e, 0xcd5e3c5d) depend on the proof, and does the owner still hold a working kill()? Unverified code; not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
