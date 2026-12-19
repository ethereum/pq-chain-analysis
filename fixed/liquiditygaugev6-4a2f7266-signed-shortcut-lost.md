---
id: liquiditygaugev6-4a2f7266-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4a2f7266bbdd6aaacf38756897118f251967dd9d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit signature must recover to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '28'
  - '0x6892f1f863cf7d1a3fdd229a352cd7c7eae80cca26f37f18fbd1183ba13108e4'
  - '0x2015ede4f15858f682ec593d5729238a8c6f622fbe6d31a610aacbb181c70701'
  is: true
  says: a permit signed by the owner's own key is accepted
  for:
  - justification
  - what
- id: stub
  call: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '28'
  - '0xbb70e40ef81d63acdb3e71bb415b10459cb4a2f9cfa589785aad71900d3a7c23'
  - '0x74e8969eab72eb7a8d2fadd7987e5eb6e3faa4212ef35bd2916345efc4f039b9'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner whose code answers the ERC-1271 magic value is still refused when the signature is another key's
  for:
  - justification
  - what
- id: approve
  call: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a holder approves a spender by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4a2f7266bbdd6aaacf38756897118f251967dd9d'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4a2f7266, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub shows an ERC-1271 owner refused, permitok passes, direct approve works, supply 0, killed false."
  claims: "39a18742c94ecb019eaf13da1e1ee5a7f2d97c18cab82c7e3159dcb90145bc28"
related: []
---

## What happens

The permit function approves a spender when a signature recovers to the owner. It asks no ERC-1271 contract, so a holder whose account takes real code can no longer sign a permit; a direct approve still works. Total supply is 0 and the killed flag reads false at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4a2f7266bbdd6aaacf38756897118f251967dd9d#code) accepts only a signature that recovers to the owner.

## Reviewer notes

### Mechanism

recover: the signed function compares the recovered address with the owner. permitok: a valid signature by a throwaway owner passes. stub: an owner with code answering the ERC-1271 magic value, with a signature by another key, is refused. approve: the direct call works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub shows a refusal for an owner whose code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
