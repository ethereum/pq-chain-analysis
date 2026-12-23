---
id: liquiditygaugev6-0ceea2db-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit accepts only an ECDSA signature, so a signer whose account takes real code loses it; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct call by the holder
  for:
  - action
- id: supply
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: live
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4102444800'
  - '28'
  - '0xb65e76b4dae7b5354153133122dcf7d885daf065d588ce4114767d2535f6525b'
  - '0x24df06dc54ca0be73ccc8b40a680de806e7898d274860e6bc4b15008b0bc1c64'
  is: true
  says: a valid ECDSA signature of a throwaway owner is accepted
  for:
  - what
- id: nostub
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4102444800'
  - '28'
  - '0xb65e76b4dae7b5354153133122dcf7d885daf065d588ce4114767d2535f6525b'
  - '0x24df06dc54ca0be73ccc8b40a680de806e7898d274860e6bc4b15008b0bc1c64'
  reverts: true
  says: the same call with another owner and no code at it reverts
  for:
  - what
- id: stub
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x0000000000000000000000000000000000000002'
  - '5'
  - '4102444800'
  - '28'
  - '0xb65e76b4dae7b5354153133122dcf7d885daf065d588ce4114767d2535f6525b'
  - '0x24df06dc54ca0be73ccc8b40a680de806e7898d274860e6bc4b15008b0bc1c64'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the identical call reverts when the owner has code returning the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x00000000000000000000000000000000000000a1'
  is: true
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds from the owner with that code
  for:
  - action
  - justification
  - what
- id: killed
  call: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  fn: is_killed()(bool)
  is: false
  says: the killed flag is false
  for:
  - what
- id: depositsrc
  source: '0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57'
  file: LiquidityGaugeV6.vy
  lines:
  - 414
  - 426
  has: self.balanceOf[_addr] = new_balance
  says: deposit credits the balance of the address given
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0ceea2db, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: supply 0 does not make the path dormant; is_killed is false and deposits are open. Say
    ''no one holds a balance yet'' and drop the dormant claim (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply 0, gauge not killed; the refuter''s objection (the card called the path dormant from total supply
    0 alone, but deposit is open or the gauge is live but empty) was fixed by the author with checks that read the
    killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub reverts with ERC-1271 code, approve works, live permit accepted, supply 0, is_killed false settle the claims."
  claims: "c256365950f13c6a192b016eaf053247c0ea21b61db8b7e183f2b98b2cfae5a7"
related: []
---

## What happens

permit approves a spender by signature, only when ECDSA recovers the owner. An owner with code answering ERC-1271 is not asked: the same call reverts. Direct approve still works. Total supply is 0 and the killed flag is false; deposit credits any address. The signed path is live but empty.

## Evidence

- [permit](https://etherscan.io/address/0x0ceea2db0b3a79cbe354edf6527d6b7d1c839a57#code) compares the ECDSA recovery with the owner and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

permitsrc recovers the signature and compares it with the owner. live shows a valid signature is accepted; nostub and stub show a garbage signature reverts with and without ERC-1271-answering code at the owner; approve shows the direct path works for that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub reverts although the owner's code returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
