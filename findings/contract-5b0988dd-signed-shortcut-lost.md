---
id: contract-5b0988dd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path is lost for a holder whose account takes real code; approve from the holder
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b0988dd17300d0e7676bed222e25342949f0c41#code
  copies: 3
  family: ec606e4a3c00e280ff45adee3e6e72bf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly instead of by permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - evidence-1
- id: approve-sel
  selector: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: approve(address,uint256)
  says: the code has the approve selector
  for:
  - evidence-1
- id: valid
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xde7bdb7e6aebfb6ee357068483ed805fb18aed0d8a91e39403245d0f9abd3836'
  - '0x17da6fb98386bd68e4d21b7fe0896a76ce445135bc70aee3c81c73dd0ce8c991'
  says: permit with a valid signature of the owner key does not revert
  is: ''
  for:
  - what
- id: bad
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xde7bdb7e6aebfb6ee357068483ed805fb18aed0d8a91e39403245d0f9abd3836'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same permit with a wrong signature reverts
  for:
  - what
- id: bad-stub
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xde7bdb7e6aebfb6ee357068483ed805fb18aed0d8a91e39403245d0f9abd3836'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same wrong-signature permit still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: approve from the holder succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: owner
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() reads the zero address
  for:
  - what
- id: minable
  call: '0x5b0988dd17300d0e7676bed222e25342949f0c41'
  fn: minable()(bool)
  is: false
  says: minable() reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5b0988dd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: owner() zero and minable() false do not mean closed or dormant for good: activate() (0x0f15f4c0)
    is callable by anyone at the block, so the token is unlaunched with supply 0; the card should say that'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only, approve works; supply 0, owner zero, minable false; the refuter''s first objection (no
    state sentence) was fixed by the author; the second refuter read the facts as true but misleading (an unlaunched
    token whose activate() anyone can call).'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid/bad/bad-stub permit calls and approve call back every sentence of What happens; supply 0, owner zero and minable false are stated as plain read values."
  claims: "961331a1718d9a428224d2176d04b190dd04d7572deb4e7a564aef158c4c236d"
related: []
---

## What happens

Permit accepts a valid owner signature and refuses a wrong one, even if the owner answers ERC-1271. Under EIP-8151 permit fails for an account with real code; its approve works. Total supply is 0 and no one holds a balance at the block; owner() reads zero, minable() reads false.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x5b0988dd17300d0e7676bed222e25342949f0c41#code) has the permit and approve selectors; the code is not verified.

## Reviewer notes

### Mechanism

valid: permit passes for a signature by a throwaway key. bad: the same call with a wrong s reverts. bad-stub: the same call with ERC-1271-answering code placed at the owner still reverts, so no ERC-1271 path answers for the owner. approve: approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: bad-stub: ERC-1271 answered for the owner changes nothing, so the signed path is not asked through ERC-1271.
- Ruled out: supply, owner and minable: the gate of the code's mint function is not read, so the path is not called closed or dormant beyond these values.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
