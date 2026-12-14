---
id: liquiditygaugev6-6dc311b6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover alone; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6dc311b6633989e790783ae9cb4bd88948af9e0e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders directly instead of signing permits before they move their accounts to
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is accepted only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: perm
  source: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: this is the head of the permit function
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe74Ad5fa5e0836AEea69Ed2CFe77110FA6F9B7DF'
  - '0x0000000000000000000000000000000000005678'
  - 1000
  - 1099511627776
  - 27
  - '0xab11e5a1ba8da3ca9447c1f2708f49af4af9b989c6348c1da33a6c80c576a52c'
  - '0x20c54a51c3b53c48e72f0a4ddcfcd4fca66af0c28f253f6c05b09f86304a8c13'
  is: true
  says: a valid permit signature of a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000abcd'
  - '0x0000000000000000000000000000000000005678'
  - 1000
  - 1099511627776
  - 27
  - '0xab11e5a1ba8da3ca9447c1f2708f49af4af9b989c6348c1da33a6c80c576a52c'
  - '0x20c54a51c3b53c48e72f0a4ddcfcd4fca66af0c28f253f6c05b09f86304a8c13'
  reverts: true
  override:
    '0x000000000000000000000000000000000000abcd':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner whose code answers the ERC-1271 magic value is refused when the signature does not recover to it
  for:
  - justification
  - what
- id: appr
  call: '0x6dc311b6633989e790783ae9cb4bd88948af9e0e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - 1000
  from: '0xe74Ad5fa5e0836AEea69Ed2CFe77110FA6F9B7DF'
  is: true
  says: a holder's direct approve succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6dc311b6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover(...) == _owner, no 1271 branch (stub reverts); valid key accepted, killed false, supply 0, direct approve works"
  claims: "6aeb8486d15327c041391eca970fff8a4fb0d0f1f42db145352c3f1da89e71b3"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner, with no ERC-1271 branch; a holder whose account takes real code can no longer use it. Direct approve still works. Total supply is 0 and no one holds a balance; the killed flag reads false, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x6dc311b6633989e790783ae9cb4bd88948af9e0e#code) requires ecrecover of the signed digest to equal the owner.

## Reviewer notes

### Mechanism

rec shows the single signature test in permit (perm shows the function head). stub shows an owner whose code answers the ERC-1271 magic value is not asked: a signature that does not recover to it fails. valid shows a throwaway key's signature is accepted. appr shows direct approve works from a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: rec shows the only signature test is ecrecover equal to the owner, and stub shows an owner with code answering the magic value is refused on a mismatched signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
