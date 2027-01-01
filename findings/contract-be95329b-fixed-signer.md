---
id: contract-be95329b-fixed-signer
format: 2
title: 'PrimaBlock pool: its cosigning key is fixed in code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe95329b0882b2a6e95a0092483a131d63c9de18#code
  copies: 20
  family: '5339ac4178597a9653edef633ef97d07'
value:
  usd: 2171
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Holder of 0xaa0afc85: cosign any needed pool admin calls before moving that account to real code.'
evidence_level: bytecode
checks:
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  is: '89031375'
  says: the pool holds 89.03 USDC
  for:
  - what
  - whose
- id: proxy
  bytecode: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  has: 6b58be1a5cb413181a81659a19f4c097a3e94ea1
  says: the pool delegates to a constant implementation address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0x6b58be1a5cb413181a81659a19f4c097a3e94ea1'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the implementation pushes 0xaa0afc85 as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cosign
  bytecode: '0x6b58be1a5cb413181a81659a19f4c097a3e94ea1'
  has: 7369676e427941646d696e
  says: the implementation carries the signByAdmin cosigning marker
  for:
  - evidence-1
  - what
- id: signerlive
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: the signing key is a live EOA
  for:
  - action
  - justification
- id: admin
  storage: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  slot: '0x7'
  is: '0x0000000000000000000000001f85258d5e7d64559452831ac848562bc18672ce'
  says: the pool's admin
  for:
  - action
- id: state
  storage: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020100'
  says: the deal is in state 2
  for:
  - what
- id: pay
  call: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  data: '0xfffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c4e99b5db98397a32627cb04d15e84c05900d921'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: the investor payout runs from any caller without a signature
  for:
  - what
- id: deposit
  tx: '0xdd32c7d9248a13a40ca4b87daf3c6bdff88087fad2ba7c240fcf0b4c98d73ddf'
  to: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  ok: true
  says: an investor deposited into the pool
  for:
  - evidence-2
  - what
  - whose
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  is: '400000000000000000000'
  says: the pool also holds 400 UNI, most of the $2,171
  for:
  - what
  - whose
- id: tokexit
  call: '0xbe95329b0882b2a6e95a0092483a131d63c9de18'
  data: '0x2d9235010000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f98400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c4e99b5db98397a32627cb04d15e84c05900d921'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: 2d923501(UNI, holders) runs for any caller with no signature; locally it sends the holder 7.30 UNI
  for:
  - what
  - whose
- id: "who-sends"
  tx: "0xe40987e0c9d871955f4b4b810d82cce238939cfc3d02311bcc40b7e9f0a28b7b"
  to: "0xbe95329b0882b2a6e95a0092483a131d63c9de18"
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
- who: r-be95329b-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock USDC pool (89.03 USDC and 400 UNI of investors''): cosigned admin calls
    need constant key 0xaa0afc85; the payout and the token exit 0x2d923501 run for anyone unsigned: liveness. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objection (the UNI) was applied by the author; a second
    round agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minimal proxy delegatecalls fixed impl with constant 0xaa0afc85 and signByAdmin (bytecode); state 2, USDC and UNI exit unsigned via 0xfffe58a2/0x2d923501; key live EOA; admins lose, unfixed third-party"
  claims: "ee36a0046cddb12629f1f1f7907e076cbdcd009102a5bfd8c5b5399a8420adbe"
related: []
---

## What happens

This pool's admin calls need a cosignature from one key fixed in its code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. Anyone can still pay investors their share of the 89.03 USDC and 400 UNI held, with no signature.

## Evidence

- [Bytecode](https://etherscan.io/address/0x6b58be1a5cb413181a81659a19f4c097a3e94ea1#code): the code the pool delegates to holds 0xaa0afc85 as a constant and the 'signByAdmin' marker.
- [Deposit](https://etherscan.io/tx/0xdd32c7d9248a13a40ca4b87daf3c6bdff88087fad2ba7c240fcf0b4c98d73ddf): an investor paid in with a signed deposit.

## Reviewer notes

### Mechanism

The pool is a minimal proxy whose code holds the implementation 0x6b58be1a5cb413181a81659a19f4c097a3e94ea1 as a constant, so nothing can repoint it. The implementation holds 0xaa0afc85 as a PUSH20 constant and recovers it for deposits and for admin functions cosigned with it (marker strings signByAdmin and signByParticipant). Slot 0 byte 2 is 2 (deal paid, tokens confirmed). The payout 0xfffe58a2(address[]) runs for an investor from any caller with no signature. The admin in slot 7 is 0x1f85258d5e7d64559452831ac848562bc18672ce, an EOA. The pool also holds 400 UNI; 0x2d923501(token, investors) sends each listed investor its share of a token from any caller, with no signature. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: a direct path for cosigned admin calls: the signer's address is a constant and the admin path needs its signature (old study); not re-checked beyond the bytecode.
- Ruled out: a fixed gas amount: not seen; the old study rated no gas issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
