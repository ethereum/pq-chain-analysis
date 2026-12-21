---
id: contract-bb936398-fixed-gas-recovery
format: 2
title: Oracle betting game can never settle a bet once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its proof check gives signature recovery a fixed 3,000 gas, too little after EIP-8151, and the code
  cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb936398c3c06f93a229f807a96236d0763889d4'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb936398c3c06f93a229f807a96236d0763889d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x178370ac3ac81c563bd4f7c0e688ab26348b173e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbb936398c3c06f93a229f807a96236d0763889d4'
  has: 60208160808360006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xbb936398c3c06f93a229f807a96236d0763889d4'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - what
- id: no-proxy
  storage: '0xbb936398c3c06f93a229f807a96236d0763889d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0xbb936398c3c06f93a229f807a96236d0763889d4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb936398c3c06f93a229f807a96236d0763889d4'
  is: 0
  says: the game holds no ETH
  for:
  - what
- id: or1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first callback sender's count in 2021
  for:
  - what
- id: or1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first callback sender has sent nothing since
  for:
  - what
- id: or2-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was active in August 2021
  for:
  - what
- id: or2-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the second sender's count in January 2022
  for:
  - what
- id: or2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second sender has sent nothing since January 2022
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
- who: r-bb936398, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize betting game: the proof check gives ecrecover a constant 3,000 gas, no proxy
    or upgrade, and no owner setter routes bets around the oracle (refuter checked): re-rated from MEDIUM to CRITICAL
    PQ-14. Holds 0 ETH; the oracle has sent nothing since January 2022. Stays a candidate (bytecode only, with its
    question on refunds). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode has CALL(3000, 0x01) (60208160808360006001610bb8f1) on the Oraclize proof path; the EIP-1967 slot is empty and there is no upgrade function. The oracle senders' nonces are frozen."
  claims: "1d46640a5d46f604ce5251491cb8e1283503b407e0b57b28d995334b35ae194a"
related: []
---

## What happens

This betting game checks the Oraclize oracle's randomness proof with a signature recovery given a fixed 3,000 gas. After EIP-8151 every proof fails, so no bet settles. The oracle's known senders have sent nothing since January 2022; the game holds no ETH.

## Evidence

- The [deployed code](https://etherscan.io/address/0xbb936398c3c06f93a229f807a96236d0763889d4#code) calls the recovery precompile with a constant 3,000 gas, and has no proxy or upgrade function.

## Reviewer notes

### Mechanism

The callback __callback(bytes32,string,bytes) (selector 0x38bbfa50) is the Oraclize proof-carrying callback. The proof check builds the ecrecover input in memory and runs CALL(3000, 0x01, 0, ptr, 0x80, ptr, 0x20) (bytecode: PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL), the Oraclize safer_ecrecover shape. Under EIP-8151 a successful recovery needs more than 3,000 gas, so the call fails, the proof is rejected and the bet stays unresolved. The address is not a proxy (EIP-1967 slot empty) and has no upgrade function; owner() is an EOA 0x1783...173e (nonce 17) whose visible setters are setMaxBet, setMinBet and setHouseCommissionPercentage, none of which changes the gas or settles without the oracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty
- Ruled out: an upgrade function: upgradeTo(address) is absent
- Ruled out: an owner path that settles bets without the oracle: none among the selectors (setMaxBet, setMinBet, setHouseCommissionPercentage, withdraw, deposit, transferOwnership); not decompiled, so see questions

### Questions

- Does any function refund a pending bet without the oracle's proof, and what does withdraw(uint256) pay out? Only the bytecode is available; it was not decompiled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
