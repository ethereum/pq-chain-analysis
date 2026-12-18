---
id: contract-70d1b140-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed permit stops for holders whose accounts take real code; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x70d1b140baec0823a306a55be484bfafc94cf2e8#code
  copies: 2
  family: 193c93850ed0470eac897b3c67fddbf6
  upgradeable: 'no'
  admin: '0x6a2983da2654f2ffd024183a81d4723474859a5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly instead of permit before moving an account to real code.
evidence_level: bytecode
checks:
- id: selpermit
  selector: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - what
- id: supply
  call: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permitgood
  call: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 18446744073709551616
  - 28
  - '0x968d350327992ab587f839f236781807584051abbd533ef93c97434d6b89836c'
  - '0x15e19c32aa3385023cea21618100c23dda638541bdcf818ea4709f4487c55781'
  is: []
  says: a valid owner signature is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permitbad
  call: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 18446744073709551616
  - 28
  - '0x99254f88c19341e41a0716896fb5ccb82af286d2f7a4a7cbc2d0557ed5569d5c'
  - '0x22939a2b396e00b4785f501ad5dd1f86152190d807d42ee34fd18814f1541491'
  reverts_with: invalid signature
  says: an invalid signature is refused
  for:
  - what
- id: permitstub
  call: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 18446744073709551616
  - 28
  - '0x99254f88c19341e41a0716896fb5ccb82af286d2f7a4a7cbc2d0557ed5569d5c'
  - '0x22939a2b396e00b4785f501ad5dd1f86152190d807d42ee34fd18814f1541491'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: invalid signature
  says: the same call is still refused with ERC-1271-answering code at the owner
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x70d1b140baec0823a306a55be484bfafc94cf2e8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x70d1b140, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitgood accepts a valid signature; permitbad and permitstub revert 'ERC20Permit: invalid signature' with or without ERC-1271 code at the owner; approve succeeds; supply reads 0."
  claims: "e11598c2042e662990b038b89b2d2cbcdf9d68dd09cc65ffad6e960a07ea02fb"
related: []
---

## What happens

The contract has a permit function that takes a signature, and an invalid signature is refused even when the named owner has code answering ERC-1271. A holder whose account takes real code loses permit but can still call approve. Total supply reads 0.

## Evidence

- [Contract code](https://etherscan.io/address/0x70d1b140baec0823a306a55be484bfafc94cf2e8#code) is not verified; the permit and approve calls are re-run against the node.

## Reviewer notes

### Mechanism

permitgood: a valid owner signature is accepted. permitbad and permitstub: the same invalid signature reverts with the same reason whether or not the owner has code answering ERC-1271, so no ERC-1271 branch answered. approve: the holder's own direct call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a closed path: permitgood runs to the end at the block without a stub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
