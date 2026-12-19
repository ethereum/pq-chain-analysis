---
id: contract-2030b04a-signed-shortcut-lost
format: 2
title: LiquiShield-V2 LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  code: bytecode
  code_url: https://etherscan.io/address/0x2030b04a41f51ac165c8e12ee489f496ce869e5a#code
  copies: 3
  family: debb33eb7bcca234eeda2b07b1a5a8db
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: name()(string)
  is: LiquiShield
  says: the token is named LiquiShield
  for:
  - what
- id: permit-fn
  selector: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-call
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: any address can call approve itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-match
  bytecode: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  has: 855afa1580156116cf573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117055750886001600160a01b0316816001600160a01b0316145b
  says: after the ecrecover call, the code requires the recovered address to be nonzero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply-now
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: totalSupply()(uint256)
  is: 316227766016837933
  says: the LP supply at the pinned block
  for:
  - what
- id: supply-old
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: totalSupply()(uint256)
  is: 316227766016837933
  at: 18000000
  says: the same LP supply at block 18,000,000, after the last reserve update
  for:
  - what
- id: reserves-now
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 99012841965602938702
  - 1010000000000000
  - 1692008099
  says: the reserves and their last update time (14 August 2023) at the pinned block
  for:
  - what
- id: reserves-old
  call: '0x2030b04a41f51ac165c8e12ee489f496ce869e5a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 99012841965602938702
  - 1010000000000000
  - 1692008099
  at: 18000000
  says: the same reserves and update time at block 18,000,000 (26 August 2023)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2030b04a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiquiShield-V2 LP holders whose accounts take real code lose permit. The LiquiShield-V2 LP token
    lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes
    real code loses permit; an EIP-7702 delegation keeps working. The pair is idle: its supply and reserves have
    not changed since August 2023. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None.
    Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode check shows permit requires nonzero ecrecover result equal to owner; no isValidSignature selector; approve call works directly."
  claims: "888506eb71206ac8867ee480a0664bf6f070c3f9524a6012844331c0d322ed0a"
related: []
---

## What happens

The LiquiShield-V2 LP token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pair is idle: its supply and reserves have not changed since August 2023.

## Evidence

- [permit](https://etherscan.io/address/0x2030b04a41f51ac165c8e12ee489f496ce869e5a#code) in the deployed code recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2030b04a41f51ac165c8e12ee489f496ce869e5a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Deployed code is unverified; read from bytecode. It is a Uniswap V2-style pair (swap, mint, burn, permit, initialize selectors). permit (selector d505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL, no fixed amount), and reverts unless the recovered address is nonzero and equals the owner argument; no code-size test and no isValidSignature selector. approve (095ea7b3) sets the caller's allowance. Under EIP-8151 a holder whose account has real code gets no recovered address, so permit fails for it; approve stays open. The scan finds one recovery in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a second signed function: the scan counts one ecrecover call in the code.
- Ruled out: an ERC-1271 or code-size branch: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas.
- Ruled out: two more addresses run the same code (the study's family); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
