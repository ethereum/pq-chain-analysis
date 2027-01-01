---
id: contract-f9f4ba80-fixed-signer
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
  address: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5#code
  copies: 47
  family: '3df2bfd69e372e5ed22b1170c99729ec'
value:
  usd: 9273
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
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  is: '5138541762946548218'
  says: the pool holds 5.14 ETH
  for:
  - what
  - whose
- id: proxy
  bytecode: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  has: c87d2f7fc840c3c70b029f2d75b49a052de241fa
  says: the pool delegates to a constant implementation address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0xc87d2f7fc840c3c70b029f2d75b49a052de241fa'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the implementation pushes 0xaa0afc85 as a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cosign
  bytecode: '0xc87d2f7fc840c3c70b029f2d75b49a052de241fa'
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
  storage: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  slot: '0x7'
  is: '0x0000000000000000000000009d074aa01645617264aa5302b7d509bab6241ac2'
  says: the pool's admin
  for:
  - action
- id: state
  storage: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020100'
  says: the deal is in state 2
  for:
  - what
- id: pay
  call: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  data: '0xfffe58a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002099f97a83e6fb076333ada1121b5ddc433ad53f'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: the investor payout runs from any caller without a signature
  for:
  - what
- id: deposit
  tx: '0xfe3fec1bbd03d1a44588a793b6d8f7d051c7532e1bf713de34f5dd1edd3a90bf'
  to: '0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5'
  ok: true
  says: an investor deposited into the pool
  for:
  - evidence-2
  - what
  - whose
- id: "who-sends"
  tx: "0x4284599aaed27b50b7b2d435571ae9b0339e4d532c67071056ab0da111354eb0"
  to: "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000f9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000064fffe58a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000008033127b21f79ed8d1b85774df314282cfd89e8e00000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000f9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff500000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000016"
  says: "anyone pays the contributors back with no signature: 0xfffe58a2 with 1 of them named leaves the pool holding no ETH"
  for:
  - notes
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f9f4ba80, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock ETH pool (5.14 ETH of investors''): cosigned admin calls need constant
    key 0xaa0afc85, which has no caller bypass; the investor payout 0xfffe58a2 and the token exit 0x2d923501 run
    for anyone unsigned: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minimal proxy delegatecalls fixed impl with constant 0xaa0afc85 and signByAdmin (bytecode); state 2, 5.14 ETH exits unsigned via 0xfffe58a2; key live EOA; admins lose, unfixed third-party"
  claims: "ed02b5f8d3edb7e6a6ad20f6b86cd25c577ec3a5cf050df7c0b3a275fd10c6d2"
related: []
---

## What happens

This pool's admin calls need a cosignature from one key fixed in its code. If that key's account takes real code, they stop for good and pool admins can't make it vouch; a 7702 delegation still works. Anyone can pay the 5.14 ETH held back to investors without a signature.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc87d2f7fc840c3c70b029f2d75b49a052de241fa#code): the code the pool delegates to holds 0xaa0afc85 as a constant and the 'signByAdmin' marker.
- [Deposit](https://etherscan.io/tx/0xfe3fec1bbd03d1a44588a793b6d8f7d051c7532e1bf713de34f5dd1edd3a90bf): an investor paid in with a signed deposit.

## Reviewer notes

### Mechanism

The pool is a minimal proxy whose code holds the implementation 0xc87d2f7fc840c3c70b029f2d75b49a052de241fa as a constant, so nothing can repoint it. The implementation holds 0xaa0afc85 as a PUSH20 constant and recovers it for deposits and for admin functions cosigned with it (marker strings signByAdmin and signByParticipant). Slot 0 byte 2 is 2 (deal paid, tokens confirmed). The payout 0xfffe58a2(address[]) runs for an investor from any caller with no signature. The admin in slot 7 is 0x9d074aa01645617264aa5302b7d509bab6241ac2, an EOA. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: a direct path for cosigned admin calls: the signer's address is a constant and the admin path needs its signature (old study); not re-checked beyond the bytecode.
- Ruled out: a fixed gas amount: not seen; the old study rated no gas issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
