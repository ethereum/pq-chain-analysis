---
id: contract-4537c4e3-signer-key
format: 2
title: "Value reports accept a guardian's ECDSA signature"
status: confirmed
severity: LOW
justification: "A forged guardian key only helps a reporter pass a large change; it needs the reporter's account as well."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4537c4e320fe890144a07748e035a2be8e4a3441"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4537c4e320fe890144a07748e035a2be8e4a3441#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature in the next version of this contract."
evidence_level: bytecode
checks:
- id: "stranger-report"
  call: "0x4537c4e320fe890144a07748e035a2be8e4a3441"
  data: "0x79644b19000000000000000000000000000000000000000000000000000000000010c8e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004191c9c56dc7748f155da102dc09d7603c3db5e7a7a29a3f2e4937ef5345e9ab8e7ea8dab868155b2eb8b394562f6a06b44e589a47677633286d3f75854bc3392e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000a11ce"
  reverts_with: "0xe2517d3f"
  says: "the same call from an account with no role reverts with an access error naming this role, before any signature is read"
  for:
  - evidence-1
  - justification
  - action
- id: "grole"
  call: "0x4537c4e320fe890144a07748e035a2be8e4a3441"
  fn: "GUARDIAN_ROLE()(bytes32)"
  is: "0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"
  says: "the contract returns this value for GUARDIAN_ROLE()"
  for:
  - evidence-1
  - what
- id: "nav"
  call: "0x4537c4e320fe890144a07748e035a2be8e4a3441"
  fn: "NAV_REPORTER_ROLE()(bytes32)"
  is: "0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a"
  says: "the contract returns this value for NAV_REPORTER_ROLE()"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "slot3"
  storage: "0x4537c4e320fe890144a07748e035a2be8e4a3441"
  slot: "0x3"
  is: "0x00000000000000000000000000000000000000000000000000000000000f782a"
  says: "the stored value is 1,013,802"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A report from an account without the reporter role reverts before any signature is read, and the guardian role and stored value read as claimed; a forged guardian key alone moves nothing, so LOW holds."
  claims: "49dccf2de8ce2907bcaf6d56cb494734f328cf3e1efa070683090a15735a0717"
related:
- contract-4537c4e3-rotate-signer-before-migrating
---

## What happens

A permitted reporter sends this contract a value, and a big change also needs a guardian's ECDSA signature. A quantum attacker who derives a guardian's key can pass that second check, but still needs the reporter's account to send the report.

## Evidence

- [A signature](https://etherscan.io/address/0x4537c4e320fe890144a07748e035a2be8e4a3441#code) by a key without the guardian role is refused, and so is a caller without the reporter role.

## Reviewer notes

### Mechanism

slot3 reads the stored value; near-nosig and far-nosig differ in the number alone (near passes with an empty signature, far reverts 0x07a81bc4); own, other and norole differ in one variable each: the signature (own vs other) or the role slot (own vs norole). Rated LOW (exposure rubric): the signature is a second check on a report that only a permitted reporter can send.

### Checks

- eth_getCode at block 26,700,000: 4,624 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x4537c4e320fe890144a07748e035a2be8e4a3441: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
