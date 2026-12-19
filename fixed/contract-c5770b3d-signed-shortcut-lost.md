---
id: contract-c5770b3d-signed-shortcut-lost
format: 2
title: PocketSwap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  code: bytecode
  code_url: https://etherscan.io/address/0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae#code
  copies: 11
  family: 6482ba5eb69e58e39e70b476b69ed6a9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap-fn
  selector: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  fn: swap(uint256,uint256,address,bytes)
  says: the code has a pair's swap function, so it is a liquidity pair
  for:
  - what
- id: no-1271
  bytecode: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  has: 6001600160a01b038116158015906116985750886001600160a01b0316816001600160a01b0316145b6116e957
  says: the recovered address must be nonzero and equal to the owner argument, else the INVALID_SIGNATURE revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas-all
  bytecode: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  has: 855afa15801561166257
  says: the recovery call passes all remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: signed-good
  call: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6d9ebdd9d6abc08395360a933f4290a415ccef224766e7ebec4d618cfba5520a1e722154037609136c5b45c591209ece315c53a9d4f8efd69fc52ba6ad51c684'
  is: 0x
  says: 'a permit signed with a throwaway key for its own address is accepted: the code recovers the signer with
    ECDSA'
  for:
  - action
  - justification
  - what
- id: signed-bad
  call: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6d9ebdd9d6abc08395360a933f4290a415ccef224766e7ebec4d618cfba5520a1e722154037609136c5b45c591209ece315c53a9d4f8efd69fc52ba6ad51c684'
  reverts_with: 'PocketSwap: INVALID_SIGNATURE'
  says: the same signature over other values recovers another address and is rejected
  for:
  - evidence-1
  - what
- id: name
  call: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  fn: name()(string)
  is: PocketSwap
  says: the token's name is PocketSwap
  for:
  - what
- id: reserves
  storage: '0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae'
  slot: '0x8'
  is: '0x66ef04fb000000002e540e3f02aea0d9a2da00000000000005b9e20e6f595e09'
  says: the packed reserves slot ends with timestamp 0x66ef04fb (21 September 2024), the last time reserves changed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5770b3d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PocketSwap LP token, unverified code read from bytecode: permit recovers with all gas and requires
    owner equality, no ERC-1271 selector, approve open; dormant pair stated; candidate (unverified), INFORMATIONAL
    PQ-19 as filed; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by passing bytecode checks: permit recovers via ecrecover only, no 1271 selector, direct approve present, signed good/bad calls match"
  claims: "5c816c250e5fd8d9e92336290f01016fb1e86ec5076634f97b4d8fc3297d98dd"
related: []
---

## What happens

This is PocketSwap's liquidity token for one pair; its reserves last changed in September 2024. Its permit works only when ECDSA recovers the holder's own address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae#code): permit reverts with PocketSwap: INVALID_SIGNATURE unless the recovered address is the holder.
- [The same code](https://etherscan.io/address/0xc5770b3d00c0eb3174effc85c1ca6a048e2d1dae#code) has a direct approve for the holder.

## Reviewer notes

### Mechanism

The code is unverified; read from its bytecode. permit(owner, spender, value, deadline, v, r, s) recovers the signer with the ecrecover precompile (called with all remaining gas, not a fixed amount) and reverts with PocketSwap: INVALID_SIGNATURE unless the result is nonzero and equals owner. No ERC-1271 or code-size branch exists: neither isValidSignature selector is in the code. approve(spender, value) is a direct call by the holder. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder cannot permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code, and the owner comparison is direct.
- Ruled out: A fixed gas amount for the recovery: the call gets all remaining gas (check gas-all), so no PQ-14 fault.
- Ruled out: Not in use: the pair has a supply and reserves but its reserves last changed in September 2024; the card says so. The dossier shows no calls in 90 days.
- Ruled out: A signed path beside permit: the code's selectors hold no other signed function.
- Ruled out: Copies: ten other addresses run this code (same factory); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
