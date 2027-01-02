---
id: contract-44b317be-fixed-signer
format: 2
title: Pool's signed actions stop for good if its one fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  code: bytecode
  code_url: https://etherscan.io/address/0x44b317be48a42bbe6445dc62c4681a95a278b417#code
  copies: 91
  family: '62976f20ba7f67544693e376c0db73e9'
value:
  usd: 2711
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep key 0xaa0afc85 without real code (an EIP-7702 delegation keeps working), or finish any signed pool
  action first.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  has: 734a4c42213abf1fc9571941f3077799e87cab15d8903660008237602081368185600019f4
  says: the clone delegatecalls constant 0x4a4c4221
  for:
  - evidence-1
  - justification
  - what
- id: noskip
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 5b60008481526012602052604090205460ff161580156133d85750824311155b80156133fe57506133fe73aa0afc85bc509270345bb579e6b3f4dffe4d877783836137b3565b61340757
  says: the signature routine checks only the used-nonce map, the expiry and verify(constant 0xaa0afc85, ...); no
    caller branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: signatures are over an Ethereum Signed Message hash
  for:
  - what
- id: guard
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 3373aa0afc85bc509270345bb579e6b3f4dffe4d877714611fb957
  says: the admin-or-signer modifier lets 0xaa0afc85 call directly (jump to 0x1fb9), no recovery
  for:
  - what
  - whose
- id: fee
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777331461142b57
  says: 12d7e533 (fee payout) requires the caller to be 0xaa0afc85, no recovery
  for:
  - what
  - whose
- id: feeto
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 73b2c0e134386b5acb16b20749f32fa7fdd66f3457
  says: the fee goes to 0xb2c0e134
  for:
  - whose
- id: slot4
  storage: '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  slot: '0x4'
  is: '0x00000000000000000000000000000000000000000000000000000000257baf61'
  says: the pool fee owed is 628,862,817 (USDC units)
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  is: '628862917'
  says: the pool holds 628.86 USDC
  for:
  - whose
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  is: '400000000000000000000'
  says: the pool holds 400 UNI
  for:
  - whose
- id: state
  storage: '0x44b317be48a42bbe6445dc62c4681a95a278b417'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020000'
  says: state 2, tokens-confirmed flag clear
  for:
  - whose
- id: signer
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key has no code at the block
  for:
  - action
  - justification
- id: signernonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the key has sent 223 transactions
  for:
  - action
- id: no1271
  bytecode: '0x4a4c42213abf1fc9571941f3077799e87cab15d8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - notes
- id: "who-sends"
  call: "0x44b317be48a42bbe6445dc62c4681a95a278b417"
  data: "0x1fb75dbf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "a stranger can't send the co-signed call: it is for the pool's admins, who bring the key's signature"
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
- who: r-44b317be-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool clone: its signed actions need key 0xaa0afc85, a constant in code; its CALLER==signer
    checks guard direct-call functions only. The held 628.86 USDC (unpaid fee) and 400 UNI leave by direct calls
    with no signature: liveness, whose mixed. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objection
    (whose) was applied by the author; a second refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone delegatecalls fixed code checking ecrecover == constant 0xaa0afc85 (bytecode), no skip/1271; direct key/admin calls only for fee and token confirm; state 2, key no code; admins lose, unfixed third-party"
  claims: "3036d78d8cd0f7cf3ccf96e8f18f7b2ea1e0f6d15a85437907e5395779e53b40"
related: []
---

## What happens

This pool's signed actions need an ECDSA signature from one key written into its fixed code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. The funds held leave without a signature, by direct calls of the key or the admin.

## Evidence

- [The pool](https://etherscan.io/address/0x44b317be48a42bbe6445dc62c4681a95a278b417#code) delegates to fixed code that checks signatures against constant 0xaa0afc85.

## Reviewer notes

### Mechanism

The 107-byte clone delegatecalls the constant 0x4a4c4221 for every call, with no storage slot, so no upgrade. In that code the routine at 0x33b9 requires the hash unused (mapping slot 0x12), a deadline not past, and the routine at 0x37b3 (Ethereum Signed Message prefix, ecrecover by STATICCALL with all gas) to return the constant 0xaa0afc85; there is no ERC-1271 path. The CALLER==0xaa0afc85 comparisons are guards of direct-call functions: 0x1421 (fee payout 12d7e533, to 0xb2c0e134) reverts unless the caller is the key, and 0x410e lets an admin or the key pass a modifier (used by the token confirm c0d9e7fb); neither jumps past a recovery. Pool state word is 0x020000 (state 2, tokens not confirmed). It holds 628.86 USDC, the unpaid pool fee in slot 4 (628,862,817), and 400 UNI that no pool slot accounts for, which the admin or key can release to investors by c0d9e7fb. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 91 addresses run this code.
- Ruled out: a second or stored signer: the only signer constant is 0xaa0afc85 and the recovery routine 0x37b3 is called with that constant.
- Ruled out: a direct path past the recovery for the signer: the CALLER==signer branches (0x1421 to 0x142b, 0x410e to 0x1fb9) guard direct-call functions, not a signed one.
- Ruled out: an upgrade: the clone's target is a constant.
- Ruled out: an ERC-1271 route: the implementation has no 0x1626ba7e selector.
- Ruled out: funds locked by the signer's migration: the USDC is the fee paid by the key's direct call 12d7e533, and the UNI is released by the direct confirm c0d9e7fb; neither needs a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
