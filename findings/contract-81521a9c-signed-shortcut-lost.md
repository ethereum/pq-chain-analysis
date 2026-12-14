---
id: contract-81521a9c-signed-shortcut-lost
format: 2
title: MonsterMyCity holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81521a9cea2aeea9cdde68a3ff02d1943ab59ebd'
  code: bytecode
  code_url: https://etherscan.io/address/0x81521a9cea2aeea9cdde68a3ff02d1943ab59ebd#code
  proxy_of: '0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91'
  copies: 1
  upgradeable: 'yes'
  admin: '0x47643f4b72a6386041f2c9ec07b56f462e4e0209'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: bytecode
checks:
- id: sig-fn
  selector: '0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-fn
  selector: '0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: nonce-path
  call: '0x81521a9cea2aeea9cdde68a3ff02d1943ab59ebd'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC721Checkpointable::delegateBySig: invalid nonce'
  says: a signed call with an unexpired deadline reaches the recovered signer's nonce check
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x81521a9cea2aeea9cdde68a3ff02d1943ab59ebd'
  fn: name()(string)
  is: MonsterMyCity
  says: the proxy answers as MonsterMyCity
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-81521a9c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (c3cda520) reaches the recovered signer's nonce check at the block, delegate(address) (5c19a95c) is the direct twin, and 1626ba7e is absent from the code."
  claims: "3347c0d6a24a702e2a0ad514e8b62ac2edb1afcb45ec4408b793a634cf0e52ac"
related: []
---

## What happens

MonsterMyCity lets a holder delegate votes by a signed message (delegateBySig) or by calling delegate. A holder whose account takes real code loses the signed way; the direct call and an EIP-7702 delegation keep working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91#code) has delegateBySig and answers it with a nonce check on the recovered signer.
- The same code has a direct [delegate](https://etherscan.io/address/0x1d1ea4f9e3e1eaf64085b4ae6b2eab1a5b9f7a91#code) function and no ERC-1271 selector.

## Reviewer notes

### Mechanism

The implementation is unverified; judged from its bytecode and calls at the block. It exposes delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32) (selector c3cda520) with Compound-style revert strings (signature expired, invalid nonce), and delegate(address) (5c19a95c). The signed path recovers the delegator with ecrecover (a GAS-forwarding STATICCALL, no fixed gas) and has no ERC-1271 selector, so an account that moved to real code cannot sign. Activity in the last 90 days was not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selectors 1626ba7e and 20c13b0b are absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: the staticcalls forward GAS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
