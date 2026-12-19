---
id: contract-ba489050-signed-shortcut-lost
format: 2
title: Permit signatures of holders whose accounts take real code stop working
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed path; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba4890505e036c8d913de4863a046d97dda855c2'
  code: bytecode
  code_url: https://etherscan.io/address/0xba4890505e036c8d913de4863a046d97dda855c2#code
  copies: 4
  family: 4b85e9638411fac6e806d9927fff0a35
  upgradeable: 'no'
  admin: '0xdc8783fc0efc7bdf6fd9fc956c351e8ae2e87278'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not permit, before moving your account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: name()(string)
  is: EXPERU
  says: name() returns EXPERU
  for:
  - what
- id: permit-sel
  selector: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the code
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xba4890505e036c8d913de4863a046d97dda855c2'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x1b1ba38fe418e728b02eb75871c32a2e0ffc8175054fe601f89428c1219e8181'
  - '0x01b0f344ff6d72d50e4e6b81552d878791ff5f22275c3b33956315293891ddd4'
  is: []
  says: a valid signature by the owner key is accepted
  for:
  - what
- id: no-stub-junk
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x1b1ba38fe418e728b02eb75871c32a2e0ffc8175054fe601f89428c1219e8181'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a bad signature for the owner is refused
  for:
  - notes
- id: stub-junk
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x1b1ba38fe418e728b02eb75871c32a2e0ffc8175054fe601f89428c1219e8181'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e46'
  says: the same bad signature is still refused when the owner has code that answers ERC-1271 with its magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: true
  says: an account with that code approves directly
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: supply
  call: '0xba4890505e036c8d913de4863a046d97dda855c2'
  fn: totalSupply()(uint256)
  is: 1000000000000
  says: total supply is 1,000,000,000,000 units
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xba489050, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed; a reviewer''s rejection of
    an unbacked EIP-7702 sentence fixed by removing it.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name()=EXPERU, permit selector present, ECDSA-only permit shown by same-call differential (stub-junk vs no-stub-junk both revert 0x4b800e46), approve works with code; paused=false, permit-ok live."
  claims: "1f7f6aca33c6839e8c1bc5910a7eaad435c55860f61d0c2619659a7c71860836"
related: []
---

## What happens

This contract answers name() with EXPERU and takes a permit signature that it checks against the owner. A holder whose account takes real code can no longer use permit; a direct approve call still works.

## Evidence

- [Contract code](https://etherscan.io/address/0xba4890505e036c8d913de4863a046d97dda855c2#code) has no ERC-1271 selector: a stub owner answering ERC-1271 is still refused by permit.

## Reviewer notes

### Mechanism

permit-sel: the permit selector is in the code. permit-ok: a valid owner signature is accepted. no-stub-junk: the junk signature reverts with no stub. stub-junk: the same call reverts when the owner has code that answers the ERC-1271 magic value. no1271: the code has no ERC-1271 selector. approve: the same account with that code approves directly. paused and supply: not paused, supply 1,000,000,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: no1271 shows no selector and stub-junk shows a refusal.
- Ruled out: paused or closed: paused and supply show the path runs, permit-ok shows a valid signature passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
