---
id: contract-97391cf5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed permit stops for an owner whose account takes real code; approve by that owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  code: bytecode
  code_url: https://etherscan.io/address/0x97391cf58880012f1e2967359a2cd33878121f6c#code
  copies: 6
  family: b72eeaf6ad2fb5b1fe53b545f96a4ff1
  upgradeable: 'no'
  admin: '0x3baf246cb836687520e9d66b4748832cce776db5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving an account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: total supply read at the block
  for:
  - what
- id: valid
  call: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c6ca6ef8277981748b482346d54fa4478e6e73a062af775eec0b94fb8628ab7ea0930ecb6acb2bbbcb8b2af3c3635c09a30cec350e46db30d7be19affb2e95c68'
  is: 0x
  says: permit runs for a valid owner signature from a throwaway key with no code
  for:
  - evidence-1
  - what
- id: bad-plain
  call: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6ca6ef8277981748b482346d54fa4478e6e73a062af775eec0b94fb8628ab7ea0930ecb6acb2bbbcb8b2af3c3635c09a30cec350e46db30d7be19affb2e95c68'
  reverts_with: '0x4b800e46000000000000000000000000b28b4e1f16b1526bc83f65a85b0029c50d922fc600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: the same call with a wrong signature byte reverts
  for:
  - evidence-1
  - what
- id: bad-stub
  call: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b6ca6ef8277981748b482346d54fa4478e6e73a062af775eec0b94fb8628ab7ea0930ecb6acb2bbbcb8b2af3c3635c09a30cec350e46db30d7be19affb2e95c68'
  reverts_with: '0x4b800e46000000000000000000000000b28b4e1f16b1526bc83f65a85b0029c50d922fc600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same wrong-signature call still reverts when the owner address holds code that answers the ERC-1271
    magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x97391cf58880012f1e2967359a2cd33878121f6c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from an owner address that holds that code succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x97391cf5, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid permit runs (is 0x), the same bad signature reverts identically with and without a magic-value stub at the owner, and a direct approve from that owner succeeds, so each sentence matches a check."
  claims: "5225391d33f4db7c8395870f1976326a13d0b961813c8b820b1860b2682e662f"
related: []
---

## What happens

Total supply is 100000000000000000000000000 and permit runs for a valid owner signature. A bad signature still reverts when the owner address holds code that answers ERC-1271, so no ERC-1271 path is asked. An owner's direct approve call works.

## Evidence

- A valid permit signature [runs](https://etherscan.io/address/0x97391cf58880012f1e2967359a2cd33878121f6c#code) while a bad one reverts the same with or without ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

valid: a valid owner signature runs permit. bad-plain and bad-stub: the same bad signature reverts identically with and without ERC-1271-answering code at the owner, so the signature is judged by recovery alone. approve-stub: approve from that owner works.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 branch: bad-stub shows none for an owner address that holds code and answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
