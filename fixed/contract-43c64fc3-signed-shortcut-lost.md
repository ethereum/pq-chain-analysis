---
id: contract-43c64fc3-signed-shortcut-lost
format: 2
title: Liquidity token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  code: bytecode
  code_url: https://etherscan.io/address/0x43c64fc395fa68118ba6d20d31dcd3963b938312#code
  copies: 2
  family: 5f53f8a60a650c1f5026baed0ddcdd56
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - action
  - evidence-2
- id: ecdsa-call
  bytecode: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  has: 60015afa15
  says: permit STATICCALLs the ecrecover precompile with all gas and checks that the call succeeded
  for:
  - evidence-1
  - what
- id: nonzero
  bytecode: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  has: 8551169081151591826105aa57
  says: the recovered address must be nonzero before it is compared
  for:
  - evidence-1
  - what
- id: eq-owner
  bytecode: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  has: 5b1490503880610539
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a signature that does not recover to the owner reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: approve-direct
  call: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the liquidity token's total supply is 1,000 units
  for:
  - what
- id: zero-bal
  call: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum liquidity
  for:
  - what
- id: code-here-notes
  code: '0x43c64fc395fa68118ba6d20d31dcd3963b938312'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. The refuter''s only open point was the $0 holding, which it could not re-read from the cache-only gateway;
    value.usd is the tool''s header fact and the card makes no holdings claim. Card check ran on the final text.
    Reader added a code check so the reviewer notes are backed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "4bf4e8dc71249d3f3dadce0448158e907b339dd6552f958b27aa242ce840d501"
related: []
---

## What happens

This pair's liquidity token takes a permit when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its supply is only the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x43c64fc395fa68118ba6d20d31dcd3963b938312#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- A holder sets an allowance on the [token](https://etherscan.io/address/0x43c64fc395fa68118ba6d20d31dcd3963b938312#code) by a direct approve call, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair (revert strings 'UniswapV2: ...', name() returns the constant 'Uniswap V2'), with two functions beyond the template. permit (0xd505accf, entry pc 0x037c) checks the deadline ('UniswapV2: EXPIRED'), increments nonces[owner] (slot 4 mapping), builds the EIP-712 digest (0x1901, DOMAIN_SEPARATOR from slot 3, PERMIT_TYPEHASH 0x6e71edae...), STATICCALLs the ecrecover precompile with all gas (pc 0x050e-0x0511), requires the recovered address to be nonzero and equal to owner (pc 0x052c-0x0538, 0x05aa), else reverts 'UniswapV2: INVALID_SIGNATURE', then runs the internal approve (pc 0x2aeb). approve (0x095ea7b3) runs the same internal approve for msg.sender with no signature. 0x44d931c2(address), callable only by the address in slot 5 (factory), sets a flag in a mapping at slot 14; 0x485cc955 initialize(address,address) is factory-only too. The pair's internal token transfer (pc 0x2512), used by burn, swap and skim, does not always pay a recipient that is not on that factory-kept list, and swap can send amounts to the slot-5 address; only addresses the factory lists gain from this. None of it touches permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code holds neither 0x1626ba7e nor 0x20c13b0b, and permit only compares the recovered address with owner.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x0510), so the higher price breaks nothing by itself; the dossier lists no replay.
- Ruled out: a closed permit path: permit's only guards are the deadline and the owner's nonce; no pause or flag gates it.
- Ruled out: the factory-kept list and the payout path of the internal token transfer (mechanism): a separate behaviour of swap, burn and skim, used only by the slot-5 address; it does not touch permit or approve and is not this notice.
- Ruled out: calling it Uniswap's pair: not checked against Uniswap's factory getPair, so the card does not say so.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
