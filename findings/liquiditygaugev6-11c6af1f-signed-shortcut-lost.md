---
id: liquiditygaugev6-11c6af1f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops; the holder can still approve with a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x11c6af1f81bf903198d2ceac98cf06b81b904464#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of a signed
  permit.
evidence_level: source
checks:
- id: recover
  source: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if the ECDSA recovery equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
  - what
- id: approvecall
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '5'
  from: '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  is: true
  says: approve from the holder returns true
  for:
  - what
- id: valid
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c3'
  - '5'
  - '99999999999'
  - '27'
  - '0x022891a22c736628b74f3164d0d58c147ad8909222ecc832a5f60956d1176555'
  - '0x6df89137f6926d8387fe7d6886cfc3d49bf42cb3df2198ccd86365fa0a0d7a8f'
  says: a valid signature by the owner's key is accepted
  is: true
  for:
  - justification
  - what
- id: validstub
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c3'
  - '5'
  - '99999999999'
  - '27'
  - '0x022891a22c736628b74f3164d0d58c147ad8909222ecc832a5f60956d1176555'
  - '0x6df89137f6926d8387fe7d6886cfc3d49bf42cb3df2198ccd86365fa0a0d7a8f'
  says: same call with ERC-1271-answering code at the owner is accepted
  is: true
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: wrongstub
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c3'
  - '5'
  - '99999999999'
  - '27'
  - '0xf350c45c9e66f923442ae9f01269395d70870cebdc7411090609bf071c6f8e6e'
  - '0x53c2a74d36288338ff9094b348005cb95da70f1da4067cfcdfb804bc3c923cb3'
  says: another key's signature is refused even though the owner has code answering ERC-1271
  reverts: true
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: supply
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x11c6af1f81bf903198d2ceac98cf06b81b904464'
  fn: is_killed()(bool)
  args: []
  is: true
  says: the kill flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x11c6af1f, the row's refuter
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
    works; supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner with no ERC-1271 branch; approve (527) is direct; supply 0 and is_killed true were read."
  claims: "701d0f885ee69d6237a1fe2a07b6eedd7fa1cd173295fc4f5a89d6c9d4707fe3"
related: []
---

## What happens

The permit function accepts a signature only if ECDSA recovery returns the owner. An owner account that takes real code stops being recovered, so its permits fail; approve by direct call still works. Total supply is 0 and the kill flag reads true; a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x11c6af1f81bf903198d2ceac98cf06b81b904464#code) compares the ECDSA recovery with the owner and has no other check on the signature.

## Reviewer notes

### Mechanism

recover: the signature check compares the recovery with the owner. valid: a valid signature is accepted. wrongstub: another key's signature is refused although the owner has code answering ERC-1271, so the owner is not asked. approve: a direct call sets the allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: wrongstub shows an owner with code answering the magic value is not asked; the same call with a valid signature passes (validstub).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
