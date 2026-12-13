---
id: contract-b645f432-signed-shortcut-lost
format: 2
title: PLAGIO permit stops for owners whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  name: "TokenERC20"
  code: verified
  code_url: https://etherscan.io/address/0xb645f43266969ff209dd2962fbcb0ad9f54109fe#code
  copies: 450
  family: 983471807104f545e2deed96eb3a24b9
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  has: 3d3d3d3d363d3d37363d73e9417fbe4e1d1e70aae00b76e9b54599707c49e05af43d3d93803e602a57fd5bf3
  says: the address holds a 44-byte forwarding stub that sends every call to one fixed implementation
  for:
  - notes
- id: name
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: name()(string)
  is: PLAGIO
  says: the token is named PLAGIO
  for:
  - what
- id: supply
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the total supply is 1000000000000000000000000000 units
  for:
  - notes
- id: permit-ok
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4646511cf859a8f80636dea9b0b8fcaa4c49f5219a7a2106dc5c3e1818097c62225846ccd17851619baa2f0d02cbadc3bad37fa9d5e889066c79bda608be5a24'
  is: ''
  says: permit runs and returns when the owner's own ECDSA key signed it (a throwaway key, owner is that key's address)
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4646511cf859a8f80636dea9b0b8fcaa4c49f5219a7a2106dc5c3e1818097c62225846ccd17851619baa2f0d02cbadc3bad37fa9d5e889066c79bda608be5a24'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature with a different owner is refused
  for:
  - what
- id: permit-1271
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000057b000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4646511cf859a8f80636dea9b0b8fcaa4c49f5219a7a2106dc5c3e1818097c62225846ccd17851619baa2f0d02cbadc3bad37fa9d5e889066c79bda608be5a24'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner that has code and answers the ERC-1271 magic value 0x1626ba7e to every call is still refused:
    permit never asks the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xb645f43266969ff209dd2962fbcb0ad9f54109fe'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder's direct approve succeeds with no signature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b645f432, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit is live for owners without code and refuses
    an ERC-1271 owner; a direct approve works; this card is about permit only, the contract''s PQ-17 card covers
    the signed mint; unverified code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong/permit-1271/approve checks pass: permit is live, ignores ERC-1271 owners, direct approve works (PQ-19 fits); name and supply are read by calls."
  claims: "60fa2b276b99a7128db4fa2e3d3bed05371a74697026d9ae947eaca533bb9b5a"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live owner-signed permit, the owner-bound refusal for another owner, the ERC-1271 stub override that changes nothing and the direct approve are all checked"
  claims: "405f17598e8a2ed37fbdc52c35558d2a50427bc4611d40bd5b4226c286270a00"
related: [contract-b645f432-signed-mint-lost]
---

## What happens

PLAGIO lets an owner set an allowance by ECDSA signature through permit, or by calling approve. Permit is live: it accepts a valid owner signature and refuses another owner's. It never asks an owner that has real code, so that owner loses the signed path; approve still works.

## Evidence

- [The token](https://etherscan.io/address/0xb645f43266969ff209dd2962fbcb0ad9f54109fe#code) accepts a permit signed by the owner's key and refuses one from an owner that answers ERC-1271.

## Reviewer notes

### Mechanism

clone: the address forwards calls to a fixed implementation. permit-ok and permit-wrong: permit accepts exactly the owner's key signature. permit-1271: an owner with code answering the magic value is refused. approve: the direct path works. supply: the total supply is 1e27 units.

### Checks

- Header facts: this address alone, at block 26,438,999; 450 addresses run this code.
- Ruled out: permit-1271 shows no ERC-1271 branch for the 0x1626ba7e selector, so EIP-8151 changes the outcome for owners that take real code.
- Ruled out: This card covers permit only; a signed mint on this contract is a separate PQ-17 card of this lane.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
