---
id: liquiditygaugev6-74231e4d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit needs an ecrecover match; a holder whose account takes real code can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x74231e4d96498a30fceaf9aaccabbd79339ecd7f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: ecr
  source: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and compares it to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: the holder can approve directly
  for:
  - action
  - justification
  - what
- id: permit-ok
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000005678'
  - 1
  - 4102444800
  - 28
  - '0x5054e19cc6035e323b135d2a54a0f6cf4c83d1e946b4e80c62a181cd3e4e5225'
  - '0x03ab5d3ae2a38656a55a558224eba646bf9a6820688748ec89e92083cbccb0e1'
  says: a signature made by a throwaway key is accepted for that key's own address
  is: 'true'
  for:
  - what
- id: approve-ok
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 'true'
  says: the same account approves the same spender by a direct call
  for:
  - action
  - justification
  - what
- id: stub-magic
  call: '0x0000000000000000000000000000000000009999'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000009999':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the test address answers the ERC-1271 magic value
  for:
  - what
- id: no1271-plain
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000009999'
  - '0x0000000000000000000000000000000000005678'
  - 1
  - 4102444800
  - 28
  - '0x5054e19cc6035e323b135d2a54a0f6cf4c83d1e946b4e80c62a181cd3e4e5225'
  - '0x03ab5d3ae2a38656a55a558224eba646bf9a6820688748ec89e92083cbccb0e1'
  says: with the test address as owner and no code there, the permit reverts
  reverts: true
  for:
  - what
- id: no1271-stub
  call: '0x74231e4d96498a30fceaf9aaccabbd79339ecd7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000009999'
  - '0x0000000000000000000000000000000000005678'
  - 1
  - 4102444800
  - 28
  - '0x5054e19cc6035e323b135d2a54a0f6cf4c83d1e946b4e80c62a181cd3e4e5225'
  - '0x03ab5d3ae2a38656a55a558224eba646bf9a6820688748ec89e92083cbccb0e1'
  says: with the same call and code at the owner that answers the ERC-1271 magic value, the permit still reverts
  reverts: true
  override:
    '0x0000000000000000000000000000000000009999':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x74231e4d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); approve is direct (514); no1271-stub reverts with magic-returning owner code; supply 0 and is_killed false read."
  claims: "cf9aa65d0107c59a26addfbb1db2611abc3675997c902cd6e258bce84d65e121"
related: []
---

## What happens

Permit accepts a signature only if ecrecover returns the owner; the direct approve call needs no signature. A holder whose account takes real code can no longer sign a permit; an ERC-1271 answer from the owner is not asked. Total supply is 0 and no one holds a balance; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x74231e4d96498a30fceaf9aaccabbd79339ecd7f#code) accepts a signature only when ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows permit's signer check is ecrecover against the owner argument; permit-ok shows a valid signature is accepted; no1271-plain and no1271-stub differ only by code at the owner answering the magic value (stub-magic) and both revert; approve and approve-ok show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271-stub reverts although the owner's code answers the magic value (stub-magic).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
