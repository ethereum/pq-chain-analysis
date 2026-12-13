---
id: contract-ba2dc4b3-signed-shortcut-lost
format: 2
title: Permit signatures stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  code: bytecode
  code_url: https://etherscan.io/address/0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x128d354b8688d12b330d521086b4af8a5a566ec4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders to use approve directly, not a permit signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a function with the permit selector
  for:
  - what
- id: valid
  call: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  data: '0xd505accf0000000000000000000000003bdfe0beb5cae5d340ee10c2788ae0ecd02b826c00000000000000000000000000000000000000000000000000000000000b0b0100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd556cd8d5043f221aa6e6399f953901b75c922982a3728a311aeeeb7c3bc7fe4319fe14f230d665aa9429ffd2f79c148d171d4f9aee7f18a70a33759cc0dcb3a'
  is: 0x
  says: permit succeeds when the signature is by the named owner, an account with no code
  for:
  - what
- id: stubno
  call: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000b0b0100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd556cd8d5043f221aa6e6399f953901b75c922982a3728a311aeeeb7c3bc7fe4319fe14f230d665aa9429ffd2f79c148d171d4f9aee7f18a70a33759cc0dcb3a'
  reverts_with: '0x4b800e46'
  says: the same permit with that owner field set to an account with no code and a signature by another key reverts
    with the signer-mismatch value
  for:
  - evidence-1
  - what
- id: stub
  call: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000b0b0100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd556cd8d5043f221aa6e6399f953901b75c922982a3728a311aeeeb7c3bc7fe4319fe14f230d665aa9429ffd2f79c148d171d4f9aee7f18a70a33759cc0dcb3a'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'the identical call, with that account given code that answers the ERC-1271 magic value, still reverts the
    same way: the signer is not asked'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000b0b010000000000000000000000000000000000000000000000000000000000000005'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve called directly by an account with that code succeeds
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
- who: r-0xba2dc4b3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid shows a correctly-signed permit succeeds (path live); stub and stubno revert identically (0x4b800e46) with and without ERC-1271 code, proving no ERC-1271 branch; approve from coded account succeeds"
  claims: "faddd29e30e8c34901f7a57d8b494d2b61dcfdfe2b6396498ac641557ded33bb"
related: []
---

## What happens

The code has a permit function that accepts a valid signature by an account with no code. It does not ask a signer with real code through ERC-1271: such a permit reverts. Direct approve from an account with real code still works.

## Evidence

- A permit call for an owner given ERC-1271-answering code [reverts](https://etherscan.io/address/0xba2dc4b313164e1cc0e984df4b9e601f27cc50bf#code) as it does without that code.

## Reviewer notes

### Mechanism

sel shows the permit entry in the code. valid shows a signature by the owner passes; stub and stubno show an owner with ERC-1271-answering code gets the same revert as one without, so no ERC-1271 branch is reached. approve shows the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: stub and stubno show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
