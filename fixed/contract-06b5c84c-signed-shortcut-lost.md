---
id: contract-06b5c84c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit; approve still works from the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  code: bytecode
  code_url: https://etherscan.io/address/0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19#code
  proxy_of: '0xc040d879c92a27aeeb8c192ea0dd01485028687e'
  copies: 2
  family: 1f90e2762e77322f9dc587ebc99afd49
  upgradeable: 'yes'
  admin: '0x793e53c9e56bd3ca5fe6734e1f6f25f61d91bdac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly instead of signing a permit before moving the account to real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0xbc861a03dc1dc27977cdb5e951c565631112a7e64ee1ffb3489a85fd0c91ce62'
  - '0x67cdc576b932afdf8803ee4c5db00d28821831210d20a4a03525fa3af0f5e641'
  says: permit runs to completion for a signature made by the owner's key over the amount 1
  is: ''
  for:
  - justification
  - what
- id: permit-bad
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - 99999999999
  - 28
  - '0xbc861a03dc1dc27977cdb5e951c565631112a7e64ee1ffb3489a85fd0c91ce62'
  - '0x67cdc576b932afdf8803ee4c5db00d28821831210d20a4a03525fa3af0f5e641'
  says: 'the same signature does not pass for a different amount: permit reverts'
  reverts: true
  for:
  - notes
- id: permit-bad-stub
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - 99999999999
  - 28
  - '0xbc861a03dc1dc27977cdb5e951c565631112a7e64ee1ffb3489a85fd0c91ce62'
  - '0x67cdc576b932afdf8803ee4c5db00d28821831210d20a4a03525fa3af0f5e641'
  says: 'with answering code placed at the owner, the same mismatched call still reverts: no ERC-1271 answer is
    used'
  reverts: true
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: permit-ok-stub
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 28
  - '0xbc861a03dc1dc27977cdb5e951c565631112a7e64ee1ffb3489a85fd0c91ce62'
  - '0x67cdc576b932afdf8803ee4c5db00d28821831210d20a4a03525fa3af0f5e641'
  says: with the same code at the owner, the valid call also runs to completion
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  for:
  - what
- id: no1271
  bytecode: '0xc040d879c92a27aeeb8c192ea0dd01485028687e'
  has: 1626ba7e
  absent: true
  says: the selector of the ERC-1271 check does not appear in the code that runs
  for:
  - evidence-1
  - what
- id: supply
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: totalSupply()(uint256)
  is: 138840000000000000000000000000
  says: the total supply is not zero
  for:
  - what
- id: approve
  call: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: proxy
  storage: '0x06b5c84c6fb16b9c043ccbb5399ac267f38e9e19'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc040d879c92a27aeeb8c192ea0dd01485028687e'
  says: the address delegates to the implementation read by the other checks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified proxy code): the permit signature
    of the owner''s key sets an allowance and an owner whose code answers ERC-1271 is not asked, approve works;
    the refuter was unsure only because no EIP-8151 replay exists (breaks-by-itself).'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show the owner's signature is checked; permit-bad-stub shows code at the owner (returning 1626ba7e) changes nothing; no1271 and approve back the rest."
  claims: "5c032db2b15e13875fd23232a7f84faff22d2ada674bbb364d0d32595f7c0d9b"
related: []
---

## What happens

The token accepts a permit signature made by the owner's key and sets an allowance, and the token has a supply. A permit does not consult code at the owner: a mismatched permit still reverts when answering code sits there. The holder can still approve directly.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xc040d879c92a27aeeb8c192ea0dd01485028687e#code) has no ERC-1271 selector.

## Reviewer notes

### Mechanism

permit-ok and permit-bad show permit checks the signature against the owner; permit-bad-stub shows code at the owner does not change the outcome; no1271 shows no ERC-1271 selector in the implementation; proxy ties the address to it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path through code at the owner: permit-bad-stub reverts the same as permit-bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
