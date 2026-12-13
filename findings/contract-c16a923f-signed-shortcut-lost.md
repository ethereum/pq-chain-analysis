---
id: contract-c16a923f-signed-shortcut-lost
format: 2
title: Squeek Chain holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: A signed permit stops working for an account with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  code: bytecode
  code_url: https://etherscan.io/address/0xc16a923f932fa199b9c0f27d60e65bde0dce2371#code
  copies: 1
  upgradeable: 'no'
  admin: '0xba7578fbba45337184d1dc41b2a1d106aac1981e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Call approve directly instead of signing a permit once the account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  fn: name()(string)
  is: Squeek Chain
  says: the token's name
  for:
  - what
- id: supply
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  fn: totalSupply()(uint256)
  is: '210000000000000000000000000'
  says: tokens exist, so holders exist
  for:
  - what
- id: permitok
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9331ff2d25b7e409553c6d2153575193622c2c841c2e34a66f60788ce19ac47f401c68b40c45e779f492c413cb0d4c6e118c3fe68972f9303c80e49a40029990'
  is: 0x
  says: a valid owner signature is accepted by permit (empty return, no revert)
  for:
  - what
- id: permitbad
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c91e1021bbbc259214fc79a27b0774dcf0b9ad298d53b6b7586e02dd3bb074d973a888db58e5716d59a466f2f16ed6b66a34bfa3652ccc314dfdbfdd9679a1460'
  reverts_with: '0x4b800e46'
  says: a signature by another key is refused with the invalid-signer error
  for:
  - evidence-1
  - what
- id: permitstub
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  data: '0xd505accf00000000000000000000000044444444444444444444444444444444444444440000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c9302e446abb76497782fed9920c4b83cc26ee8accf191264f0af3c80a78a074b74f3b3745c6b1a4407809722983a88a16ce6b1fac9ed07bdd8e4f2308dff045a'
  reverts_with: '0x4b800e46'
  override:
    '0x4444444444444444444444444444444444444444':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner with code that answers the ERC-1271 magic value is still refused: permit recovers the signer and
    never asks the owner'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: permitcode
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b9331ff2d25b7e409553c6d2153575193622c2c841c2e34a66f60788ce19ac47f401c68b40c45e779f492c413cb0d4c6e118c3fe68972f9303c80e49a40029990'
  is: 0x
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner's ECDSA signature is accepted for an owner that has code today
  for:
  - what
- id: approvecode
  call: '0xc16a923f932fa199b9c0f27d60e65bde0dce2371'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account that has code
  for:
  - action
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
- who: r-c16a923f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Squeek Chain holders whose accounts take real code lose permit,
    keep approve. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic
    value is refused; the holder''s direct call still works); path state as the card states it from the guards read:
    The permit path is live at the block: a valid signature passes, a wrong one is refused. Evidence: bytecode evidence
    (unverified code), a candidate. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name() returns Squeek Chain; permitok passes, permitbad reverts, permitstub and no1271 show no ERC-1271 branch; approvecode shows approve works from an account with code."
  claims: "682f3d20133eb865c6c2a2df835e181e56b6b8c523e9c3a8ccc0f6ac32e5326a"
related: []
---

## What happens

Squeek Chain is a token whose permit accepts a holder's ECDSA signature. It never asks an account with real code through ERC-1271, so that holder's permit fails under EIP-8151; approve still works. The permit path is live at the block: a valid signature passes, a wrong one is refused.

## Evidence

- [Contract code](https://etherscan.io/address/0xc16a923f932fa199b9c0f27d60e65bde0dce2371#code) refuses a permit signed by another key, and a signer stub answering the ERC-1271 magic value does not rescue it.
- [Contract code](https://etherscan.io/address/0xc16a923f932fa199b9c0f27d60e65bde0dce2371#code) still accepts approve from a holder whose account has code.

## Reviewer notes

### Mechanism

permitok: a valid signature by the owner's key passes. permitbad: a signature by another key is refused with the recovered address returned. permitstub: an owner with code that answers the ERC-1271 magic value is still refused, so no ERC-1271 branch runs. no1271: the isValidSignature selector is absent from the code. permitcode: a valid ECDSA signature passes for an owner that has code today. approvecode: approve works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: permitstub and no1271 show none.
- Ruled out: Dormancy: supply is non-zero and permitok passes, so the path is live.
- Ruled out: The code is unverified, so this is a bytecode-level candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
