---
id: contract-0d4fce29-signed-shortcut-lost
format: 2
title: OKSwap pool token holders whose accounts take real code lose permit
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
  address: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d4fce29f4024b03957bf4425e05017fe177330e#code
  copies: 6
  family: bd451e299604c7834ace606fc24b1122
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  fn: name()(string)
  is: OKSwap LPT
  says: the token is OKSwap's pool token
  for:
  - what
- id: permit-fn
  selector: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  has: 5afa158015611ed8573d6000803e3d6000fd5b5050604051601f19015191505060016001
  says: permit forwards its remaining gas to a static call whose result is the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  has: 6001600160a01b03811615801590611f0e5750886001600160a01b0316816001600160a01b0316145b
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: reserves-old
  call: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  fn: getReserves()(uint112,uint112,uint32)
  at: 12000000
  is:
  - '47480811914046728'
  - '252522330140160'
  - '1608484717'
  says: at block 12,000,000 the reserves were last updated at timestamp 1608484717 (20 December 2020)
  for:
  - what
- id: reserves-now
  call: '0x0d4fce29f4024b03957bf4425e05017fe177330e'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '47480811914046728'
  - '252522330140160'
  - '1608484717'
  says: at the pinned block the reserves and their timestamp are the same
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d4fce29, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OKSwap pool token holders whose accounts take real code lose permit. This OKSwap pool token lets
    a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real
    code loses permit; an EIP-7702 delegation keeps working. The pool has not traded since December 2020. Filed
    INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via staticcall ecrecover and requires nonzero recovered==owner; no isValidSignature selector; direct approve exists."
  claims: "8a55c99cbb43d31bd223fd3e8abb5923f59a18056309807d55c7bebd608aa35a"
related: []
---

## What happens

This OKSwap pool token lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool has not traded since December 2020.

## Evidence

- [permit](https://etherscan.io/address/0x0d4fce29f4024b03957bf4425e05017fe177330e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0d4fce29f4024b03957bf4425e05017fe177330e#code) is a direct call of the holder that needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly of the deployed bytecode (13,447 bytes): a Uniswap V2 pair token under the name OKSwap LPT. The permit entry (selector d505accf) checks the deadline, increments the owner's nonce, hashes the Permit typehash and the EIP-712 domain, forwards all remaining gas to a STATICCALL of ecrecover, and requires the result to be non-zero and equal to the owner argument before setting the allowance. approve (095ea7b3) is a separate function. Neither isValidSignature selector is in the code, so an owner with real code is never asked. Under EIP-8151 the recovery returns nothing for such an owner and permit reverts with INVALID_SIGNATURE; a delegated account still recovers. The pair's reserves are unchanged since block 12,000,000 (last update December 2020), so the contract is idle.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards the gas it has left (GAS before STATICCALL), so it is not a fixed-gas case.
- Ruled out: another signed function: the only recovery in the code is the one in permit (the scan counts one).
- Ruled out: an admin or upgrade path: the code is not a proxy and holds no delegatecall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
