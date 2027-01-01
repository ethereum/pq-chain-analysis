---
id: contract-066ccd23-fixed-signer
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
  address: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  code: decompiled
  code_url: code/0xf81552b63febe4696389ee481037620fdec20c1624bee4171268cf78140bb67a.sol
  copies: 31
  family: '14908bd7a855eda3b94bb9daa1557375'
value:
  usd: 2308
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep key 0xaa0afc85 free of real code (an EIP-7702 delegation keeps working), or share transfers and the
  signed admin call stop.
evidence_level: bytecode
checks:
- id: r1-impl
  bytecode: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  has: 7360245b1f107517411ba269c373daf480de789906
  says: the pool delegates to the impl
  for:
  - evidence-1
  - what
- id: r1-const
  bytecode: '0x60245b1f107517411ba269c373daf480de789906'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the impl holds the key constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r1-caller
  bytecode: '0x60245b1f107517411ba269c373daf480de789906'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777331461132f57
  says: 'PUSH20 key, CALLER, EQ, PUSH2 0x132f, JUMPI: a direct-caller branch for the key'
  for:
  - evidence-1
  - what
- id: r1-no1271
  bytecode: '0x60245b1f107517411ba269c373daf480de789906'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: r1-eoa
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key has no code
  for:
  - action
  - justification
- id: r1-live
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: the key is live
  for:
  - action
- id: r1-state
  storage: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020000'
  says: pool state 2
  for:
  - notes
- id: r1-feeslot
  storage: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  slot: '0x4'
  is: '0x000000000000000000000000000000000000000000000000000000000d6efcd0'
  says: fee slot 225,377,488 (225.38 USDC)
  for:
  - whose
- id: r1-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  is: '225377488'
  says: the pool holds exactly the fee slot in USDC
  for:
  - whose
- id: r1-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  is: '400000000000000000000'
  says: the pool holds 400 UNI
  for:
  - whose
- id: r1-fees-signer
  call: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key moves the fees by a direct call
  for:
  - what
- id: r1-fees-other
  call: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  data: '0x12d7e5330000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot
  for:
  - what
- id: r1-confirm-signer
  call: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  data: '0xc0d9e7fb0000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f98400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key confirms UNI as the pool's tokens by a direct call
  for:
  - what
- id: r1-confirm-other
  call: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  data: '0xc0d9e7fb0000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f98400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot
  for:
  - what
- id: r1-refund-signer
  call: '0x066ccd23e6f16072b6b658a65d1a0cdb59b50115'
  data: '0xac5eda28'
  from: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 0x
  says: the key opens refunds by a direct call
  for:
  - what
- id: r1-claim-sel
  bytecode: '0x60245b1f107517411ba269c373daf480de789906'
  has: 63fffe58a2
  says: the claim entry (states 2/3) exists; no ecrecover in it per the decompile
  for:
  - what
  - whose
- id: rec
  tx: '0xc637c48d7439da6a6084d4c2d2de01d879285c68eb653b702712d3f7652a9690'
  ok: true
  says: a signed call to the pool succeeded
  for:
  - notes
- id: "who-sends"
  tx: "0x625688082894b88fb8d39dbf7359583e3eacd06184f59231c149eec6153b6c6c"
  to: "0x066ccd23e6f16072b6b658a65d1a0cdb59b50115"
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
- who: r-066ccd23-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock pool clone: signed share transfers and one signed call need key 0xaa0afc85,
    a constant; the key still moves fees, confirms tokens and opens refunds by direct call; the 225.38 USDC (fees)
    and 400 UNI (claimable unsigned) need no signature: liveness, whose mixed. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. The first refuter''s objections were applied by the author; a second round agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pool delegates fixed code holding constant 0xaa0afc85 with direct-caller branch (bytecode), no 1271; state 2, 2308 USD held, key direct calls remain; admins lose co-signed call, unfixed third-party"
  claims: "46667034659624b98f6baa20deaaf9cdeec65e5ef2a73afb85f8e3f59ec17fc6"
related: []
---

## What happens

This pool's signed steps need one key written into its fixed code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. The key's direct calls (fees, token confirmation, refunds) keep working, and nothing held needs a signature.

## Evidence

- [The pool](https://etherscan.io/address/0x066ccd23e6f16072b6b658a65d1a0cdb59b50115#code) delegates to fixed code holding the key 0xaa0afc85 and a direct-caller branch for it.

## Reviewer notes

### Mechanism

The 107-byte runtime delegatecalls every call to 0x60245b1f107517411ba269c373daf480de789906, a constant; nothing can change it. That code pushes 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777 as a constant (5 times) and compares ecrecover results with it; recoveries in this pool's 2019 transactions returned that key. The key is an EOA with 223 transactions. Pool state byte at slot 0 is 2. The same key passes a plain CALLER check (PUSH20 key, CALLER, EQ, JUMPI 0x132f): at the block it moves fees (0x12d7e533), confirms tokens (0xc0d9e7fb) and opens refunds (0xac5eda28) without a signature. Pool is in state 2; claims (0xfffe58a2) need no signature. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: a way to replace the key: it is a constant in code reached through a fixed address.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector.
- Ruled out: locked funds: the 225.38 USDC equals the fee slot and moves by the key's direct call; the 400 UNI can be confirmed directly and claimed with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
