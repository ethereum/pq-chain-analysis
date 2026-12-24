---
id: contract-dc2f1f1d-fixed-signer
format: 2
title: stETH vault claims need a signer fixed in code; real code there stops them
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  code: decompiled
  code_url: code/0x9cae73a988199e0c26c9a7168abc0e7c3d1b9fd21a0bf8d832eba368f5fd52a9.sol
  copies: 2
  family: a582a633cf541ad17c409347192cabeb
  upgradeable: 'no'
  admin: '0xb27a4bbe877615ea09b8811fe76d4ce945251611'
value:
  usd: 46
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Pay out any signed claims still owed before moving account 0xb27a...1611 to real code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  has: b27a4bbe877615ea09b8811fe76d4ce945251611
  says: the claim signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  has: 496e76616c6964207369676e6174757265
  says: a wrong signer reverts with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  fn: owner()(address)
  is: '0xb27a4bbe877615ea09b8811fe76d4ce945251611'
  says: the owner is the signer account
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0xb27a4bbe877615ea09b8811fe76d4ce945251611'
  is: empty
  says: the signer has no code today
  for:
  - action
  - what
- id: shares
  call: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist
  for:
  - what
  - whose
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  is: 25699614678569244
  says: the vault holds about 0.0257 stETH
  for:
  - what
  - whose
- id: admin-owner
  call: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  data: '0x401d4482000000000000000000000000b27a4bbe877615ea09b8811fe76d4ce9452516110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb27a4bbe877615ea09b8811fe76d4ce945251611'
  is: 0x
  says: adminWithdraw succeeds from the owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: admin-other
  call: '0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321'
  data: '0x401d4482000000000000000000000000b27a4bbe877615ea09b8811fe76d4ce9452516110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-2
- id: "who-sends"
  call: "0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321"
  data: "0x62846a3411111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0xf645eedf"
  says: "any account can send claimWithdrawal: a plain one is stopped by the signature check, not by who it is"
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
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified stETH claims contract: claims need key 0xb27a...1611, fixed in code, which is also
    the owner and moves the stETH with adminWithdraw; no vault shares exist: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (candidate). The refuter found every part holds and could not check whether signed claims are already
    closed for good; left open.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fdc14d0bee71effdf0014f5a9edf0052c313ed0981acbaffd4cb83af2e5a509d"
related: []
---

## What happens

This stETH vault pays claims only when an ECDSA signature recovers to 0xb27a...1611, fixed in its code; that account is also the owner. If it takes real code, signed claims stop. Claimants cannot make it vouch. No shares exist, and the owner's adminWithdraw still moves the stETH held.

## Evidence

- [Bytecode](https://etherscan.io/address/0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321#code) compares the recovered claim signer with the constant 0xb27a...1611 and reverts with Invalid signature.
- [adminWithdraw](https://etherscan.io/address/0xdc2f1f1da4035d3e0b8e2e2e9fbf7020f1666321#code) sends stETH from the owner's call and reverts for anyone else.

## Reviewer notes

### Mechanism

Selector 0x62846a34 (claim) recovers an ECDSA signer over the claim data, requires it to equal the constant 0xb27a4bbe877615ea09b8811fe76d4ce945251611 ('Invalid signature'), marks the hash used ('Already claimed') and transfers stETH to the caller. No function changes the constant and the code is not a proxy. Selector 0x401d4482 (owner-only, Ownable custom error 0x118cdaa7) transfers any amount of stETH to a given address. The owner at the block is the same account as the signer. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: funds locked: the owner can move the stETH with adminWithdraw, shown by a simulated call.
- Ruled out: depositors stranded: totalSupply of shares is 0 at the block.
- Ruled out: an ERC-1271 route: the recovered address is compared with a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
