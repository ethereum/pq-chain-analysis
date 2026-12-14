---
id: liquiditygaugev6-92c4a062-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; the direct approve stays open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x92c4a06209ec44919a7cfa62e11357fe7e012090#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: onchain
checks:
- id: rec
  source: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - 4000000000
  - 28
  - '0x66bb2dc487a917dab48f71a1cf6e4c16fca0a95574cd16ecdace6ee11d6ec1c0'
  - '0x1859b8e84c3dfa97ba700fdabbee940adb3d23a30a1698e4d6b9ecad3c22ff8a'
  is: true
  says: a permit signed by the owner's key is accepted
  for:
  - justification
  - what
- id: bad
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - 4000000000
  - 28
  - '0x89d3b7d376bdce2cc6c18ea6aa2f144cd94bd219e391d27fd83d819ca781bc14'
  - '0x4188ead480c9c588fa361b4f0ce9468293f9278b6bb08bfcbf169c70d27008e8'
  reverts: true
  says: a permit signed by another key reverts
  for:
  - notes
- id: stub-off
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - 4000000000
  - 28
  - '0x66bb2dc487a917dab48f71a1cf6e4c16fca0a95574cd16ecdace6ee11d6ec1c0'
  - '0x1859b8e84c3dfa97ba700fdabbee940adb3d23a30a1698e4d6b9ecad3c22ff8a'
  reverts: true
  says: a permit for an owner address with no code and a signature that does not recover to it reverts
  for:
  - what
- id: stub-on
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000a1'
  - 5
  - 4000000000
  - 28
  - '0x66bb2dc487a917dab48f71a1cf6e4c16fca0a95574cd16ecdace6ee11d6ec1c0'
  - '0x1859b8e84c3dfa97ba700fdabbee940adb3d23a30a1698e4d6b9ecad3c22ff8a'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts when the owner address holds code that answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a holder's direct approve call succeeds with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x92c4a06209ec44919a7cfa62e11357fe7e012090'
  fn: is_killed()(bool)
  args: []
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x92c4a062, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...)==_owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stub-on reverts like stub-off; direct approve succeeds; valid permit runs despite killed."
  claims: "89a293b672688c6011d1d494fdda4404860a00eb441a960c63380e4205ec7535"
related: []
---

## What happens

Permit accepts a holder's ECDSA signature, and an owner address that holds code is not asked about it. A holder can still set an allowance with a direct approve call. Total supply is 0 and the killed flag reads true; a valid permit still runs.

## Evidence

- [permit](https://etherscan.io/address/0x92c4a06209ec44919a7cfa62e11357fe7e012090#code) compares the recovered address with the owner and has no other signature check.

## Reviewer notes

### Mechanism

rec shows the signature is accepted only when the recovered address equals the owner. valid shows a good signature passes; bad shows another key's fails; stub-on and stub-off give the same revert with and without code at the owner that answers the ERC-1271 magic value, so that code is not asked. direct shows approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-on reverts like stub-off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
