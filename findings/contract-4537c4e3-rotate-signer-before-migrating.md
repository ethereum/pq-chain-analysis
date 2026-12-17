---
id: contract-4537c4e3-rotate-signer-before-migrating
format: 2
title: Reports far from the stored value need a guardian-role signature
status: candidate
severity: INFORMATIONAL
justification: A report far from the stored value reverts unless a guardian-role account signed it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  code: bytecode
  code_url: https://etherscan.io/address/0x4537c4e320fe890144a07748e035a2be8e4a3441#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  is: contract
  says: the address holds contract code
  for:
  - evidence-1
- id: grole
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  fn: GUARDIAN_ROLE()(bytes32)
  is: '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  says: the contract returns this value for GUARDIAN_ROLE()
  for:
  - what
- id: no1271
  bytecode: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no 0x1626ba7e byte sequence
  for:
  - notes
- id: own
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b19000000000000000000000000000000000000000000000000000000000010c8e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004191c9c56dc7748f155da102dc09d7603c3db5e7a7a29a3f2e4937ef5345e9ab8e7ea8dab868155b2eb8b394562f6a06b44e589a47677633286d3f75854bc3392e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x4537c4e320fe890144a07748e035a2be8e4a3441':
      stateDiff:
        '0x0d6e60df8e30421dbabea9f897ba1ff74500e7fc26685157dd5e295304dbc383': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x13cb0b15223255f18b87a91b5f12599f6d92415b14b3155f295d3da6f5124bde': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a report far from the stored value, signed by a throwaway key that is given the guardian role, does not
    revert
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b19000000000000000000000000000000000000000000000000000000000010c8e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041aec5d727bcbe44554caff9408981f70a955a62bd12875dd1ab7dca12f3e01f7f0a88673e83c87668a1d5913c18f3d87278f2a789eb79795740fe856a335ce1f31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x4537c4e320fe890144a07748e035a2be8e4a3441':
      stateDiff:
        '0x0d6e60df8e30421dbabea9f897ba1ff74500e7fc26685157dd5e295304dbc383': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x13cb0b15223255f18b87a91b5f12599f6d92415b14b3155f295d3da6f5124bde': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x07a81bc4'
  says: the same report signed by a second key, with the first key still holding the role, reverts with the 4-byte
    error 0x07a81bc4
  for:
  - evidence-2
  - justification
  - what
- id: norole
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b19000000000000000000000000000000000000000000000000000000000010c8e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004191c9c56dc7748f155da102dc09d7603c3db5e7a7a29a3f2e4937ef5345e9ab8e7ea8dab868155b2eb8b394562f6a06b44e589a47677633286d3f75854bc3392e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x4537c4e320fe890144a07748e035a2be8e4a3441':
      stateDiff:
        '0x0d6e60df8e30421dbabea9f897ba1ff74500e7fc26685157dd5e295304dbc383': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x07a81bc4'
  says: the first key's signature reverts with 0x07a81bc4 when that key does not hold the role
  for:
  - evidence-1
  - justification
  - what
- id: nav
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  fn: NAV_REPORTER_ROLE()(bytes32)
  is: '0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a'
  says: the contract returns this value for NAV_REPORTER_ROLE()
  for:
  - what
- id: stranger-report
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b19000000000000000000000000000000000000000000000000000000000010c8e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004191c9c56dc7748f155da102dc09d7603c3db5e7a7a29a3f2e4937ef5345e9ab8e7ea8dab868155b2eb8b394562f6a06b44e589a47677633286d3f75854bc3392e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: '0xe2517d3f'
  says: the same call from an account with no role reverts with an access error naming this role, before any signature
    is read
  for:
  - what
- id: slot3
  storage: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000000000000000f782a'
  says: the stored value is 1,013,802
  for:
  - what
- id: near-nosig
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b1900000000000000000000000000000000000000000000000000000000000f782b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x4537c4e320fe890144a07748e035a2be8e4a3441':
      stateDiff:
        '0x0d6e60df8e30421dbabea9f897ba1ff74500e7fc26685157dd5e295304dbc383': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a number next to the stored one, with an empty signature, from a report-role caller, does not revert
  for:
  - what
- id: far-nosig
  call: '0x4537c4e320fe890144a07748e035a2be8e4a3441'
  data: '0x79644b19000000000000000000000000000000000000000000000000000000000010c8e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x4537c4e320fe890144a07748e035a2be8e4a3441':
      stateDiff:
        '0x0d6e60df8e30421dbabea9f897ba1ff74500e7fc26685157dd5e295304dbc383': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x07a81bc4'
  says: the number the author used, with an empty signature and the same caller, reverts with the same 4-byte error
    as a signer without the role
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
- who: r-0x4537c4e3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A report far from the stored value reverts unless a guardian-role account
    signed it. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other/norole differ in one variable each (signature, role slot) and far-nosig vs near-nosig in the number alone; the card states what it did not read (role holders)"
  claims: "6a34bd3812c4d2cc75cc3a41d130bd1dcdda586b60a0548213eae5e2bfe4265c"
related: []
---

## What happens

Selector 0x79644b19 takes a number and a signature; the caller needs the report-caller role. A report far from the stored value needs a signature from a guardian-role account. Whether any account holds the report-caller role was not read here.

## Evidence

- [Contract code](https://etherscan.io/address/0x4537c4e320fe890144a07748e035a2be8e4a3441#code): a signature by a throwaway key passes once that key holds the guardian role.
- [Contract code](https://etherscan.io/address/0x4537c4e320fe890144a07748e035a2be8e4a3441#code): a second key's signature reverts.

## Reviewer notes

### Mechanism

slot3 reads the stored value; near-nosig and far-nosig differ in the number alone (near passes with an empty signature, far reverts 0x07a81bc4); own, other and norole differ in one variable each: the signature (own vs other) or the role slot (own vs norole).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the runtime code holds no 0x1626ba7e selector.

### Questions

- Whether any account holds the report-caller role was not read here (no role member getter; role logs out of reach).
- Whether the guardian role can be granted again was not read here.
- Who holds the guardian role is unread; the signer's code and transaction count are unread, and the deviation size that triggers the signature is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
