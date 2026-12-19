---
id: contract-a9207c4a-fixed-gas-recovery
format: 2
title: Contract can no longer verify oracle random-number proofs after EIP-8151
status: candidate
severity: LOW
justification: Every oracle proof fails at activation; the owner, presumed live, can add logic to replace the draw.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  code: bytecode
  code_url: https://etherscan.io/address/0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract, or install logic with another randomness source through its module setter, before
  EIP-8151 activates.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  has: 60808360006001610bb8f1
  says: the code calls the ecrecover precompile (address 1) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - evidence-1
  - what
- id: proof-l
  bytecode: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  has: 7f4c00000000000000000000000000000000000000000000000000000000000000
  says: the code compares a byte with 'L', the first byte of an Oraclize random-number proof
  for:
  - evidence-1
  - what
- id: proof-p
  bytecode: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  has: 7f5000000000000000000000000000000000000000000000000000000000000000
  says: the code compares a byte with 'P', the second byte of an Oraclize random-number proof
  for:
  - evidence-1
  - what
- id: fallback
  bytecode: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  has: 5b6002543660008037600080366000845af4
  says: for a selector it lacks, the code delegatecalls the address in storage slot 2
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: setter
  bytecode: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  has: 60028054600160a060020a03848116600160a060020a0319831617909255167f3684250ce1e33b790ed973c23080f312db0adb21a6d98c61a5c9ff99e4babc17
  says: the owner-only function 0x51eff8bd writes a new address into storage slot 2 and logs it
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: module-unset
  storage: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  slot: '0x2'
  is: 0
  says: no module is set at the block
  for:
  - evidence-2
- id: no-proxy
  storage: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner
  call: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  fn: owner()(address)
  is: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: owner-live
  nonce: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  min: 1
  says: the owner account has sent transactions; nothing shows it unable to act
  for:
  - justification
- id: rings
  call: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  fn: ringCounter()(uint256)
  is: 0
  says: 'the game counter is zero: no game was ever started'
  for:
  - what
- id: volume
  call: '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  fn: totalVolume()(uint256)
  is: 0
  says: nothing was ever bet
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: ocl-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count in March 2021
  for:
  - what
- id: ocl-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: it has sent nothing since'
  for:
  - what
- id: ocl-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other Oraclize callback sender's count in August 2021
  for:
  - what
- id: ocl-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: ocl-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: it has sent nothing since January 2022'
  for:
  - what
- id: owner-dormant-8m
  nonce: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  is: 66
  at: 8000000
  says: the owner had already sent its 66 transactions by block 8,000,000
  for:
  - evidence-2
- id: owner-dormant-now
  nonce: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  is: 66
  says: the owner has sent nothing since
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-a9207c4a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the owner is not ''an account still in use''; its nonce has been 66 since block 8,000,000
    (mid-2019). The card should say the owner has sent nothing since 2019 and is only presumed able to act (the
    card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Oraclize game whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151
    every proof fails. PQ-14, LOW from MEDIUM: the owner-only setter 0x51eff8bd writes the module that the fallback
    delegatecalls for any selector the code lacks, so the owner can install a draw from another randomness source
    with its own callback, sharing the game''s storage; the broken __callback itself cannot change. Reader correction
    from the refuter''s objection: the owner has sent nothing since 2019 (nonce 66 at blocks 8,000,000 and the pin),
    so the card now calls it presumed able to act, not in use. Dormant: counters and balance are zero. Candidate
    at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x01 gets a fixed 3,000 gas in the proof check; owner-only 0x51eff8bd sets the module the fallback delegatecalls, the update path the card names"
  claims: "09bd0a604e7a6aaa614bab77a97d250dd78432fbbaa0638c5ce45515506b7bae"
related: []
---

## What happens

The contract checks Oraclize random-number proofs and gives their signature check a fixed 3,000 gas. Under EIP-8151 that check costs more, so every proof fails. At the block no game was ever started, it holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b#code) calls the signature check with a constant 3,000 gas, inside the oracle's proof check.
- The owner, silent since 2019 but presumed able to act, can set a module that the [code](https://etherscan.io/address/0xa9207c4a98d6b5133419d59f0fbe4d3eb512e05b#code) runs for any function it lacks.

## Reviewer notes

### Mechanism

Unverified code. At 0x56a8 the code runs PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, 128 bytes in and 32 out; this is Oraclize's safer_ecrecover inside the randomDS proof verification (the proof must start with 'L', 'P', 1; both constants are in the code). The decompiled __callback(bytes32,string,bytes) (selector 0x38bbfa50) checks msg.sender against the OAR's cbAddress, then the proof prefix and the sha256 of the result, then the signatures. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the recovered address never matches the session or app key, and every proof is rejected. The fallback (0x2bb) delegatecalls slot 2 for unknown selectors; selector 0x51eff8bd, owner-only (slot 0 == CALLER), stores a contract address in slot 2 and emits topic 0x3684250c. Slot 2 is empty at the block. The owner can thus add logic that runs with this contract's storage and balance, but cannot change the dispatched callback itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the core functions are dispatched in this code; only unknown selectors reach the module slot.
- Ruled out: a gas amount that grows: the operand is a PUSH2 0x0bb8 right before CALL, not the remaining gas.
- Ruled out: copies or proxies running this code: the dossier lists none.
- Ruled out: a second recovery site with enough gas: the code has one call shaped like a recovery (one 0x0bb8 push in the whole code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
