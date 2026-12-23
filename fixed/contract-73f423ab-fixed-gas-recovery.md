---
id: contract-73f423ab-fixed-gas-recovery
format: 2
title: Idle Provable random-number contract fails every proof on fixed 3,000 gas
status: candidate
severity: CRITICAL
justification: Its proof check gives ecrecover a fixed 3,000 gas, and the code has no proxy or setter to change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x73f423ab3fc16213055b5df765b297354eeb04ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: nodelegate
  bytecode: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  has: 6001610bb8f1
  says: the gas is a literal in the code
  for:
  - justification
- id: cbproof
  selector: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Provable callback that carries a proof
  for:
  - evidence-1
  - what
- id: noproxy
  storage: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: oar
  storage: '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored address resolver is Provable's mainnet resolver
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73f423ab3fc16213055b5df765b297354eeb04ac'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's count at the block
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the count at block 13,000,000 (2021-08-10)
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
- who: r-73f423ab, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable random-number provider: constant 3,000-gas recovery in its code; no proxy
    and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas, no update path, whatever it holds); the
    oracle''s known senders have sent nothing since January 2022, which the card says. Re-rated from MEDIUM; holds
    0 ETH, no calls in 90 days. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show PUSH1 1 PUSH2 0x0bb8 CALL in the runtime code, the proof callback 0x38bbfa50, an empty EIP-1967 slot, a zero balance and idle Provable senders"
  claims: "351ab0601621ef7cc11dfd49e24ee3f972aeddd319c716ded91a1bf10027e24f"
related: []
---

## What happens

This contract takes random numbers from Provable with a signed proof, checked by a call that gives ecrecover a fixed 3,000 gas. Under EIP-8151 every proof fails. It holds no ETH, nobody called it in the last 90 days, and Provable's known senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x73f423ab3fc16213055b5df765b297354eeb04ac#code) calls address 1 with a constant 3,000 gas, and has the proof-carrying callback.

## Reviewer notes

### Mechanism

Unverified code. It stores Provable's address resolver 0x1d3b...06ed (slot 0), the connector 0x3dbd...fcf6 (slot 1) and the network name eth_mainnet (slot 2), and has __callback(bytes32,string,bytes), the callback that carries a Ledger proof. The runtime code holds PUSH1 1, PUSH2 0x0bb8, CALL: a call to the ecrecover precompile with a literal 3,000 gas, the usingOraclize safer_ecrecover used in the proof check. Under EIP-8151 a recovery costs more than 3,000, so the call runs out of gas and the proof fails. Other functions: generateN, clear, maxRange, insert, randomArr, owner, transferOwnership. No DELEGATECALL, EIP-1967 slots empty: the gas cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no DELEGATECALL in the code and the EIP-1967 implementation slot is empty; the owner 0xb0fd...4077 (a live account) has no function that changes the recovery gas.
- Ruled out: that the fixed-gas call is on the proof path: judged from the bytecode pattern of usingOraclize, not from verified source.

### Questions

- Which function reaches the 3,000-gas call is read from bytecode only; a decompilation or verified source would confirm it is the callback's proof check.
- Which contracts, if any, read random numbers from this contract: none found among known dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
