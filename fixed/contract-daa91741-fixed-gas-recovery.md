---
id: contract-daa91741-fixed-gas-recovery
format: 2
title: Investment game's oracle draw stops working once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its oracle proof check gives signature recovery a fixed 3,000 gas, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  code: bytecode
  code_url: https://etherscan.io/address/0xdaa91741742de94f352f4294e43e30799ee6e4d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e3d1e0029d5ad23659257b7cc4399e8289479fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  has: 6001610bb8f1
  says: the call to the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize proof callback
  for:
  - what
- id: lucky
  call: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  fn: luckyNumber()(uint256)
  is: 888
  says: the game's lucky number the draw is compared with
  for:
  - what
- id: no-proxy
  storage: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdaa91741742de94f352f4294e43e30799ee6e4d5'
  is: 0
  says: the game holds no ETH
  for:
  - what
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: one oracle callback sender's count in 2021
  for:
  - what
- id: oraclize-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: that sender has sent nothing since
  for:
  - what
- id: oraclize-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the other sender's count in August 2021
  for:
  - what
- id: oraclize-b-14m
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
- who: r-daa91741, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified 2019 investment game: its oracle draw''s proof check gives ecrecover a constant 3,000
    gas; both callbacks accept only the oracle and run the same check; the live owner can only sweep the 0 balance,
    change payout settings or hand over ownership, and nothing changes the gas, the verifier or the oracle: re-rated
    from MEDIUM to CRITICAL PQ-14. Holds 0 ETH; the oracle has sent nothing since January 2022. Stays a candidate
    (bytecode only, with its questions). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has PUSH1 0x01 PUSH2 0x0bb8 CALL (fixed 3,000-gas ecrecover in the Oraclize proof check), no proxy slot and no upgradeTo; all node checks match"
  claims: "29b607e60391ecec5899fb42f9b43bf63454615b56996eaadf7cc1365ab2cc35"
related: []
---

## What happens

This investment game draws its lucky number through an Oraclize callback whose proof check recovers a signature with a fixed 3,000 gas. Under EIP-8151 that recovery fails, so no draw passes. It holds no ETH; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xdaa91741742de94f352f4294e43e30799ee6e4d5#code) calls the recovery precompile with a constant 3,000 gas (PUSH1 0x01 PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

The contract is not verified; read from its bytecode and a decompilation. The Oraclize callbacks __callback(bytes32,string) and __callback(bytes32,string,bytes) check that the sender is the oracle's callback address, verify the random-number proof, and emit GenerateRandomNumber with the result modulo a stored range, comparing it with luckyNumber (888 at the block). The proof check's ecrecover is a CALL to 0x01 with a constant 0x0bb8 (3,000) gas (bytes 6001610bb8f1). Under EIP-8151 a recovery needs at least 3,200 gas, so the call fails and the proof check rejects every proof. No proxy slot and no upgrade function; the owner (an EOA with nonce 9) can only change ratios and settings, transfer ownership and withdraw the balance, none of which replaces the verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and upgradeTo is absent.
- Ruled out: an owner setting that settles the draw without the proof: the owner-only functions set ratios and a setting, transfer ownership, or withdraw the balance; none sets the draw result (read from the decompilation).
- Ruled out: funds at stake: the address holds 0 ETH at the block; isForbid is false and the round is 1, with 11 investors recorded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
