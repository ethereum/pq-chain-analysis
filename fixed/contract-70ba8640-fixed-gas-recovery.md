---
id: contract-70ba8640-fixed-gas-recovery
format: 2
title: Oraclize random-number contract rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every proof fails at the new recovery price, and the code has no owner, upgrade or setting to change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  code: bytecode
  code_url: https://etherscan.io/address/0x70ba86401368e64108368671fa3b7ff73db6128d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract and request randomness from a replacement that gives the recovery all remaining gas.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  has: 60808360006001610bb8f1
  says: the call to precompile 0x01 gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proof-branch
  bytecode: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  has: 5b600160a060020a0316331461029b57600080fd5b6102a6838383610686565b60ff16156102b357610406565b
  says: the callback requires the oracle's callback sender, runs the proof check and skips delivery when it returns
    non-zero
  for:
  - evidence-2
  - justification
  - what
- id: dispatch
  bytecode: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  has: 8063a2e620451461023c575b600080fd
  says: 'after the last of three selectors the dispatcher reverts: no other function exists'
  for:
  - action
  - justification
- id: callback
  selector: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  fn: __callback(bytes32,string,bytes)
  says: the oracle's callback with a proof is present
  for:
  - evidence-2
  - what
- id: oraclize-text
  bytecode: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  has: 4f7261636c697a65207175657279207761732073656e742c207374616e64696e
  says: the code logs 'Oraclize query was sent, standin...' when it sends a query
  for:
  - what
- id: network
  storage: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the oracle network was set to eth_mainnet here
  for:
  - what
- id: no-proxy
  storage: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: cb1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender 1 count at block 12,000,000
  for:
  - what
- id: cb1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: oracle sender 1 has sent nothing since
  for:
  - what
- id: cb2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: oracle sender 2 count in August 2021
  for:
  - what
- id: cb2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: oracle sender 2 count in January 2022
  for:
  - what
- id: cb2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: oracle sender 2 has sent nothing since January 2022
  for:
  - what
- id: no-owner
  call: '0x70ba86401368e64108368671fa3b7ff73db6128d'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() to call
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-70ba8640, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number contract whose proof check gives ecrecover a fixed 3,000 gas
    and ignores the call''s success; under EIP-8151 every proof fails and no random number is delivered. No owner,
    setter or upgrade path: PQ-14, CRITICAL from MEDIUM by the fixed-gas rule. Reader check: its one callback (tx
    0x7e7977df at block 7,905,101, XATU) did deliver a number, so the proof path worked before the change. Idle:
    one oracle sender was removed from the connector in 2021, but the connector''s admin is live. Refuter agrees.
    Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proof check gives ecrecover a fixed 3,000 gas and ignores success; no owner, setter or upgrade path; bytecode checks pass at the block"
  claims: "18628e5765a91e880f6307e0a788612bcaf8911e0afeb03ca4569ff50513d2fc"
related: []
---

## What happens

This contract asks the Oraclize oracle for random numbers and keeps an answer only if its signed proof checks out. Each signature recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no number is delivered. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x70ba86401368e64108368671fa3b7ff73db6128d#code) calls the recovery precompile with a constant 3,000 gas.
- In the [deployed code](https://etherscan.io/address/0x70ba86401368e64108368671fa3b7ff73db6128d#code) the callback logs a random number only when the proof check returns zero.

## Reviewer notes

### Mechanism

Unverified code; three functions (dispatcher at 0x32: __callback(bytes32,string), __callback(bytes32,string,bytes), update()). update() sends an Oraclize random-datasource query (string 'Oraclize query was sent, standing by...'). The 3-argument callback (0x027f) requires msg.sender to equal the oracle's callback address (0x0287-0x029a), runs the proof check (0x0686) and, if it returns non-zero, returns without logging (0x02a6-0x02b2); else it logs the result and a number reduced mod 2^56. The proof check reaches a recovery routine (0x2539) that calls precompile 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL at 0x2562) and reads the output buffer without checking the success flag; under EIP-8151 a recovery costs 3,200 or 6,100 gas, so the call fails, the buffer still holds the hash, the signer never matches and the proof fails. Storage at the block: slot 0 the Oraclize connector, slot 1 the address resolver 0x1d3b...06ed, slot 2 'eth_mainnet', so the oracle setup ran here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade or owner path: the EIP-1967 slot is empty, upgradeTo is absent, and the dispatcher knows only the two callbacks and update(); owner() reverts.
- Ruled out: a handled failure: the success flag of the precompile call is dropped and the failed proof skips delivery rather than retrying with more gas.
- Ruled out: the oracle side: its address resolver could point to a new connector, but that does not change the gas in this code.
- Ruled out: that the path is already closed: the oracle's known senders are silent since January 2022, but a sender nobody can list may exist, so the card keeps the finding and states the dormancy.
- Ruled out: call graph: the recovery routine at 0x2539 is entered from 0x1cb0 and 0x1cf3 (v=27 and v=28) inside a routine with three callers, consistent with the proof check; this was read from the disassembly, not executed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
