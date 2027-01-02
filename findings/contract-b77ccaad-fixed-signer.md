---
id: contract-b77ccaad-fixed-signer
format: 2
title: PrimaBlock pool signs with a fixed key that must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  code: bytecode
  code_url: https://etherscan.io/address/0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830#code
  copies: 13
  family: 'a808d4cd4e8c05099f2eec3cb9ce0e72'
value:
  usd: 2370
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep key 0xaa0afc85 free of real code (an EIP-7702 delegation keeps working), or the pool's signed steps
  stop.
evidence_level: bytecode
checks:
- id: impl
  bytecode: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  has: 73f76f135b85243746c9e8c83f027a3e836391cfd7
  says: the pool delegates every call to a constant implementation
  for:
  - evidence-1
  - what
- id: const
  bytecode: '0xf76f135b85243746c9e8c83f027a3e836391cfd7'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the implementation holds the key as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0xf76f135b85243746c9e8c83f027a3e836391cfd7'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777331461122357
  says: 'PUSH20 key, CALLER, EQ, PUSH2 0x1223, JUMPI (a JUMPDEST): a direct-caller branch for the key'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xf76f135b85243746c9e8c83f027a3e836391cfd7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: eoa
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key has no code
  for:
  - action
  - justification
- id: live
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: the key is live
  for:
  - action
- id: state
  storage: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020000'
  says: pool state 2
  for:
  - notes
- id: feeslot
  storage: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  slot: '0x4'
  is: '0x000000000000000000000000000000000000000000000000123a003c39d1a800'
  says: fee slot 1.3134 ETH
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  is: '1313362500000000000'
  says: the pool holds exactly the fee slot in ETH
  for:
  - what
  - whose
- id: fees-signer
  call: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key moves the fees by a direct call
  for:
  - what
  - whose
- id: fees-other
  call: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot
  for:
  - what
- id: claim-sel
  bytecode: '0xf76f135b85243746c9e8c83f027a3e836391cfd7'
  has: 63fffe58a2
  says: the claim entry exists
  for:
  - notes
- id: rec
  tx: '0x01279a7ed0d26220f135a8845ada8b5ab4eac6e0472f8bae9e24846732386f87'
  to: '0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830'
  ok: true
  says: a signed call to the pool succeeded in 2019
  for:
  - notes
- id: "who-sends"
  tx: "0x4ab1040778be2bd83975caf83657839fcad4d024e664bbf46a97aa22971988eb"
  to: "0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b77ccaad, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock pool: same fixed key 0xaa0afc85; the 1.3134 ETH held is the fee (slot 4
    equals the balance), moved only by the key''s direct call 12d7e533: liveness, whose operator. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone delegatecalls fixed code with constant 0xaa0afc85 and direct-caller branch (bytecode), no 1271; state 2, 1.3134 ETH fee moved by key direct call; key no code; admins lose, unfixed third-party"
  claims: "600c69dfd55152b230bb6df46138a7ff72b4efd5e1af3e96c7679439aa6bbf21"
related: []
---

## What happens

This pool's signed steps need one key written into its fixed code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. The 1.3134 ETH held is the fee, which the key moves by a direct call.

## Evidence

- [The pool](https://etherscan.io/address/0xb77ccaad4c9b80b8464ef46a6a794a56a77cd830#code) delegates to fixed code holding the key 0xaa0afc85 and a direct-caller branch for it.

## Reviewer notes

### Mechanism

The 107-byte runtime delegatecalls every call to 0xf76f135b85243746c9e8c83f027a3e836391cfd7, a constant; nothing can change it. That code pushes 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777 as a constant (4 times) and compares ecrecover results with it; this pool's 2019 recoveries returned that key. The key is an EOA with 223 transactions. Slot 0 holds state 2. The key also passes a plain CALLER check (PUSH20 key, CALLER, EQ, JUMPI 0x1223, a JUMPDEST): at the block 0x12d7e533 succeeds from it and reverts from another caller. The ETH balance equals the fee in slot 4. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: a way to replace the key: it is a constant in code reached through a fixed address.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector.
- Ruled out: locked funds: the ETH held equals the fee slot and moves by the key's direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
