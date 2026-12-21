---
id: contract-19e4a2a8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  code: bytecode
  code_url: https://etherscan.io/address/0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2#code
  proxy_of: '0x14ee052d6813e8f5e34fe022011baf59ec9c99d0'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly with approve, not with a permit signature, before moving your account to real
  code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is not zero
  for:
  - what
- id: paused
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  fn: paused()(bool)
  is: 'false'
  says: the paused flag reads false
  for:
  - notes
- id: live
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  says: a permit signed by the owner's own key is accepted
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b637e5a66c6e1ee85d13fbbbafadc3b2ff6e3c496be62460a744ce149ca25c534393fc7b429d8165f78f7a1b775f7dd8992d0d39281697744c3523fc9a1d5cefc'
  is: 0x
  for:
  - what
- id: nostub
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x637e5a66c6e1ee85d13fbbbafadc3b2ff6e3c496be62460a744ce149ca25c534'
  - '0x393fc7b429d8165f78f7a1b775f7dd8992d0d39281697744c3523fc9a1d5cefc'
  says: a permit whose signature does not match the owner is refused when the owner has no code
  reverts_with: '0x4b800e46000000000000000000000000729057eb990306860a3011278842b440ecabc85b0000000000000000000000001111111111111111111111111111111111111111'
  for:
  - justification
  - what
- id: stub
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x637e5a66c6e1ee85d13fbbbafadc3b2ff6e3c496be62460a744ce149ca25c534'
  - '0x393fc7b429d8165f78f7a1b775f7dd8992d0d39281697744c3523fc9a1d5cefc'
  says: the same call is refused the same way when the owner has code that answers the ERC-1271 magic value
  reverts_with: '0x4b800e46000000000000000000000000729057eb990306860a3011278842b440ecabc85b0000000000000000000000001111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: magic
  call: '0x1111111111111111111111111111111111111111'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code does return the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: the holder's own direct approve is accepted
  for:
  - action
  - justification
  - what
- id: impl-permit
  selector: '0x14ee052d6813e8f5e34fe022011baf59ec9c99d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries the permit function
  for:
  - evidence-1
- id: no1271
  selector: '0x14ee052d6813e8f5e34fe022011baf59ec9c99d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature function of its own
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x19e4a2a8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2: the author''s stub check cannot discriminate (the signature never matches the stub owner);
    the claim stands only on the absent 1271 selector'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified implementation): the proxy''s permit
    accepts the owner''s ECDSA signature only, approve works; paused flag false; refuter agreed (the stub check
    alone cannot tell the cases apart; the claim stands on the implementation having no ERC-1271 selector).'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live permit accepted (not paused, supply nonzero); same revert with and without ERC-1271 stub at owner; owner's direct approve returns true"
  claims: "367ac3159bb593435566fa46ccb98f3e44205e60b9524d1d316921548070de41"
related: []
---

## What happens

The contract accepts a permit signed by the owner's own key; its supply is not zero. A permit for an owner whose account has code answering the ERC-1271 magic value is refused like a wrong signature. So an account that takes real code can no longer sign permits; its direct approve still works.

## Evidence

- [Contract page](https://etherscan.io/address/0x19e4a2a8382a7c0ed5ba11bb3340b244efe4e1d2#code) runs the code of an unverified implementation; the checks call it at the pinned block.

## Reviewer notes

### Mechanism

Checks impl-permit and no1271 show the implementation carries permit and no isValidSignature of its own. Checks nostub and stub show the same permit call fails identically with and without ERC-1271-answering code at the owner (magic shows the stub answers). Check live shows a valid owner signature is accepted; approve shows the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a paused or empty-supply state: checks paused and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
