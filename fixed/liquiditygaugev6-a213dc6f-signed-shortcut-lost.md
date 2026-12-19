---
id: liquiditygaugev6-a213dc6f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for such a holder; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa213dc6f411a7f2a6b029786611a35ac07d3e08e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature check of permit is ecrecover compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: permitok
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9c64f787fc3256c2088e277749f02cf8562a80ac642899efce378d0f74f61fe0'
  - '0x09ecd7313655ef4eb467ef776159e9f9fd08075ec3cc4a3b67053716330f8265'
  is: true
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: permitstub
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9c64f787fc3256c2088e277749f02cf8562a80ac642899efce378d0f74f61fe0'
  - '0x09ecd7313655ef4eb467ef776159e9f9fd08075ec3cc4a3b67053716330f8265'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a bad signature is refused for an owner whose code answers the ERC-1271 magic value
  for:
  - what
- id: permitnostub
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9c64f787fc3256c2088e277749f02cf8562a80ac642899efce378d0f74f61fe0'
  - '0x09ecd7313655ef4eb467ef776159e9f9fd08075ec3cc4a3b67053716330f8265'
  reverts: true
  says: the same bad signature is refused for the same owner without code
  for:
  - what
- id: no1271
  bytecode: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: approveok
  call: '0xa213dc6f411a7f2a6b029786611a35ac07d3e08e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a direct approve from the holder succeeds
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
- who: r-0xa213dc6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == owner (LiquidityGaugeV6.vy:573); the stub differential, absent 1626ba7e, supply 0, killed false and direct approve all match the card."
  claims: "25deb2e242ee9be60e6215fd56d4f29d3f3b2eb76c13a1728f5f065748785541"
related: []
---

## What happens

Total supply is 0 and no one holds a balance; the killed flag reads false. permit accepts a signature only if ecrecover returns the owner; a valid one is accepted today. An owner holding code that answers the ERC-1271 magic value is not asked; a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xa213dc6f411a7f2a6b029786611a35ac07d3e08e#code) accepts a signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

permitsrc shows the only signature check is ecrecover compared with the owner. permitstub and permitnostub: the same bad signature is refused with and without ERC-1271-answering code at the owner. no1271 shows the selector absent from the runtime. permitok shows a valid signature accepted; approveok shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 and permitstub show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
