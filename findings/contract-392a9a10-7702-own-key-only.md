---
id: contract-392a9a10-7702-own-key-only
format: 2
title: Account logic checks its own key's signature; its holder must prepare to migrate
status: candidate
severity: INFORMATIONAL
justification: A user operation validates for the account's own key and returns 1 for one other key; a notice for
  its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x392a9a1066921e430959102c36f609f7924e4bc7'
  code: bytecode
  code_url: https://etherscan.io/address/0x392a9a1066921e430959102c36f609f7924e4bc7#code
  copies: 2
  family: eca197fe0653ea9b825ed60bc7e992b1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before the account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x392a9a1066921e430959102c36f609f7924e4bc7'
  says: the address holds contract code of 4,021 bytes
  bytes: 4021
  is: contract
  for:
  - notes
- id: sel
  selector: '0x392a9a1066921e430959102c36f609f7924e4bc7'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code carries the user-operation validation entry
  for:
  - notes
- id: own
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xae14bc4ce2e361155c3bd24dd78ca4900241a58bdb319610921369944c9202514aff126959ac9fa9109a439c1e2448108c04179d36b4d0938acceb817b72b8ed1c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: '0'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
  says: a user operation signed by the account's own key validates (returns 0) on an account given the delegation
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0x0ec9555f60cb17d1e943896f7cbbc817f57042cf56924896c321d41f1ab8cddc6eccaf47778b24f3e442f029bf45cb432a01e19ff3fcbc7434cb508a2f7866e31b'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: '1'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
  says: the same operation signed by another key returns 1 on that account
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0x0ec9555f60cb17d1e943896f7cbbc817f57042cf56924896c321d41f1ab8cddc6eccaf47778b24f3e442f029bf45cb432a01e19ff3fcbc7434cb508a2f7866e31b'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: '1'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
    '0xc5ce81af4418d361e5f9f5bab1c317ac6d0c165e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same other-key operation still returns 1 when the other key's address holds code that answers ERC-1271
  for:
  - what
- id: notep
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xae14bc4ce2e361155c3bd24dd78ca4900241a58bdb319610921369944c9202514aff126959ac9fa9109a439c1e2448108c04179d36b4d0938acceb817b72b8ed1c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7cf8632b'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
  says: a caller that is not the entry point is refused with AccountUnauthorized
  for:
  - notes
- id: exself
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  from: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
  says: the batch entry runs when the account itself calls it
  data: '0xe9ae5c5301000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  for:
  - evidence-2
- id: exother
  call: '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7cf8632b'
  override:
    '0x4e58c9c1a27aeec21e76410f6fd09cf22319e020':
      code: '0xef0100392a9a1066921e430959102c36f609f7924e4bc7'
  says: the batch entry refuses a call from a stranger with AccountUnauthorized
  data: '0xe9ae5c5301000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x392a9a10, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: A user operation validates for the account''s own key and returns 1 for
    one other key; a notice for its key holder. (candidate); the refuter was agree, with no objections. The wording
    the refuter or reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later,
    so no new refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other differ only in signature (0 vs 1); stub sits at 0xc5ce81af..., which the other signature recovers to; exself/exother back the batch entry; eip refs back the action"
  claims: "13a7f5cdb8354d034ac09927b031e315ad96be2b0c868c969d04e14f2281adcd"
related: []
---

## What happens

Given an EIP-7702 delegation to this logic, an account validates a user operation signed by its own key and returns 1 for one other key, even when that key's address holds ERC-1271 code. An account that took it as real code could no longer sign this way, and EIP-3607 stops it sending.

## Evidence

- Given a delegation to this [unverified logic](https://etherscan.io/address/0x392a9a1066921e430959102c36f609f7924e4bc7#code), its own key's user operation validates (0) and one other key's returns 1.
- Its [batch entry](https://etherscan.io/address/0x392a9a1066921e430959102c36f609f7924e4bc7#code) runs for the account itself and reverts for a stranger.

## Reviewer notes

### Mechanism

own and other differ in the signing key: 0 against 1 on an account given the delegation; stub gives the other key ERC-1271 code and still returns 1. notep, exself and exother show who may call each entry.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: stub returns 1 for the other key although its address holds ERC-1271-answering code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
