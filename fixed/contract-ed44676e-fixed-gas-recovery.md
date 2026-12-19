---
id: contract-ed44676e-fixed-gas-recovery
format: 2
title: Ticket lottery can never verify its random draw after the gas price change
status: candidate
severity: CRITICAL
justification: Its proof check gives signature recovery a fixed 3,000 gas, and the code has no way to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  code: bytecode
  code_url: https://etherscan.io/address/0xed44676ef37fdbbd7f272542e529e8f99f1fd61f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  has: 6001610bb8f1
  says: a CALL to precompile 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: stopping
  bytecode: '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  has: 53746f7070696e67
  says: the code holds the 'Stopping' text that LedgerFailed emits when the proof fails
  for:
  - what
- id: callback
  selector: '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize proof callback exists
  for:
  - what
- id: noproxy
  code: '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  is: contract
  says: the address holds its own code, not a delegation
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed44676ef37fdbbd7f272542e529e8f99f1fd61f'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: s1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count in 2021
  for:
  - what
- id: s1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: s2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: s2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: s2c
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
- who: r-ed44676e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified lottery: its random-draw proof check gives ecrecover a constant 3,000 gas with no
    way to change it; the live owner (nonce 501) can only takeAll the 0 balance or ask the oracle for a new draw
    (cbc9023c) through the same check: re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH; the oracle has sent
    nothing since January 2022. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node shows the constant 3,000-gas ecrecover call (6001610bb8f1), the __callback proof selector, the Stopping text, no proxy, zero ETH and senders idle since January 2022"
  claims: "a8163cea62e15749ebdc0ce5cfadfa9cfb86eee0f50c18cde9d4d8a5d0f01d1a"
related: []
---

## What happens

This lottery draws its winner from an oracle random number and checks the number's proof with a signature recovery given a fixed 3,000 gas. Recovery will cost more, so proofs fail and no draw can pay out. The oracle's known senders have sent nothing since January 2022, and the contract holds no ETH.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xed44676ef37fdbbd7f272542e529e8f99f1fd61f#code) calls signature recovery with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code. The Oraclize proof callback __callback(bytes32,string,bytes) (selector 0x38bbfa50) runs the ledger proof check. Its signature check calls precompile 1 with a constant 0xbb8 (3,000) gas (bytes 6001610bb8f1 at offset 18,358). When the proof fails it emits LedgerFailed("Stopping") and pays no winner. The contract is not a proxy and has no setter for the gas or the verifier. The owner (an EOA) can withdraw the balance with takeAll (0xde3bcb97), which does not settle a draw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: no DELEGATECALL and no upgrade selector (the tool's read).
- Ruled out: funds at risk today: the balance is 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
