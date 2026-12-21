---
id: contract-1c49fb3e-signed-shortcut-lost
format: 2
title: Permit signatures of holders whose accounts take real code stop working
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code
  copies: 4
  family: 6b9d9b927c2f3215a2b1b951f63e7258
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct call, not a permit signature, once an account takes real code.
evidence_level: bytecode
checks:
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  id: valid
  says: permit runs and returns for a valid signature of the owner named in the call (a throwaway key)
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf'
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - 5
  - 99999999999
  - 28
  - '0xdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d'
  - '0x1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf'
  id: wrongowner
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature with another owner named is refused, so the owner must equal the recovered signer
  for:
  - evidence-1
  - what
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000b2'
  - 5
  - 99999999999
  - 27
  - '0xdee75465ea599ffa1258a8990ea60d1638980f332c4484176647d271ef012c4d'
  - '0x1a42525280021302883a14e356bb7a9bf4c72a8ee3c397839ec8eff58f8acdaf'
  id: stubgarbage
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner with code answering the ERC-1271 magic still fails a bad signature: permit does not ask the owner'
  for:
  - justification
  - what
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - 5
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  id: approve
  is: true
  says: the holder can approve directly with a call
  for:
  - action
  - justification
  - what
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  fn: totalSupply()(uint256)
  id: supply
  is: 0
  says: no tokens exist at the block
  for:
  - what
- call: '0x1c49fb3ee29c758fea23c7f75d0166f974358246'
  fn: name()(string)
  id: name
  is: PT Hyper SY Token 29JAN2027
  says: the contract's name
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c49fb3e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit checks only the named owner''s signature and never
    asks the owner account (an account with code still fails); a direct approve works; dormant as read (total supply
    0); unverified code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks the owner's signature and never asks the owner's code (stubgarbage reverts with a magic-answering stub); direct approve works; totalSupply is 0, as the card says."
  claims: "103cd2070c16a0626d4f93e5e6b0221eb0389177d85f5ccb84e9c602d93c76eb"
related: []
---

## What happens

This token accepts a permit signed by the owner it names, and never asks the owner's account. A holder whose account takes real code loses permit; approve by a direct call still works. No tokens exist at the block, so the path is dormant.

## Evidence

- [Permit call](https://etherscan.io/address/0x1c49fb3ee29c758fea23c7f75d0166f974358246#code) accepts a valid owner signature and refuses a wrong owner.

## Reviewer notes

### Mechanism

valid and wrongowner: permit checks the signature against the owner argument. stubgarbage: an owner with code answering the ERC-1271 magic still fails a bad signature. approve: direct path works. supply: zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: Whether tokens can be minted again is not shown by any check; the card says only that none exist at the block.
- Ruled out: Other copies of this code are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
