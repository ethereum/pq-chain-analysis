---
id: liquiditygaugev6-099a3192-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x099a319254fb8a7e996cd27e62de0db6769f6103#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: onchain
checks:
- id: recover
  source: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit accepts only an ECDSA recovery equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-plain
  call: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b0b'
  - '0x00000000000000000000000000000000000c0c0c'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a permit with a signature that is not the owner's reverts when the owner has no code
  for:
  - justification
  - what
- id: permit-stub
  call: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b0b'
  - '0x00000000000000000000000000000000000c0c0c'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000b0b0b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same permit still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve-code
  call: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000c0c0c'
  - '1'
  from: '0x00000000000000000000000000000000000b0b0b'
  override:
    '0x00000000000000000000000000000000000b0b0b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the direct approve succeeds from an account with that code
  for:
  - justification
  - what
- id: supply
  call: '0x099a319254fb8a7e996cd27e62de0db6769f6103'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x099a3192, the row's refuter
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
    works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); permit reverts with the ERC-1271 stub, direct approve succeeds, totalSupply 0, all re-run ok."
  claims: "76d083ecc1d75da899867555d95989de9bde5ef021de05f1f92e14e1daf58da3"
related: []
---

## What happens

This gauge lets a holder approve a spender by a signed permit or by a direct approve call. The permit accepts only an ECDSA signature that recovers to the owner; an owner with code answering ERC-1271 is not asked. Its total supply is 0, so no account holds gauge tokens yet.

## Evidence

- [permit](https://etherscan.io/address/0x099a319254fb8a7e996cd27e62de0db6769f6103#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

recover shows the permit requires the ECDSA recovery to equal the owner. permit-plain and permit-stub are two identical permit calls, one without and one with a stub at the owner that returns the ERC-1271 magic value; both revert. approve-code shows the direct approve succeeds from an owner with that stub code. supply reads total supply 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permit-stub reverts exactly as permit-plain does although the owner's stub answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
