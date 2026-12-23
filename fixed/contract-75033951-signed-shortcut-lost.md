---
id: contract-75033951-signed-shortcut-lost
format: 2
title: Holders lose signed permit when their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder's signed permit stops working under EIP-8151 once its account has real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  code: bytecode
  code_url: https://etherscan.io/address/0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa#code
  copies: 20
  family: 96d105e4a9d52bddf552a71532bf1aad
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the account itself, not a signed permit, once it takes
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  is: contract
  says: the address holds contract code and no source is published for it
  for:
  - evidence-1
- id: permit-live
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b1ef12e0be64f19ef52a3a3820e9284e4c6ef4a414caea238cdf3116898ae2ce42c43a44f39a4003cff08dfe823651d42bfe75bc8c2175b463b00b4f1a692c9cf'
  is: 0x
  says: a permit signed by the owner's own key, with a far deadline, runs without reverting at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-expired
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c726c50e2a45536267757ef781733b8290011e83b799418578ca025d1e1e0a339747c60db156b0dc94be167f8b374d4ce22456b178a9fd0c5bd8c6ab2b3efc35e'
  reverts: true
  says: a permit validly signed by the owner's key but past its deadline is refused
  for:
  - evidence-3
  - what
- id: permit-other
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b62b6a7f9c487ca9772ddb756822b10f9adf00d04426a21c0c8175a7da7b2d8627a6c9519a1012236b0aacf9d1bd5b1d618880d5d998892f7f1eefa9a720f373d'
  reverts: true
  says: a permit for the same owner signed by a different key is refused
  for:
  - what
- id: stub-answers
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with the stub's code placed at the owner's address, a call to it returns the ERC-1271 magic value
  for:
  - evidence-1
- id: stub-1271
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b62b6a7f9c487ca9772ddb756822b10f9adf00d04426a21c0c8175a7da7b2d8627a6c9519a1012236b0aacf9d1bd5b1d618880d5d998892f7f1eefa9a720f373d'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'with that stub as owner, a permit signed by the wrong key is still refused: no ERC-1271 call'
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the token's code
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a direct approve call sent from an address that holds real code returns true
  for:
  - action
  - justification
  - what
- id: permit-sel
  selector: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the token's code
  for:
  - what
- id: owner-absent
  selector: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: owner()
  absent: true
  says: the token has no owner getter
  for:
  - notes
- id: pause-absent
  selector: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: paused()
  absent: true
  says: the token has no paused getter
  for:
  - notes
- id: mint-absent
  selector: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: mint(address,uint256)
  absent: true
  says: the token has no mint function
  for:
  - notes
- id: supply
  call: '0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a nonzero total supply at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75033951, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Holders lose signed permit when their account takes real code.
    Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic value is refused;
    the holder''s direct call still works); path state as the card states it from the guards read: The permit path
    is live: a valid signature passes, an expired one fails. Evidence: bytecode evidence (unverified code), a candidate.
    No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-live/expired/other and stub-1271 show ecrecover-only permit that is live and never asks an owner with real code; approve-direct shows the direct path survives"
  claims: "468a9de30fce8c137e3ebe728b5491a8eed8fb5a216023e05f9fe27a574f0842"
related: []
---

## What happens

Its permit accepts an owner's ECDSA signature and never asks an owner with real code through ERC-1271. Under EIP-8151 an owner whose account takes real code loses permit; approve from that account still works. The permit path is live: a valid signature passes, an expired one fails.

## Evidence

- [Contract code](https://etherscan.io/address/0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa#code) has no ERC-1271 selector, and a permit for a stub owner that answers ERC-1271 is refused.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes ecrecover return nothing for an account with real code.
- [Contract code](https://etherscan.io/address/0x750339512f955a0fc3cc731c41e9f46c9b4a5ffa#code) accepts a valid permit and refuses an expired one at the block.

## Reviewer notes

### Mechanism

permit-live and permit-other show permit accepts the owner's own ECDSA signature and refuses another key's. stub-1271 and no1271 show no ERC-1271 branch. approve-direct shows the direct path from an account with real code. eip gives EIP-8151's recovery rule.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: ERC-1271: no1271 and stub-1271 show the token never asks the owner.
- Ruled out: Closed or paused path: permit-live accepts at the block, supply is nonzero, owner-absent, pause-absent and mint-absent show no owner, pause or mint function.
- Ruled out: Expired signatures: permit-expired shows the deadline is enforced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
