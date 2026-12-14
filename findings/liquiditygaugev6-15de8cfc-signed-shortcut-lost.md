---
id: liquiditygaugev6-15de8cfc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit takes only an ECDSA recovery of the owner; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x15de8cfcf04d21837c7d40eb99d49d30f7c21266#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '18446744073709551615'
  - '28'
  - '0xf0e2f8b93bf83a3c6b5c0549c6c6f8df38866cf609143bd0e2649c4c838887f6'
  - '0x3689bae0a8a62c8e4e81d502254c78be882b7eecd27385688131147444b310a8'
  is: 'true'
  says: a valid permit by a throwaway key is accepted
  for:
  - what
- id: badstub
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1001'
  - '18446744073709551615'
  - '28'
  - '0xf0e2f8b93bf83a3c6b5c0549c6c6f8df38866cf609143bd0e2649c4c838887f6'
  - '0x3689bae0a8a62c8e4e81d502254c78be882b7eecd27385688131147444b310a8'
  reverts: true
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a permit whose signature does not match reverts although the owner has code returning the ERC-1271 magic
    value
  for:
  - justification
  - what
- id: badnostub
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0x00000000000000000000000000000000000b0b01'
  - '1001'
  - '18446744073709551615'
  - '28'
  - '0xf0e2f8b93bf83a3c6b5c0549c6c6f8df38866cf609143bd0e2649c4c838887f6'
  - '0x3689bae0a8a62c8e4e81d502254c78be882b7eecd27385688131147444b310a8'
  reverts: true
  says: the same permit without code at the owner reverts too
  for:
  - justification
  - what
- id: approve
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  from: '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called by the owner works
  for:
  - justification
  - what
- id: supply
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: is_killed reads false
  for:
  - what
- id: killedsrc
  source: '0x15de8cfcf04d21837c7d40eb99d49d30f7c21266'
  file: LiquidityGaugeV6.vy
  line: 127
  has: 'is_killed: public(bool)'
  says: is_killed is a public flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x15de8cfc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); bad permit reverts with and without ERC-1271 stub, approve works, supply 0 and is_killed false read."
  claims: "03372f8e8ddc27abc82f8b1983f8e08801f0e0ce586fa856fe693863d38360c8"
related: []
---

## What happens

Permit approves a spender only when ECDSA recovery of the signature returns the owner. A bad permit is refused even if the owner's account answers ERC-1271, while approve from the holder works. Total supply is 0 and is_killed reads false.

## Evidence

- [permit](https://etherscan.io/address/0x15de8cfcf04d21837c7d40eb99d49d30f7c21266#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

ecdsa: permit recovers the signer with ecrecover and compares it to the owner. permitok: a valid permit signed by a throwaway key is accepted. badstub and badnostub: the same permit with a wrong value reverts, with and without code answering the magic value at the owner. approve: the holder's direct approve succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts although the owner's code returns the magic value; badnostub is the same call without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
