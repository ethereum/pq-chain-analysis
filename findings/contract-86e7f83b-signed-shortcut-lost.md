---
id: contract-86e7f83b-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses the signed path; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  code: bytecode
  code_url: https://etherscan.io/address/0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1#code
  copies: 2
  family: 57799d58bebf8d109ace90b101305fc9
  upgradeable: 'no'
  admin: '0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Approve spenders by a direct approve call before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: name()(string)
  is: sqktest
  says: the contract's name() answers sqktest
  for:
  - what
- id: supply
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: totalSupply()(uint256)
  is: '105000000000000000000000000'
  says: the total supply is not zero, so holders exist
  for:
  - what
- id: permit-ok
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cf37c8b6796a0f0985c95b4c8b346ebc4daaeb091a303b35fc875f75fe04c178d1bf5088816b6ff2c0451141933bc95df3f339733540b624a10eecfefa9025f8e'
  is: 0x
  says: permit run for a throwaway owner with that owner's own ECDSA signature succeeds
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cf37c8b6796a0f0985c95b4c8b346ebc4daaeb091a303b35fc875f75fe04c178d1bf5088816b6ff2c0451141933bc95df3f339733540b624a10eecfefa9025f8e'
  reverts_with: '0x4b800e46'
  says: the same permit with a changed amount, so the signature is not the owner's, reverts with an invalid-signer
    error
  for:
  - evidence-1
- id: permit-bad-stub
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cf37c8b6796a0f0985c95b4c8b346ebc4daaeb091a303b35fc875f75fe04c178d1bf5088816b6ff2c0451141933bc95df3f339733540b624a10eecfefa9025f8e'
  reverts_with: '0x4b800e46'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005260206000f3'
  says: same call with code answering the ERC-1271 magic value at the owner reverts the same
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature selector
  for:
  - what
- id: no1271-magic
  bytecode: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the runtime code
  for:
  - what
- id: approve
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: approve called directly by the owner succeeds
  for:
  - action
  - justification
  - what
- id: nonce0
  call: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: nonces(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: '0'
  says: the throwaway owner's permit nonce is 0 at the block
  for:
  - what
- id: nopause
  selector: '0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x86e7f83b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad/permit-bad-stub show the owner's ECDSA signature alone decides permit with ERC-1271 code at the owner; approve succeeds directly; supply and nopause state the path is live."
  claims: "fb0ed9050287e6c5f97c61be5d927df34a931e2eeb79e10ad3a70750d573b0d8"
related: []
---

## What happens

The token named sqktest lets a holder approve by signed permit or by a direct call. The permit takes only the owner's ECDSA signature and never asks the owner's code, so a holder whose account takes real code loses it. The permit runs and supply is not zero: the path is live.

## Evidence

- [Contract page](https://etherscan.io/address/0x86e7f83b2301170d1c16c1b702e4b1b876cf3eb1#code): a permit with the owner's signature succeeds; a changed amount reverts the same with ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

permit-ok and permit-bad show the signature decides the result. permit-bad-stub changes one variable, real code answering the ERC-1271 magic value at the owner, and the revert is unchanged; no1271 and no1271-magic show no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a pause: nopause shows no paused function.
- Ruled out: an ERC-1271 path for owners with real code: permit-bad-stub reverts the same as permit-bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
