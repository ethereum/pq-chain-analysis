---
id: pendlereservoirusdsy-43d6651f-signed-shortcut-lost
format: 2
title: SY-RUSD holders must approve directly before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit asks only ECDSA, so a holder whose account takes real code loses permit but keeps approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  name: PendleReservoirUSDSY
  code: verified
  code_url: https://etherscan.io/address/0x65e94bde81350c437ebb9389aefcc9f5d651b2a4#code
  proxy_of: '0x65e94bde81350c437ebb9389aefcc9f5d651b2a4'
  copies: 2
  family: b3d10be07267c636d5cbba77495bb09a
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve spenders with approve, not permit, before moving the holder's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65e94bde81350c437ebb9389aefcc9f5d651b2a4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 48
  - 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: nov1271
  call: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b0'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x04a018a143f5b9c67824be6e4e712b8aa27aa94cc9b26fd78238eeadeae561af'
  - '0x68ccb9f47a411cbeef591afab8985160dedb43fa93093df4e1ec9d455782bac0'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner with real code that answers the ERC-1271 magic value is not asked: permit reverts'
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x00000000000000000000000000000000000057b0'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from that same owner with real code
  for:
  - action
  - justification
  - what
- id: live
  call: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 4102444800
  - 28
  - '0x04a018a143f5b9c67824be6e4e712b8aa27aa94cc9b26fd78238eeadeae561af'
  - '0x68ccb9f47a411cbeef591afab8985160dedb43fa93093df4e1ec9d455782bac0'
  is: 0x
  says: permit passes for a valid signature of a throwaway key
  for:
  - what
- id: supply
  call: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  fn: totalSupply()(uint256)
  is: 3186438908814679614149
  says: the token has holders
  for:
  - whose
- id: symbol
  call: '0x43d6651ff941776976ae8e5b11ef513e054a7931'
  fn: symbol()(string)
  is: SY-RUSD
  says: the token's symbol is SY-RUSD
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43d6651f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers via ECDSA and requires the owner;
    no ERC-1271 path in the source; a direct approve works from an account with code; live as read.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (PendleERC20PermitUpg.sol 48-56); no ERC-1271 path in source; approve works from code-bearing owner; permit live at block."
  claims: "39f89ede4828fe00913532026a52fd64d288c9da930cd3f02f9008bd3fefde02"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner; the owner is never asked. A holder whose account takes real code cannot sign permit, but approve still works from that holder. permit runs today: a valid signature sets the allowance.

## Evidence

- [permit](https://etherscan.io/address/0x43d6651ff941776976ae8e5b11ef513e054a7931#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and compares it to the owner. nov1271: a signer with real code that answers the final ERC-1271 selector still fails permit. direct: approve works for that same signer. live: a valid signature passes at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: live: permit passes for a valid signature at the block.
- Ruled out: nov1271: a stub owner answering the ERC-1271 magic value is still refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
