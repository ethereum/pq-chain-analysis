---
id: liquiditygaugev6-57a1ef03-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; the holder's own approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of relying on
  a permit signature.
evidence_level: source
checks:
- id: ok
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xc6cecde690f5012a8aa391ed57e255fb33e6f9d73ee779903a25e30340df135c'
  - '0x01f9eee8047f94c4d796d2c066235817ad33d82ab2c999800f8582e81b6dc2e1'
  says: a permit signed by the owner's own key executes and returns true
  is: 'true'
  for:
  - what
- id: bad
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xc6cecde690f5012a8aa391ed57e255fb33e6f9d73ee779903a25e30340df135c'
  - '0x01f9eee8047f94c4d796d2c066235817ad33d82ab2c999800f8582e81b6dc2e1'
  says: the same permit with the wrong signature reverts
  reverts: true
  for:
  - notes
- id: stub
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xc6cecde690f5012a8aa391ed57e255fb33e6f9d73ee779903a25e30340df135c'
  - '0x01f9eee8047f94c4d796d2c066235817ad33d82ab2c999800f8582e81b6dc2e1'
  says: the same wrong-signature permit still reverts when the owner has code that answers the ERC-1271 magic value
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 'true'
  says: the owner's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ecr
  source: '0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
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
- who: r-0x57a1ef03, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); stub shows ERC-1271 code does not rescue; owner's approve succeeds; supply 0, is_killed false read."
  claims: "17294b279e6fe1e7e40ecd3e8b95816788d2fd89ef942243b986feafe62d204d"
related: []
---

## What happens

The permit function sets an allowance from an ECDSA signature that must recover to the owner; no other signature check is run. An owner whose account takes real code can no longer sign a permit, but its own approve call still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x57a1ef037e0a5eebadde1a6d38a07dc614f8213f#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows the only signature check in permit is the ecrecover comparison. ok shows a valid owner signature executes; bad and stub show a wrong signature reverts the same with or without ERC-1271-answering code at the owner. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: code at the owner that answers the ERC-1271 magic value does not change the wrong-signature result, so no ERC-1271 branch rescues it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
